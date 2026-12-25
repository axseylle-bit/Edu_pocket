import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/admin_user_picker_field.dart';

const String _ipSpaceAccessUrl =
    'https://edupocket-philopocket.onrender.com/#/formation-ip';

/// Gestion centralisée de la sous-application **Formation Continue (IP)** :
/// Inspecteurs Pédagogiques multi-disciplines, contenus et abonnements Mobile Money.
class AdminIpTrainingScreen extends StatefulWidget {
  const AdminIpTrainingScreen({super.key});

  @override
  State<AdminIpTrainingScreen> createState() => _AdminIpTrainingScreenState();
}

class _AdminIpTrainingScreenState extends State<AdminIpTrainingScreen>
    with SingleTickerProviderStateMixin {
  final _client = Supabase.instance.client;
  late final TabController _tabController;

  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<Map<String, dynamic>> _disciplines = const [];
  List<Map<String, dynamic>> _inspectors = const [];
  List<Map<String, dynamic>> _contents = const [];
  List<Map<String, dynamic>> _plans = const [];
  List<Map<String, dynamic>> _subs = const [];
  Map<String, Map<String, dynamic>> _usersById = const {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final results = await Future.wait<dynamic>([
        _client.from('ip_disciplines').select().order('sort_order', ascending: true),
        _client.from('ip_inspectors').select().order('created_at', ascending: false),
        _client.from('ip_training_contents').select().order('updated_at', ascending: false),
        _client.from('ip_training_plans').select().order('sort_order', ascending: true),
        _client.from('ip_training_subscriptions').select().order('created_at', ascending: false).limit(100),
      ]);

      final disciplines = List<Map<String, dynamic>>.from(results[0] as List);
      final inspectors = List<Map<String, dynamic>>.from(results[1] as List);
      final contents = List<Map<String, dynamic>>.from(results[2] as List);
      final plans = List<Map<String, dynamic>>.from(results[3] as List);
      final subs = List<Map<String, dynamic>>.from(results[4] as List);

      final ids = <String>{
        ...inspectors.map((i) => i['user_id']?.toString() ?? ''),
        ...subs.map((s) => s['user_id']?.toString() ?? ''),
      }..removeWhere((s) => s.isEmpty);

      final usersMap = <String, Map<String, dynamic>>{};
      if (ids.isNotEmpty) {
        final userRows = await _client
            .from('utilisateurs')
            .select('id, nom, email, role')
            .inFilter('id', ids.toList());
        for (final raw in (userRows as List)) {
          final u = Map<String, dynamic>.from(raw);
          final id = u['id']?.toString();
          if (id != null) usersMap[id] = u;
        }
      }

      if (!mounted) return;
      setState(() {
        _disciplines = disciplines;
        _inspectors = inspectors;
        _contents = contents;
        _plans = plans;
        _subs = subs;
        _usersById = usersMap;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger la Formation Continue (IP) : $e';
        _isLoading = false;
      });
    }
  }

  String _userLabel(String? uid) {
    if (uid == null || uid.isEmpty) return '-';
    final u = _usersById[uid];
    if (u == null) return uid;
    final nom = u['nom']?.toString().trim() ?? '';
    final email = u['email']?.toString().trim() ?? '';
    if (nom.isNotEmpty && email.isNotEmpty) return '$nom ($email)';
    return nom.isNotEmpty ? nom : (email.isNotEmpty ? email : uid);
  }

  Future<void> _copyIpLink() async {
    await Clipboard.setData(const ClipboardData(text: _ipSpaceAccessUrl));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lien d’accès Formation Continue (IP) copié !'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  Future<void> _assignInspector() async {
    if (_disciplines.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _AssignInspectorDialog(
        disciplines: _disciplines,
        onSave: (userId, disciplineCode, region) async {
          await _client.rpc(
            'admin_assign_ip_inspector',
            params: {
              'p_user_id': userId,
              'p_discipline_code': disciplineCode,
              'p_region': region,
            },
          );
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  Future<void> _moderateContent(String id, String newStatus) async {
    setState(() => _isBusy = true);
    try {
      await _client
          .from('ip_training_contents')
          .update({
            'status': newStatus,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          })
          .eq('id', id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Statut du contenu mis à jour : $newStatus'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de modération : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _editPlanPrice(Map<String, dynamic> plan) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _EditPlanPriceDialog(
        plan: plan,
        onSave: (priceFcfa) async {
          await _client
              .from('ip_training_plans')
              .update({'price_fcfa': priceFcfa})
              .eq('plan_key', plan['plan_key'].toString());
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Formation Continue (IP)',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Inspecteurs Pédagogiques multi-disciplines, contenus de formation et abonnements enseignants Mobile Money.',
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _assignInspector,
                    icon: const Icon(Icons.badge_rounded, size: 18),
                    label: const Text('Désigner un Inspecteur'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _copyIpLink,
                    icon: const Icon(Icons.link_rounded, size: 18),
                    label: const Text('Copier lien d’accès IP'),
                  ),
                  IconButton.outlined(
                    tooltip: 'Actualiser',
                    onPressed: _isLoading || _isBusy ? null : _loadData,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.amber.shade700.withValues(alpha: 0.35)),
            ),
            child: const Text(
              'Accès à l’espace IP : 1) L’Inspecteur crée un compte EduPocket · 2) Désignez-le ici par nom, email ou téléphone · 3) Envoyez-lui le lien d’accès : dès sa connexion, son Studio Inspecteur s’ouvre automatiquement.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textDark),
            ),
          ),
          const SizedBox(height: 12),
          if (_error != null)
            Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(_error!, style: const TextStyle(color: AppColors.error)),
            ),
          TabBar(
            controller: _tabController,
            labelColor: AppColors.primary,
            tabs: [
              Tab(text: 'Inspecteurs IP (${_inspectors.length})'),
              Tab(text: 'Contenus IP (${_contents.length})'),
              Tab(text: 'Offres & Abonnés (${_subs.length})'),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildInspectorsTab(),
                      _buildContentsTab(),
                      _buildPlansAndSubsTab(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildInspectorsTab() {
    if (_inspectors.isEmpty) {
      return const Center(
        child: Text('Aucun Inspecteur Pédagogique (IP) nommé pour le moment.'),
      );
    }
    return ListView.separated(
      itemCount: _inspectors.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final i = _inspectors[idx];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userLabel(i['user_id']?.toString()),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Discipline : ${i['discipline_code']} · Région : ${i['region']?.toString().isNotEmpty == true ? i['region'] : 'Nationale'} · Statut : ${i['status']}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _copySignedAssetLink(String storagePath) async {
    try {
      final url = await _client.storage
          .from('ip-training-assets')
          .createSignedUrl(storagePath, 900);
      await Clipboard.setData(ClipboardData(text: url));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lien temporaire (15 min) copié. Colle-le dans un onglet pour ouvrir le document PDF.',
          ),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible de générer le lien PDF : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Widget _buildContentsTab() {
    if (_contents.isEmpty) {
      return const Center(
        child: Text('Aucun contenu de Formation Continue (IP) soumis.'),
      );
    }
    return ListView.separated(
      itemCount: _contents.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final c = _contents[idx];
        final status = c['status']?.toString() ?? 'draft';
        final attachment = c['attachment_path']?.toString().trim() ?? '';
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c['title']?.toString() ?? '-',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Discipline : ${c['discipline_code']} · Format : ${c['content_type']} · Statut : $status',
                    ),
                    if (attachment.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      ActionChip(
                        avatar: const Icon(Icons.picture_as_pdf_rounded, size: 16),
                        label: const Text('Copier le lien PDF (15 min)'),
                        onPressed: () => _copySignedAssetLink(attachment),
                      ),
                    ],
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  if (status != 'published')
                    FilledButton(
                      onPressed: _isBusy
                          ? null
                          : () =>
                              _moderateContent(c['id'].toString(), 'published'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.success,
                      ),
                      child: const Text('Publier'),
                    ),
                  if (status != 'archived')
                    OutlinedButton(
                      onPressed: _isBusy
                          ? null
                          : () =>
                              _moderateContent(c['id'].toString(), 'archived'),
                      child: const Text('Archiver'),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlansAndSubsTab() {
    return ListView(
      children: [
        const Text(
          'Tarifs Formation Continue (IP)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._plans.map(
          (p) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text(
                p['label']?.toString() ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Clé : ${p['plan_key']} · Durée : ${p['duration_days']} j',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${p['price_fcfa']} FCFA',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: _isBusy ? null : () => _editPlanPrice(p),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Abonnements enseignants récents',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (_subs.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Aucun abonnement Formation IP enregistré.'),
          )
        else
          ..._subs.map(
            (s) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(_userLabel(s['user_id']?.toString())),
                subtitle: Text(
                  'Formule : ${s['plan_key']} · Statut : ${s['statut']} · Fin : ${s['date_fin'] ?? '-'}',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _AssignInspectorDialog extends StatefulWidget {
  final List<Map<String, dynamic>> disciplines;
  final Future<void> Function(
    String userId,
    String disciplineCode,
    String region,
  ) onSave;

  const _AssignInspectorDialog({
    required this.disciplines,
    required this.onSave,
  });

  @override
  State<_AssignInspectorDialog> createState() => _AssignInspectorDialogState();
}

class _AssignInspectorDialogState extends State<_AssignInspectorDialog> {
  String _selectedUserId = '';
  final _regionCtrl = TextEditingController();
  late String _disciplineCode;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _disciplineCode = widget.disciplines.first['code'].toString();
  }

  @override
  void dispose() {
    _regionCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final uid = _selectedUserId.trim();
    if (uid.length < 10) {
      setState(() => _error = 'Recherchez et sélectionnez un compte utilisateur.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(uid, _disciplineCode, _regionCtrl.text.trim());
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Erreur : $e';
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nommer un Inspecteur Pédagogique (IP)'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdminUserPickerField(
                label: 'Rechercher un utilisateur *',
                onChanged: (user) {
                  setState(() {
                    _selectedUserId = user?['id']?.toString() ?? '';
                    _error = null;
                  });
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: _disciplineCode,
                decoration: const InputDecoration(
                  labelText: 'Discipline',
                  border: OutlineInputBorder(),
                ),
                items: widget.disciplines
                    .map(
                      (d) => DropdownMenuItem(
                        value: d['code'].toString(),
                        child: Text(d['label'].toString()),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _disciplineCode = val);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _regionCtrl,
                decoration: const InputDecoration(
                  labelText: 'Région / Inspection (optionnel)',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: const TextStyle(color: AppColors.error)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: const Text('Nommer'),
        ),
      ],
    );
  }
}

class _EditPlanPriceDialog extends StatefulWidget {
  final Map<String, dynamic> plan;
  final Future<void> Function(int priceFcfa) onSave;

  const _EditPlanPriceDialog({required this.plan, required this.onSave});

  @override
  State<_EditPlanPriceDialog> createState() => _EditPlanPriceDialogState();
}

class _EditPlanPriceDialogState extends State<_EditPlanPriceDialog> {
  late final TextEditingController _priceCtrl;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _priceCtrl = TextEditingController(
      text: (widget.plan['price_fcfa'] ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _priceCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final price = int.tryParse(_priceCtrl.text.trim());
    if (price == null || price < 0) {
      setState(() => _error = 'Entrez un montant valide en FCFA.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(price);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Erreur : $e';
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Tarif · ${widget.plan['label']}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _priceCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Prix en FCFA',
              border: OutlineInputBorder(),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: AppColors.error)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}
