import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../main.dart';
import '../parent_service.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  final _service = ParentService();
  bool _isLoading = true;
  bool _isLoadingChild = false;
  String _parentName = 'Parent';
  List<ParentLinkedChild> _children = const [];
  int _selectedIndex = 0;
  Map<String, dynamic>? _dashboard;
  ParentPlanPrices _prices = const ParentPlanPrices();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    setState(() => _isLoading = true);
    final results = await Future.wait([
      _service.loadParentName(),
      _service.loadLinkedChildren(),
      _service.loadPlanPrices(),
    ]);
    final parentName = results[0] as String;
    final children = results[1] as List<ParentLinkedChild>;
    final prices = results[2] as ParentPlanPrices;
    if (!mounted) return;
    setState(() {
      _parentName = parentName;
      _children = children;
      _prices = prices;
      _selectedIndex = children.isEmpty
          ? 0
          : _selectedIndex.clamp(0, children.length - 1);
      _isLoading = false;
    });
    if (children.isNotEmpty) {
      await _loadSelectedChild(children[_selectedIndex].id);
    }
  }

  Future<void> _loadSelectedChild(String childId) async {
    setState(() => _isLoadingChild = true);
    final snap = await _service.loadChildDashboard(childId);
    if (!mounted) return;
    setState(() {
      _dashboard = snap;
      _isLoadingChild = false;
    });
  }

  Future<bool> _handleLinkCode(String code) async {
    final res = await _service.linkChildByCode(code);
    if (!mounted) return false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(res.message),
        backgroundColor: res.success ? kEmerald : Colors.red.shade700,
      ),
    );
    if (res.success) {
      await _loadAll();
    }
    return res.success;
  }

  Future<void> _showLinkChildDialog() async {
    final ctrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Lier un enfant'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Collez le code d’invitation envoyé par votre enfant (depuis son onglet Profil sur EduPocket, ex. par WhatsApp). Vous pouvez lier plusieurs enfants.',
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: ctrl,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: 'Code d’invitation (ex. 7KJ9XP)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              final code = ctrl.text;
              Navigator.of(ctx).pop();
              await _handleLinkCode(code);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kEmerald,
              foregroundColor: Colors.white,
            ),
            child: const Text('Lier'),
          ),
        ],
      ),
    );
  }

  Future<void> _showPaymentSheet(ParentLinkedChild child) async {
    String selectedOperator = 'airtel';
    String selectedPalier = 'platon';
    final phoneCtrl = TextEditingController();
    bool submitting = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final amount = selectedPalier == 'aristote'
              ? _prices.aristoteFcfa
              : _prices.platonFcfa;
          final merchantNumber = selectedOperator == 'airtel'
              ? _prices.airtelNumber
              : _prices.moovNumber;
          return Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              18,
              20,
              MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Abonnement Mobile Money · ${child.nom}',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kEmerald,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Choisissez la formule souhaitée et l’opérateur. L’activation s’applique au compte de votre enfant.',
                    style: TextStyle(fontSize: 12.5, color: kMuted),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _ChoicePill(
                          label: 'Platon\n${_prices.platonFcfa} FCFA/mois',
                          selected: selectedPalier == 'platon',
                          onTap: () =>
                              setModalState(() => selectedPalier = 'platon'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _ChoicePill(
                          label: 'Aristote\n${_prices.aristoteFcfa} FCFA/mois',
                          selected: selectedPalier == 'aristote',
                          onTap: () =>
                              setModalState(() => selectedPalier = 'aristote'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _ChoicePill(
                          label: 'Airtel Money',
                          selected: selectedOperator == 'airtel',
                          onTap: () =>
                              setModalState(() => selectedOperator = 'airtel'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _ChoicePill(
                          label: 'Moov Money',
                          selected: selectedOperator == 'moov',
                          onTap: () =>
                              setModalState(() => selectedOperator = 'moov'),
                        ),
                      ),
                    ],
                  ),
                  if (merchantNumber.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: kAlabaster,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: kBorder),
                      ),
                      child: Text(
                        'Numéro ${selectedOperator == 'airtel' ? 'Airtel Money' : 'Moov Money'} EduPocket : $merchantNumber',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                          color: kEmerald,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextField(
                    controller: phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Votre numéro payeur',
                      hintText: 'Ex. 077 12 34 56',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: submitting
                        ? null
                        : () async {
                            setModalState(() => submitting = true);
                            final res = await _service.submitMobileMoneyRequest(
                              child: child,
                              operatorCode: selectedOperator,
                              phoneNumber: phoneCtrl.text,
                              palierKey: selectedPalier,
                              amountFcfa: amount,
                            );
                            if (!ctx.mounted) return;
                            Navigator.of(ctx).pop();
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(res.message),
                                backgroundColor:
                                    res.success ? kEmerald : Colors.red.shade700,
                                duration: const Duration(seconds: 6),
                              ),
                            );
                            if (res.success) {
                              await _loadSelectedChild(child.id);
                            }
                          },
                    icon: const Icon(Icons.payments_rounded),
                    label: Text('Enregistrer la demande ($amount FCFA)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kEmerald,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedChild =
        _children.isEmpty ? null : _children[_selectedIndex];

    return Scaffold(
      backgroundColor: kAlabaster,
      appBar: AppBar(
        backgroundColor: kEmerald,
        foregroundColor: Colors.white,
        title: Text(
          'EduPocket Parents',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Ajouter un enfant',
            onPressed: _showLinkChildDialog,
            icon: const Icon(Icons.person_add_rounded),
          ),
          IconButton(
            tooltip: 'Actualiser',
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            tooltip: 'Déconnexion',
            onPressed: _service.signOut,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: kEmerald))
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: ListView(
                    padding: const EdgeInsets.all(18),
                    children: [
                      Text(
                        'Bonjour, $_parentName',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: kMuted,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (_children.isEmpty)
                        _EmptyChildrenCard(onSubmitCode: _handleLinkCode)
                      else ...[
                        _ChildSwitcher(
                          children: _children,
                          selectedIndex: _selectedIndex,
                          onSelect: (idx) {
                            setState(() => _selectedIndex = idx);
                            _loadSelectedChild(_children[idx].id);
                          },
                          onAddChild: _showLinkChildDialog,
                        ),
                        const SizedBox(height: 16),
                        if (_isLoadingChild)
                          const Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(
                              child: CircularProgressIndicator(color: kEmerald),
                            ),
                          )
                        else if (selectedChild != null) ...[
                          _AleckseDailyCard(
                            child: selectedChild,
                            daily: _map(_dashboard?['aleckse_daily']),
                          ),
                          const SizedBox(height: 14),
                          _ActivityStatsCard(
                            stats: _map(_dashboard?['stats']),
                          ),
                          const SizedBox(height: 14),
                          _AffinitiesAndOrientationCard(
                            affinities: _map(_dashboard?['affinities']),
                          ),
                          const SizedBox(height: 14),
                          _MobileMoneySubscriptionCard(
                            child: selectedChild,
                            prices: _prices,
                            activeSubs: _list(_dashboard?['active_subscriptions']),
                            recentPayments: _list(_dashboard?['recent_payments']),
                            onPay: () => _showPaymentSheet(selectedChild),
                          ),
                          const SizedBox(height: 14),
                          _RecentActivitiesCard(
                            activities: _list(_dashboard?['recent_activities']),
                          ),
                        ],
                      ],
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Map<String, dynamic> _map(dynamic raw) =>
      raw is Map ? Map<String, dynamic>.from(raw) : const {};

  List<Map<String, dynamic>> _list(dynamic raw) => raw is List
      ? raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
      : const [];
}

class _EmptyChildrenCard extends StatefulWidget {
  final Future<bool> Function(String code) onSubmitCode;

  const _EmptyChildrenCard({required this.onSubmitCode});

  @override
  State<_EmptyChildrenCard> createState() => _EmptyChildrenCardState();
}

class _EmptyChildrenCardState extends State<_EmptyChildrenCard> {
  final _codeCtrl = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final ok = await widget.onSubmitCode(_codeCtrl.text);
    if (!mounted) return;
    if (ok) {
      _codeCtrl.clear();
    }
    setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kEmerald.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kEmerald.withValues(alpha: 0.22)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline_rounded, color: kEmerald, size: 19),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Votre rôle Parent sur EduPocket est de suivre la progression d’étude de votre ou vos enfants. Pour profiter pleinement de votre compte, saisissez le code d’invitation envoyé par votre enfant (ex. par WhatsApp).',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: kInk,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Icon(Icons.family_restroom_rounded, size: 40, color: kEmerald),
          const SizedBox(height: 8),
          Text(
            'Lier le compte de votre enfant',
            textAlign: TextAlign.center,
            style: GoogleFonts.playfairDisplay(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: kInk,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _codeCtrl,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Code d’invitation de l’enfant (ex. 7KJ9XP)',
              prefixIcon: const Icon(Icons.vpn_key_rounded, color: kEmerald),
              filled: true,
              fillColor: kAlabaster,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _submitting ? null : _submit,
            icon: _submitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.link_rounded),
            label: Text(_submitting ? 'Liaison en cours…' : 'Lier mon enfant'),
            style: ElevatedButton.styleFrom(
              backgroundColor: kEmerald,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Astuce : votre enfant trouve ce code dans son application EduPocket → onglet Profil → Code d’invitation parent.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: kMuted, height: 1.35),
          ),
        ],
      ),
    );
  }
}

class _ChildSwitcher extends StatelessWidget {
  final List<ParentLinkedChild> children;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onAddChild;

  const _ChildSwitcher({
    required this.children,
    required this.selectedIndex,
    required this.onSelect,
    required this.onAddChild,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            ChoiceChip(
              label: Text(
                children[i].classLabel.isEmpty
                    ? children[i].nom
                    : '${children[i].nom} (${children[i].classLabel})',
              ),
              selected: i == selectedIndex,
              selectedColor: kEmerald,
              labelStyle: TextStyle(
                color: i == selectedIndex ? Colors.white : kInk,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) => onSelect(i),
            ),
            const SizedBox(width: 8),
          ],
          ActionChip(
            avatar: const Icon(Icons.add_rounded, size: 18, color: kEmerald),
            label: const Text('Ajouter un enfant'),
            onPressed: onAddChild,
          ),
        ],
      ),
    );
  }
}

