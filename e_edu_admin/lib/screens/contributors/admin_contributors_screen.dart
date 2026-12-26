import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/admin_user_picker_field.dart';

const String _dpfSpaceAccessUrl =
    'https://edupocket-philopocket.onrender.com/#/equipe-pedagogique';

/// Gestion centralisée des **Directeurs de Pôles et de Filières (DPF)**,
/// des **DPF Adjoints**, des **quotas verrouillés** par pôle et des
/// **Enseignants Contributeurs**.
class AdminContributorsScreen extends StatefulWidget {
  const AdminContributorsScreen({super.key});

  @override
  State<AdminContributorsScreen> createState() =>
      _AdminContributorsScreenState();
}

class _AdminContributorsScreenState extends State<AdminContributorsScreen>
    with SingleTickerProviderStateMixin {
  final _client = Supabase.instance.client;
  late final TabController _tabController;

  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<Map<String, dynamic>> _poles = const [];
  List<Map<String, dynamic>> _deputies = const [];
  List<Map<String, dynamic>> _members = const [];
  List<Map<String, dynamic>> _chapterAssignments = const [];
  String? _chaptersError;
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
      final polesRows = await _client
          .from('contrib_poles')
          .select()
          .order('label', ascending: true);
      final membersRows = await _client
          .from('contrib_members')
          .select()
          .order('created_at', ascending: false);

      List<Map<String, dynamic>> deputies = const [];
      try {
        final depRows = await _client
            .from('contrib_pole_deputies')
            .select()
            .eq('is_active', true)
            .order('created_at', ascending: false);
        deputies = List<Map<String, dynamic>>.from(depRows as List);
      } catch (_) {
        // Table absente tant que la migration 20270104 n'est pas jouée.
      }

      final poles = List<Map<String, dynamic>>.from(polesRows as List);
      final members = List<Map<String, dynamic>>.from(membersRows as List);

      final ids = <String>{};
      for (final p in poles) {
        final dpfId = p['dpf_user_id']?.toString() ?? '';
        if (dpfId.isNotEmpty) ids.add(dpfId);
      }
      for (final d in deputies) {
        final uid = d['user_id']?.toString() ?? '';
        if (uid.isNotEmpty) ids.add(uid);
      }
      for (final m in members) {
        final uid = m['user_id']?.toString() ?? '';
        if (uid.isNotEmpty) ids.add(uid);
      }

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

      List<Map<String, dynamic>> chapterAssignments = const [];
      String? chaptersError;
      try {
        final chapRes = await _client.rpc(
          'dpf_list_pole_chapter_assignments',
          params: {'p_pole_key': null},
        );
        if (chapRes is List) {
          chapterAssignments =
              chapRes.map((e) => Map<String, dynamic>.from(e as Map)).toList();
        }
      } catch (e) {
        chaptersError =
            'Impossible de charger les demandes de chapitres (vérifiez que la migration SQL 20270109 a été exécutée dans Supabase) : $e';
      }

      if (!mounted) return;
      setState(() {
        _poles = poles;
        _deputies = deputies;
        _members = members;
        _chapterAssignments = chapterAssignments;
        _chaptersError = chaptersError;
        _usersById = usersMap;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les Contributeurs & DPF : $e';
        _isLoading = false;
      });
    }
  }

  String _userLabel(String? uid) {
    if (uid == null || uid.isEmpty) return 'Non assigné';
    final u = _usersById[uid];
    if (u == null) return uid;
    final nom = u['nom']?.toString().trim() ?? '';
    final email = u['email']?.toString().trim() ?? '';
    if (nom.isNotEmpty && email.isNotEmpty) return '$nom ($email)';
    return nom.isNotEmpty ? nom : (email.isNotEmpty ? email : uid);
  }

  Future<void> _editPole(Map<String, dynamic> pole) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _EditPoleQuotaDialog(
        pole: pole,
        initialDpfLabel: _userLabel(pole['dpf_user_id']?.toString()),
        onSave: (dpfUserId, maxContributors) async {
          await _client.rpc(
            'admin_assign_dpf_pole',
            params: {
              'p_pole_key': pole['pole_key'].toString(),
              'p_dpf_user_id': dpfUserId.isEmpty ? null : dpfUserId,
              'p_max_contributors': maxContributors,
            },
          );
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  Future<void> _assignDpfQuick() async {
    if (_poles.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _AssignDpfPoleDialog(
        poles: _poles,
        onSave: (poleKey, dpfUserId, maxContributors) async {
          await _client.rpc(
            'admin_assign_dpf_pole',
            params: {
              'p_pole_key': poleKey,
              'p_dpf_user_id': dpfUserId.isEmpty ? null : dpfUserId,
              'p_max_contributors': maxContributors,
            },
          );
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  Future<void> _assignDeputy() async {
    if (_poles.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _AssignDeputyDialog(
        poles: _poles,
        onSave: (poleKey, userId) async {
          await _client.rpc(
            'admin_or_dpf_assign_deputy',
            params: {'p_pole_key': poleKey, 'p_user_id': userId},
          );
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  Future<void> _removeDeputy(String poleKey, String userId) async {
    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'admin_or_dpf_remove_deputy',
        params: {'p_pole_key': poleKey, 'p_user_id': userId},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('DPF Adjoint retiré du pôle.'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du retrait : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _copyDpfLink() async {
    await Clipboard.setData(const ClipboardData(text: _dpfSpaceAccessUrl));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lien d’accès Espace DPF & Contributeurs copié !'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  Future<void> _recruitContributor() async {
    if (_poles.isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _AdminRecruitContributorDialog(
        poles: _poles,
        onRecruit: (userId, poleKey, discipline, notes) async {
          await _client.rpc(
            'dpf_or_admin_recruit_contributor',
            params: {
              'p_user_id': userId,
              'p_pole_key': poleKey,
              'p_discipline': discipline,
              'p_notes': notes,
            },
          );
        },
      ),
    );
    if (ok == true) await _loadData();
  }

  Future<void> _updateMemberStatus(String memberId, String newStatus) async {
    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'dpf_or_admin_update_contributor_status',
        params: {'p_member_id': memberId, 'p_new_status': newStatus},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Statut contributeur mis à jour : $newStatus'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de mise à jour : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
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
                    'Contributeurs & DPF',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Désignez les DPF (noyau dur), leurs DPF Adjoints, réglez les quotas et suivez les Enseignants Contributeurs.',
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _assignDpfQuick,
                    icon: const Icon(Icons.admin_panel_settings_rounded, size: 18),
                    label: const Text('Désigner un DPF'),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.indigo.shade700,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _assignDeputy,
                    icon: const Icon(Icons.group_add_rounded, size: 18),
                    label: const Text('Désigner un DPF Adjoint'),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.indigo.shade500,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _recruitContributor,
                    icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                    label: const Text('Recruter Contributeur'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _copyDpfLink,
                    icon: const Icon(Icons.link_rounded, size: 18),
                    label: const Text('Copier lien d’accès DPF'),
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
              color: Colors.indigo.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.indigo.withValues(alpha: 0.25)),
            ),
            child: const Text(
              'Accès à l’espace DPF : 1) La personne crée un compte EduPocket · 2) Désignez-la ici (DPF ou DPF Adjoint) par nom, email ou téléphone · 3) Envoyez-lui le lien d’accès : dès sa connexion, son espace de gestion du pôle s’ouvre automatiquement.',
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
            isScrollable: true,
            labelColor: AppColors.primary,
            tabs: [
              Tab(text: 'Pôles & Quotas DPF (${_poles.length})'),
              Tab(text: 'Contributeurs (${_members.length})'),
              Tab(
                text:
                    'Chapitres / Notions (${_chapterAssignments.where((e) => e['status'] == 'REQUESTED').length})',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildPolesTab(),
                      _buildMembersTab(),
                      _buildChapterAssignmentsTab(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  String _formatDateFr(dynamic rawIso) {
    if (rawIso == null) return '';
    final dt = DateTime.tryParse(rawIso.toString())?.toLocal();
    if (dt == null) return '';
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    return '$d/$m/${dt.year}';
  }

  bool _isOverdue(dynamic rawIso) {
    if (rawIso == null) return false;
    final dt = DateTime.tryParse(rawIso.toString())?.toLocal();
    if (dt == null) return false;
    return DateTime.now().isAfter(dt);
  }

  Future<void> _decideChapter(
    String assignmentId,
    String decision, {
    int deadlineDays = 14,
  }) async {
    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'dpf_decide_chapter_assignment',
        params: {
          'p_assignment_id': assignmentId,
          'p_decision': decision,
          'p_note': null,
          'p_deadline_days': deadlineDays,
        },
      );
      if (!mounted) return;
      final msg = decision == 'APPROVED'
          ? 'Chapitre ouvert (deadline : $deadlineDays jours).'
          : (decision == 'COMPLETED'
              ? 'Chapitre marqué validé ! Le Contributeur peut en demander un nouveau.'
              : 'Demande de chapitre refusée.');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          content: Text('Erreur : $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _promptApproveChapterWithDeadline(String assignmentId) async {
    final days = await showDialog<int>(
      context: context,
      builder: (ctx) => SimpleDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Fixer la deadline du chapitre'),
        children: [
          for (final opt in const [
            (7, '7 jours (court)'),
            (14, '14 jours (recommandé)'),
            (21, '21 jours'),
            (30, '30 jours'),
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.of(ctx).pop(opt.$1),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  opt.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
        ],
      ),
    );
    if (days == null || !mounted) return;
    await _decideChapter(assignmentId, 'APPROVED', deadlineDays: days);
  }

  Future<void> _extendChapterDeadline(String assignmentId) async {
    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'dpf_extend_chapter_deadline',
        params: {'p_assignment_id': assignmentId, 'p_extra_days': 7},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deadline majorée de +7 jours (prolongation unique 1/1).'),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          content: Text('Erreur : $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Widget _buildChapterAssignmentsTab() {
    if (_chaptersError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            _chaptersError!,
            style: const TextStyle(color: AppColors.error),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (_chapterAssignments.isEmpty) {
      return const Center(
        child: Text(
          'Aucune demande de chapitre / notion en attente ou en cours pour le moment.',
        ),
      );
    }
    return ListView.separated(
      itemCount: _chapterAssignments.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final item = _chapterAssignments[idx];
        final st = (item['status'] ?? 'REQUESTED').toString();
        final id = item['id'].toString();
        final conflict = item['conflict_holder_name']?.toString() ?? '';
        final hasConflict = conflict.trim().isNotEmpty;
        final dueStr = _formatDateFr(item['due_at']);
        final overdue = st == 'APPROVED' && _isOverdue(item['due_at']);
        final extCount = (item['deadline_extended_count'] as num?)?.toInt() ?? 0;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: hasConflict ? Colors.orange : AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item['notion_key']} (${item['niveau']})',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  Chip(
                    label: Text(
                      st == 'REQUESTED'
                          ? 'En attente'
                          : (st == 'APPROVED'
                              ? 'Ouvert'
                              : (st == 'COMPLETED' ? 'Validé' : 'Refusé')),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Contributeur : ${item['contributor_name']} · Pôle : ${item['pole_key']}',
                style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
              if (dueStr.isNotEmpty && st == 'APPROVED') ...[
                const SizedBox(height: 4),
                Text(
                  'Échéance : $dueStr${extCount >= 1 ? ' · Majorée (1/1 max)' : ''}${overdue ? ' · ⚠ Dépassée' : ''}',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: overdue ? AppColors.error : AppColors.success,
                  ),
                ),
              ],
              if (hasConflict) ...[
                const SizedBox(height: 6),
                Text(
                  '⚠ Attention doublon : déjà attribué à $conflict',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: Colors.orange.shade900,
                  ),
                ),
              ],
              if (st == 'REQUESTED' || st == 'APPROVED') ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (st == 'REQUESTED')
                      FilledButton.icon(
                        onPressed: _isBusy
                            ? null
                            : () => _promptApproveChapterWithDeadline(id),
                        icon: const Icon(Icons.lock_open_rounded, size: 16),
                        label: const Text('Ouvrir (avec deadline)'),
                      ),
                    if (st == 'APPROVED')
                      FilledButton.icon(
                        onPressed: _isBusy
                            ? null
                            : () => _decideChapter(id, 'COMPLETED'),
                        icon: const Icon(Icons.verified_rounded, size: 16),
                        label: const Text('Marquer validé'),
                      ),
                    if (st == 'APPROVED' && extCount < 1)
                      OutlinedButton.icon(
                        onPressed:
                            _isBusy ? null : () => _extendChapterDeadline(id),
                        icon: const Icon(Icons.more_time_rounded, size: 16),
                        label: const Text('Majorer deadline (+7 j · 1×)'),
                      ),
                    if (st == 'REQUESTED')
                      OutlinedButton.icon(
                        onPressed: _isBusy
                            ? null
                            : () => _decideChapter(id, 'REJECTED'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: const BorderSide(color: AppColors.error),
                        ),
                        icon: const Icon(Icons.close_rounded, size: 16),
                        label: const Text('Refuser'),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildPolesTab() {
    if (_poles.isEmpty) {
      return const Center(child: Text('Aucun pôle configuré.'));
    }
    return ListView.separated(
      itemCount: _poles.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final p = _poles[idx];
        final key = p['pole_key']?.toString() ?? '';
        final max = (p['max_contributors'] as num?)?.toInt() ?? 0;
        final active = _members
            .where(
              (m) =>
                  m['pole_key']?.toString() == key &&
                  m['status']?.toString() == 'ACTIVE',
            )
            .length;
        final full = active >= max;
        final poleDeputies = _deputies
            .where((d) => d['pole_key']?.toString() == key)
            .toList();
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: full ? Colors.orange.shade400 : AppColors.border,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['label']?.toString() ?? key,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'DPF (noyau dur) : ${_userLabel(p['dpf_user_id']?.toString())}',
                    ),
                    if (poleDeputies.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: poleDeputies.map((d) {
                          final depUid = d['user_id']?.toString() ?? '';
                          return InputChip(
                            label: Text(
                              'Adjoint : ${_userLabel(depUid)}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            onDeleted: _isBusy || depUid.isEmpty
                                ? null
                                : () => _removeDeputy(key, depUid),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 4),
                    Text(
                      'Quota verrouillé : $active / $max contributeurs actifs',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: full ? Colors.orange.shade800 : AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: _isBusy ? null : () => _editPole(p),
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Configurer'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMembersTab() {
    if (_members.isEmpty) {
      return const Center(
        child: Text('Aucun Enseignant Contributeur recruté pour le moment.'),
      );
    }
    return ListView.separated(
      itemCount: _members.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final m = _members[idx];
        final status = m['status']?.toString() ?? 'ACTIVE';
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
                      _userLabel(m['user_id']?.toString()),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pôle : ${m['pole_key']} · Discipline : ${m['discipline'] ?? '-'} · Carte : ${m['contributor_card_code'] ?? '-'}',
                    ),
                    Text(
                      'Statut : $status',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: status == 'ACTIVE'
                            ? AppColors.success
                            : Colors.orange.shade800,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                enabled: !_isBusy,
                onSelected: (val) =>
                    _updateMemberStatus(m['id'].toString(), val),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'ACTIVE', child: Text('Activer')),
                  PopupMenuItem(value: 'SUSPENDED', child: Text('Suspendre')),
                  PopupMenuItem(value: 'REVOKED', child: Text('Révoquer')),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EditPoleQuotaDialog extends StatefulWidget {
  final Map<String, dynamic> pole;
  final String? initialDpfLabel;
  final Future<void> Function(String dpfUserId, int maxContributors) onSave;

  const _EditPoleQuotaDialog({
    required this.pole,
    this.initialDpfLabel,
    required this.onSave,
  });

  @override
  State<_EditPoleQuotaDialog> createState() => _EditPoleQuotaDialogState();
}

class _EditPoleQuotaDialogState extends State<_EditPoleQuotaDialog> {
  late String _selectedDpfUserId;
  late final TextEditingController _quotaCtrl;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedDpfUserId = widget.pole['dpf_user_id']?.toString() ?? '';
    _quotaCtrl = TextEditingController(
      text: (widget.pole['max_contributors'] ?? 5).toString(),
    );
  }

  @override
  void dispose() {
    _quotaCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final quota = int.tryParse(_quotaCtrl.text.trim());
    if (quota == null || quota < 0 || quota > 100) {
      setState(() => _error = 'Entrez un quota entre 0 et 100.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_selectedDpfUserId.trim(), quota);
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
      title: Text('Configurer ${widget.pole['label']}'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdminUserPickerField(
                label: 'Rechercher le DPF',
                initialUserId: _selectedDpfUserId,
                initialUserLabel: _selectedDpfUserId.isNotEmpty
                    ? widget.initialDpfLabel
                    : null,
                allowClear: true,
                onChanged: (user) {
                  setState(() {
                    _selectedDpfUserId = user?['id']?.toString() ?? '';
                  });
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _quotaCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quota maximum de contributeurs',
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
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}

class _AdminRecruitContributorDialog extends StatefulWidget {
  final List<Map<String, dynamic>> poles;
  final Future<void> Function(
    String userId,
    String poleKey,
    String discipline,
    String notes,
  ) onRecruit;

  const _AdminRecruitContributorDialog({
    required this.poles,
    required this.onRecruit,
  });

  @override
  State<_AdminRecruitContributorDialog> createState() =>
      _AdminRecruitContributorDialogState();
}

class _AdminRecruitContributorDialogState
    extends State<_AdminRecruitContributorDialog> {
  String _selectedUserId = '';
  final _disciplineCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  late String _poleKey;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _poleKey = widget.poles.first['pole_key'].toString();
    _disciplineCtrl.text = _poleKey;
  }

  @override
  void dispose() {
    _disciplineCtrl.dispose();
    _notesCtrl.dispose();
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
      await widget.onRecruit(
        uid,
        _poleKey,
        _disciplineCtrl.text.trim(),
        _notesCtrl.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Recrutement refusé : $e';
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Recruter un Enseignant Contributeur'),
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
                initialValue: _poleKey,
                decoration: const InputDecoration(
                  labelText: 'Pôle pédagogique',
                  border: OutlineInputBorder(),
                ),
                items: widget.poles
                    .map(
                      (p) => DropdownMenuItem(
                        value: p['pole_key'].toString(),
                        child: Text(p['label'].toString()),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _poleKey = val);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _disciplineCtrl,
                decoration: const InputDecoration(
                  labelText: 'Discipline',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Note interne (optionnel)',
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
          child: const Text('Recruter'),
        ),
      ],
    );
  }
}

class _AssignDpfPoleDialog extends StatefulWidget {
  final List<Map<String, dynamic>> poles;
  final Future<void> Function(
    String poleKey,
    String dpfUserId,
    int maxContributors,
  ) onSave;

  const _AssignDpfPoleDialog({
    required this.poles,
    required this.onSave,
  });

  @override
  State<_AssignDpfPoleDialog> createState() => _AssignDpfPoleDialogState();
}

class _AssignDpfPoleDialogState extends State<_AssignDpfPoleDialog> {
  late String _poleKey;
  late TextEditingController _quotaCtrl;
  String? _selectedUserId;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _poleKey = widget.poles.first['pole_key'].toString();
    _quotaCtrl = TextEditingController(
      text: (widget.poles.first['max_contributors'] ?? 5).toString(),
    );
  }

  @override
  void dispose() {
    _quotaCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final uid = _selectedUserId?.trim() ?? '';
    final max = int.tryParse(_quotaCtrl.text.trim()) ?? 5;
    if (uid.isEmpty) {
      setState(() => _error = 'Sélectionnez un utilisateur.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_poleKey, uid, max);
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
      title: const Text('Désigner un DPF (noyau dur)'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _poleKey,
                decoration: const InputDecoration(
                  labelText: 'Pôle / Filière',
                  border: OutlineInputBorder(),
                ),
                items: widget.poles
                    .map(
                      (p) => DropdownMenuItem(
                        value: p['pole_key'].toString(),
                        child: Text(p['label'].toString()),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val == null) return;
                  final found = widget.poles.firstWhere(
                    (p) => p['pole_key'].toString() == val,
                  );
                  setState(() {
                    _poleKey = val;
                    _quotaCtrl.text =
                        (found['max_contributors'] ?? 5).toString();
                  });
                },
              ),
              const SizedBox(height: 12),
              AdminUserPickerField(
                label: 'Rechercher le DPF (nom, email ou téléphone)',
                onChanged: (user) =>
                    setState(() => _selectedUserId = user?['id']?.toString()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _quotaCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quota maximum de Contributeurs',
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
          child: const Text('Désigner'),
        ),
      ],
    );
  }
}

class _AssignDeputyDialog extends StatefulWidget {
  final List<Map<String, dynamic>> poles;
  final Future<void> Function(String poleKey, String userId) onSave;

  const _AssignDeputyDialog({
    required this.poles,
    required this.onSave,
  });

  @override
  State<_AssignDeputyDialog> createState() => _AssignDeputyDialogState();
}

class _AssignDeputyDialogState extends State<_AssignDeputyDialog> {
  late String _poleKey;
  String? _selectedUserId;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _poleKey = widget.poles.first['pole_key'].toString();
  }

  Future<void> _submit() async {
    final uid = _selectedUserId?.trim() ?? '';
    if (uid.isEmpty) {
      setState(() => _error = 'Sélectionnez un utilisateur.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_poleKey, uid);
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
      title: const Text('Désigner un DPF Adjoint'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _poleKey,
                decoration: const InputDecoration(
                  labelText: 'Pôle / Filière',
                  border: OutlineInputBorder(),
                ),
                items: widget.poles
                    .map(
                      (p) => DropdownMenuItem(
                        value: p['pole_key'].toString(),
                        child: Text(p['label'].toString()),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _poleKey = val);
                },
              ),
              const SizedBox(height: 12),
              AdminUserPickerField(
                label: 'Rechercher le DPF Adjoint (nom, email ou téléphone)',
                onChanged: (user) =>
                    setState(() => _selectedUserId = user?['id']?.toString()),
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
          child: const Text('Désigner'),
        ),
      ],
    );
  }
}
