import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Gestion de l'équipe de contributeurs d'un pôle par son DPF (quota strict).
class DpfTeamScreen extends StatefulWidget {
  final String? initialPoleKey;

  const DpfTeamScreen({super.key, this.initialPoleKey});

  @override
  State<DpfTeamScreen> createState() => _DpfTeamScreenState();
}

class _DpfTeamScreenState extends State<DpfTeamScreen> {
  final _supabase = SupabaseService();
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<Map<String, dynamic>> _poles = const [];
  String? _selectedPoleKey;
  List<Map<String, dynamic>> _members = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final polesRows = await _supabase.client
          .from('contrib_poles')
          .select()
          .order('label', ascending: true);
      final poles = List<Map<String, dynamic>>.from(polesRows as List);
      final chosen = _selectedPoleKey ??
          widget.initialPoleKey ??
          (poles.isNotEmpty ? poles.first['pole_key'].toString() : null);

      List<Map<String, dynamic>> members = const [];
      if (chosen != null) {
        final memberRows = await _supabase.client
            .from('contrib_members')
            .select()
            .eq('pole_key', chosen)
            .order('created_at', ascending: false);
        members = List<Map<String, dynamic>>.from(memberRows as List);
      }

      if (!mounted) return;
      setState(() {
        _poles = poles;
        _selectedPoleKey = chosen;
        _members = members;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les quotas du pôle : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _updateStatus(String memberId, String status) async {
    setState(() => _isBusy = true);
    try {
      await _supabase.client.rpc(
        'dpf_or_admin_update_contributor_status',
        params: {'p_member_id': memberId, 'p_new_status': status},
      );
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur : $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _showRecruitDialog() async {
    final poleKey = _selectedPoleKey;
    if (poleKey == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => _RecruitContributorDialog(
        poleKey: poleKey,
        onRecruit: (userId, discipline, notes) async {
          await _supabase.client.rpc(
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
    if (ok == true) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final currentPole = _poles.cast<Map<String, dynamic>?>().firstWhere(
          (p) => p?['pole_key']?.toString() == _selectedPoleKey,
          orElse: () => null,
        );
    final activeCount =
        _members.where((m) => m['status']?.toString() == 'ACTIVE').length;
    final maxCount = (currentPole?['max_contributors'] as num?)?.toInt() ?? 0;
    final quotaFull = maxCount >= 0 && activeCount >= maxCount;

    return Scaffold(
      appBar: const EduAppBar(
        title: Text('Équipe & Quota DPF'),
        backgroundColor: Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: '/contributeurs',
      ),
      floatingActionButton: (_selectedPoleKey != null && !quotaFull)
          ? FloatingActionButton.extended(
              onPressed: _isBusy ? null : _showRecruitDialog,
              backgroundColor: const Color(0xFF0F3D2E),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.person_add_alt_1_rounded),
              label: const Text('Recruter'),
            )
          : null,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        _error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  if (_poles.length > 1)
                    DropdownButtonFormField<String>(
                      initialValue: _selectedPoleKey,
                      decoration: const InputDecoration(
                        labelText: 'Pôle pédagogique',
                        border: OutlineInputBorder(),
                      ),
                      items: _poles
                          .map(
                            (p) => DropdownMenuItem(
                              value: p['pole_key'].toString(),
                              child: Text(p['label'].toString()),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        setState(() => _selectedPoleKey = val);
                        _load();
                      },
                    ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: quotaFull
                          ? Colors.orange.withValues(alpha: 0.12)
                          : const Color(0xFF0F3D2E).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: quotaFull ? Colors.orange : AppColors.primary,
                      ),
                    ),
                    child: Text(
                      quotaFull
                          ? 'Quota verrouillé atteint : $activeCount / $maxCount contributeurs actifs. Suspendez un membre ou demandez un relèvement à e_edu_admin.'
                          : 'Quota du pôle : $activeCount / $maxCount contributeurs actifs.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: quotaFull
                            ? Colors.orange.shade900
                            : AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_members.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Text('Aucun contributeur recruté dans ce pôle.'),
                      ),
                    )
                  else
                    ..._members.map((m) {
                      final status = m['status']?.toString() ?? 'ACTIVE';
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Icon(
                            status == 'ACTIVE'
                                ? Icons.verified_user_rounded
                                : Icons.pause_circle_outline_rounded,
                            color: status == 'ACTIVE'
                                ? AppColors.primary
                                : Colors.orange,
                          ),
                          title: Text(
                            m['contributor_card_code']?.toString() ?? 'Membre',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            'Discipline : ${m['discipline'] ?? '-'}\nStatut : $status',
                          ),
                          isThreeLine: true,
                          trailing: PopupMenuButton<String>(
                            onSelected: (val) =>
                                _updateStatus(m['id'].toString(), val),
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'ACTIVE',
                                child: Text('Activer'),
                              ),
                              PopupMenuItem(
                                value: 'SUSPENDED',
                                child: Text('Suspendre'),
                              ),
                              PopupMenuItem(
                                value: 'REVOKED',
                                child: Text('Révoquer'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                ],
              ),
      ),
    );
  }
}

class _RecruitContributorDialog extends StatefulWidget {
  final String poleKey;
  final Future<void> Function(String userId, String discipline, String notes)
      onRecruit;

  const _RecruitContributorDialog({
    required this.poleKey,
    required this.onRecruit,
  });

  @override
  State<_RecruitContributorDialog> createState() =>
      _RecruitContributorDialogState();
}

class _RecruitContributorDialogState extends State<_RecruitContributorDialog> {
  final _supabase = SupabaseService();
  final _searchCtrl = TextEditingController();
  final _disciplineCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  List<Map<String, dynamic>> _results = const [];
  String _selectedUserId = '';
  String _selectedUserLabel = '';
  bool _searching = false;
  bool _saving = false;
  String? _searchError;
  String? _error;

  @override
  void initState() {
    super.initState();
    _disciplineCtrl.text = widget.poleKey;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _disciplineCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _searchUsers() async {
    final q = _searchCtrl.text.trim();
    if (q.length < 2) {
      setState(() {
        _results = const [];
        _searchError = 'Saisissez au moins 2 caractères.';
      });
      return;
    }
    setState(() {
      _searching = true;
      _searchError = null;
    });
    try {
      final rows = await _supabase.client.rpc(
        'search_user_candidates_for_dpf',
        params: {'p_query': q},
      ) as List;
      if (!mounted) return;
      final list = rows
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      setState(() {
        _results = list;
        _searching = false;
        if (list.isEmpty) {
          _searchError = 'Aucun compte trouvé pour « $q ».';
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searchError = 'Recherche impossible : $e';
        _searching = false;
      });
    }
  }

  Future<void> _submit() async {
    final uid = _selectedUserId.trim();
    if (uid.length < 10) {
      setState(() => _error = 'Recherchez et sélectionnez un compte enseignant.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onRecruit(
        uid,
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
      title: const Text('Recruter un Contributeur'),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_selectedUserId.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.person_rounded,
                          size: 18, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _selectedUserLabel,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () => setState(() {
                          _selectedUserId = '';
                          _selectedUserLabel = '';
                        }),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nom, e-mail ou numéro *',
                        hintText: 'Ex. Ondo ou 077...',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onSubmitted: (_) => _searchUsers(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _searching ? null : _searchUsers,
                    child: _searching
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Chercher'),
                  ),
                ],
              ),
              if (_searchError != null) ...[
                const SizedBox(height: 6),
                Text(
                  _searchError!,
                  style: const TextStyle(fontSize: 12, color: Colors.red),
                ),
              ],
              if (_results.isNotEmpty) ...[
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 160),
                  child: Material(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _results.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (_, idx) {
                        final u = _results[idx];
                        final nom = u['nom']?.toString() ?? 'Utilisateur';
                        final contact =
                            (u['telephone']?.toString() ?? '').isNotEmpty
                                ? u['telephone'].toString()
                                : (u['email']?.toString() ?? '');
                        return ListTile(
                          dense: true,
                          title: Text(nom,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(contact,
                              overflow: TextOverflow.ellipsis),
                          onTap: () => setState(() {
                            _selectedUserId = u['id']?.toString() ?? '';
                            _selectedUserLabel =
                                contact.isNotEmpty ? '$nom · $contact' : nom;
                            _results = const [];
                            _error = null;
                          }),
                        );
                      },
                    ),
                  ),
                ),
              ],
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
                Text(_error!, style: const TextStyle(color: Colors.red)),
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