class _AleckseDailyCard extends StatelessWidget {
  final ParentLinkedChild child;
  final Map<String, dynamic> daily;

  const _AleckseDailyCard({required this.child, required this.daily});

  @override
  Widget build(BuildContext context) {
    final rituelDone = daily['rituel_done_today'] == true;
    final todayNotions = (daily['today_notions'] is List)
        ? (daily['today_notions'] as List).map((e) => e.toString()).toList()
        : const <String>[];
    final nextTomorrow = daily['next_notion_tomorrow']?.toString().trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [kEmerald, kEmeraldLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kGold.withValues(alpha: 0.7), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, color: kGold, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Le point d’ALECKSE · Aujourd’hui & Demain',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              rituelDone
                  ? 'Révision du soir effectuée avec Aleckse aujourd’hui'
                  : 'Pas encore de révision du soir avec Aleckse aujourd’hui',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            todayNotions.isEmpty
                ? 'Aujourd’hui : aucune notion enregistrée pour ${child.nom} pour le moment.'
                : 'Vu aujourd’hui : ${todayNotions.join(' · ')}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            nextTomorrow.isEmpty
                ? 'Prévu demain : suivra la prochaine notion de sa progression IPN.'
                : 'Prévu demain : $nextTomorrow',
            style: TextStyle(
              color: kGold.withValues(alpha: 0.95),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityStatsCard extends StatelessWidget {
  final Map<String, dynamic> stats;

  const _ActivityStatsCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final quizAvg = stats['quiz_avg_20'];
    final quizCount = (stats['quiz_count'] as num?)?.toInt() ?? 0;
    final flashcards = (stats['flashcards_count'] as num?)?.toInt() ?? 0;
    final tdCount = (stats['td_count'] as num?)?.toInt() ?? 0;
    final courses = (stats['courses_read'] as num?)?.toInt() ?? 0;
    final minutes = (stats['study_minutes_week'] as num?)?.toInt() ?? 0;

    return _SectionCard(
      title: 'Activités & résultats dans l’application',
      subtitle: 'Basé uniquement sur la pratique réelle dans EduPocket',
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          _MetricTile(
            label: 'Moyenne quiz',
            value: quizAvg == null ? '—' : '$quizAvg / 20',
            sub: '$quizCount quiz',
          ),
          _MetricTile(
            label: 'Flashcards',
            value: '$flashcards',
            sub: 'séances',
          ),
          _MetricTile(
            label: 'TD & cours',
            value: '$tdCount TD',
            sub: '$courses cours lus',
          ),
          _MetricTile(
            label: 'Temps (7 jours)',
            value: '$minutes min',
            sub: 'd’étude active',
          ),
        ],
      ),
    );
  }
}

class _AffinitiesAndOrientationCard extends StatelessWidget {
  final Map<String, dynamic> affinities;

