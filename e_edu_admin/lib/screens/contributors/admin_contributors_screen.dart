import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/admin_user_picker_field.dart';

/// Gestion centralisée des **Directeurs Pédagogiques (DPF)**, de leurs
/// **quotas verrouillés** par pôle et des **Enseignants Contributeurs** recrutés.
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
  List<Map<String, dynamic>> _members = const [];
  Map<String, Map<String, dynamic>> _usersById = const {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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

      final poles = List<Map<String, dynamic>>.from(polesRows as List);
      final members = List<Map<String, dynamic>>.from(membersRows as List);

      final ids = <String>{};
      for (final p in poles) {
        final dpfId = p['dpf_user_id']?.toString() ?? '';
        if (dpfId.isNotEmpty) ids.add(dpfId);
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

      if (!mounted) return;
      setState(() {
        _poles = poles;
        _members = members;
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
          Row(
            children: [
              const Expanded(
                child: Column(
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
                      'Gérez les Directeurs de Pôles et de Filières (DPF), leurs quotas verrouillés et les Enseignants Contributeurs (nombre limité) qui collaborent avec eux.',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _isLoading || _isBusy ? null : _recruitContributor,
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text('Recruter'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                tooltip: 'Actualiser',
                onPressed: _isLoading || _isBusy ? null : _loadData,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
              Tab(text: 'Pôles & Quotas DPF (${_poles.length})'),
              Tab(text: 'Contributeurs (${_members.length})'),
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
                    ],
                  ),
          ),
        ],
      ),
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
                    Text('DPF : ${_userLabel(p['dpf_user_id']?.toString())}'),
                    const SizedBox(height: 2),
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