  const _AffinitiesAndOrientationCard({required this.affinities});

  @override
  Widget build(BuildContext context) {
    final interlocutors = (affinities['top_interlocutors'] is List)
        ? (affinities['top_interlocutors'] as List)
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList()
        : const <Map<String, dynamic>>[];
    final themes = (affinities['top_themes'] is List)
        ? (affinities['top_themes'] as List)
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList()
        : const <Map<String, dynamic>>[];
    final orientation = affinities['orientation'] is Map
        ? Map<String, dynamic>.from(affinities['orientation'] as Map)
        : null;

    return _SectionCard(
      title: 'Tendances & affinités d’orientation',
      subtitle: 'Ce qui attire naturellement l’attention de votre enfant',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (orientation != null) ...[
            Text(
              'Dominante observée : ${orientation['dominante_principale'] ?? 'En cours d’observation'}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: kEmerald,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 10),
            _BarRow('Sciences', (orientation['score_sciences'] as num?)?.toInt() ?? 0),
            _BarRow('Littéraire & Philo', (orientation['score_litteraire'] as num?)?.toInt() ?? 0),
            _BarRow('Économie & Gestion', (orientation['score_gestion'] as num?)?.toInt() ?? 0),
            _BarRow('Technique & Pratique', (orientation['score_technique'] as num?)?.toInt() ?? 0),
            const SizedBox(height: 12),
          ],
          const Text(
            'Philosophes & scientifiques les plus consultés',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: kInk),
          ),
          const SizedBox(height: 6),
          if (interlocutors.isEmpty)
            const Text(
              'Les échanges avec l’Agora des philosophes et les scientifiques apparaîtront ici dès les premières conversations.',
              style: TextStyle(fontSize: 12.5, color: kMuted),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: interlocutors
                  .map(
                    (it) => Chip(
                      backgroundColor: kAlabaster,
                      side: const BorderSide(color: kBorder),
                      label: Text('${it['name']} (${it['count']})'),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 12),
          const Text(
            'Thématiques qui reviennent le plus',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: kInk),
          ),
          const SizedBox(height: 6),
          if (themes.isEmpty)
            const Text(
              'Les thématiques explorées se construiront automatiquement au fil des révisions.',
              style: TextStyle(fontSize: 12.5, color: kMuted),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: themes
                  .map(
                    (th) => Chip(
                      backgroundColor: kEmerald.withValues(alpha: 0.08),
                      side: BorderSide(color: kEmerald.withValues(alpha: 0.25)),
                      label: Text('${th['theme']} (${th['count']})'),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _MobileMoneySubscriptionCard extends StatelessWidget {
  final ParentLinkedChild child;
  final ParentPlanPrices prices;
  final List<Map<String, dynamic>> activeSubs;
  final List<Map<String, dynamic>> recentPayments;
  final VoidCallback onPay;

  const _MobileMoneySubscriptionCard({
    required this.child,
    required this.prices,
    required this.activeSubs,
    required this.recentPayments,
    required this.onPay,
  });

  @override
  Widget build(BuildContext context) {
    final activeLabel = activeSubs.isEmpty
        ? 'Accès Socrate (gratuit)'
        : activeSubs.map((s) => s['palier']?.toString() ?? 'actif').join(', ');

    return _SectionCard(
      title: 'Abonnement de ${child.nom}',
      subtitle: 'Airtel Money · Moov Money',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kAlabaster,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBorder),
            ),
            child: Text(
              'Formule active : $activeLabel',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: kEmerald,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPay,
            icon: const Icon(Icons.payments_rounded),
            label: Text(
              'Régler par Mobile Money (Platon ${prices.platonFcfa} F · Aristote ${prices.aristoteFcfa} F)',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: kGold,
              foregroundColor: kInk,
              padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          if (recentPayments.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'Dernières demandes enregistrées',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: kMuted),
            ),
            const SizedBox(height: 6),
            for (final p in recentPayments)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Text(
                  '${p['palier_key']} · ${p['montant']} FCFA (${p['operateur']}) — ${p['statut']}',
                  style: const TextStyle(fontSize: 12, color: kInk),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _RecentActivitiesCard extends StatelessWidget {
  final List<Map<String, dynamic>> activities;

  const _RecentActivitiesCard({required this.activities});

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Journal des dernières activités',
      child: activities.isEmpty
          ? const Text(
              'Aucune activité enregistrée pour le moment.',
              style: TextStyle(fontSize: 12.5, color: kMuted),
            )
          : Column(
              children: activities.map((a) {
                final type = a['type']?.toString() ?? 'activité';
                final detail = (a['interlocutor_name']?.toString().isNotEmpty == true)
                    ? a['interlocutor_name'].toString()
                    : (a['notion_title']?.toString() ?? a['discipline']?.toString() ?? '');
                final score = (a['score_value'] != null && a['score_max'] != null)
                    ? ' · ${a['score_value']}/${a['score_max']}'
                    : '';
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.check_circle_outline_rounded, color: kEmerald, size: 20),
                  title: Text('$type${detail.isEmpty ? '' : ' — $detail'}$score',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    a['created_at']?.toString().split('T').first ?? '',
                    style: const TextStyle(fontSize: 11, color: kMuted),
                  ),
                );
              }).toList(),
            ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final Widget child;

  const _SectionCard({this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: GoogleFonts.playfairDisplay(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: kInk,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(subtitle!, style: const TextStyle(fontSize: 12, color: kMuted)),
            ],
            const SizedBox(height: 12),
          ],
          child,
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final String sub;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kAlabaster,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11.5, color: kMuted)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: kEmerald,
            ),
          ),
          Text(sub, style: const TextStyle(fontSize: 11, color: kMuted)),
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  final String label;
  final int score;

  const _BarRow(this.label, this.score);

  @override
  Widget build(BuildContext context) {
    final clamped = score.clamp(0, 100);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 132,
            child: Text(label, style: const TextStyle(fontSize: 12)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: clamped / 100,
                minHeight: 7,
                backgroundColor: kBorder,
                valueColor: const AlwaysStoppedAnimation<Color>(kEmerald),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text('$clamped%', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: selected ? kEmerald.withValues(alpha: 0.1) : kAlabaster,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? kEmerald : kBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            color: selected ? kEmerald : kInk,
          ),
        ),
      ),
    );
  }
}
