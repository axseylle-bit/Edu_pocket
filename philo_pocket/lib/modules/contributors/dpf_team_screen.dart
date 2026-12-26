import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../role_applications/role_application_service.dart';

/// Gestion de l'équipe de contributeurs d'un pôle par son DPF (quota strict).
class DpfTeamScreen extends StatefulWidget {
  final String? initialPoleKey;

  const DpfTeamScreen({super.key, this.initialPoleKey});

  @override
  State<DpfTeamScreen> createState() => _DpfTeamScreenState();
}

class _DpfTeamScreenState extends State<DpfTeamScreen> {
  final _supabase = SupabaseService();
  final _appService = RoleApplicationService();
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<Map<String, dynamic>> _poles = const [];
  String? _selectedPoleKey;
  List<Map<String, dynamic>> _members = const [];
  List<RoleApplicationItem> _pendingRequests = const [];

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
      List<RoleApplicationItem> pending = const [];
      try {
        pending = await _appService.fetchAllPendingContributorRequests();
      } catch (e) {
        debugPrint('fetchAllPendingContributorRequests indisponible: $e');
      }
      var effectiveChosen = chosen;
      if (_selectedPoleKey == null &&
          widget.initialPoleKey == null &&
          pending.isNotEmpty) {
        final firstPendingPole = pending.first.poleOrDiscipline;
        if (poles.any((p) => p['pole_key'].toString() == firstPendingPole)) {
          effectiveChosen = firstPendingPole;
        }
      }
      if (effectiveChosen != null) {
        final memberRows = await _supabase.client
            .from('contrib_members')
            .select()
            .eq('pole_key', effectiveChosen)
            .order('created_at', ascending: false);
        members = List<Map<String, dynamic>>.from(memberRows as List);
        if (pending.isEmpty) {
          try {
            pending =
                await _appService.fetchPendingContributorRequests(effectiveChosen);
          } catch (e) {
            debugPrint('fetchPendingContributorRequests indisponible: $e');
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _poles = poles;
        _selectedPoleKey = effectiveChosen;
        _members = members;
        _pendingRequests = pending;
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

  Future<void> _reviewPendingRequest(
    RoleApplicationItem req,
    String decision,
  ) async {
    String? reason;
    if (decision == 'REJECTED') {
      reason = await showDialog<String>(
        context: context,
        builder: (_) => const _DpfRejectReasonDialog(),
      );
      if (reason == null) return;
    }
    setState(() => _isBusy = true);
    try {
      await _appService.reviewApplication(
        applicationId: req.id,
        decision: decision,
        reason: reason,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            decision == 'APPROVED'
                ? '${req.fullName} est maintenant Contributeur actif !'
                : 'Demande de ${req.fullName} refusée.',
          ),
          backgroundColor:
              decision == 'APPROVED' ? AppColors.primary : Colors.orange,
        ),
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

  Future<void> _openProof(String path) async {
    try {
      final url = await _appService.createProofSignedUrl(path);
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Impossible d’ouvrir le justificatif : $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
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
        breadcrumbs: [
          EduBreadcrumbItem('Accueil EduPocket', route: '/hub?view=disciplines'),
          EduBreadcrumbItem('Espace DPF', route: '/contributeurs'),
          EduBreadcrumbItem('Équipe & Candidatures'),
        ],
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
                  if (_pendingRequests.isNotEmpty) ...[
                    Text(
                      'Demandes en attente de validation (${_pendingRequests.length})',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._pendingRequests.map(
                      (req) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: const BorderSide(color: Color(0xFFD4AF37)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                req.fullName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                [
                                  if (req.poleOrDiscipline.isNotEmpty)
                                    'Pôle : ${req.poleOrDiscipline}',
                                  if (req.whatsappPhone.isNotEmpty)
                                    'WhatsApp : ${req.whatsappPhone}',
                                  if (req.institutionName.isNotEmpty)
                                    req.institutionName,
                                  if (req.city.isNotEmpty) req.city,
                                ].join(' · '),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              if (req.motivation.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(req.motivation,
                                    style: const TextStyle(fontSize: 12.8)),
                              ],
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  FilledButton.icon(
                                    onPressed: (_isBusy || quotaFull)
                                        ? null
                                        : () => _reviewPendingRequest(
                                              req,
                                              'APPROVED',
                                            ),
                                    icon: const Icon(Icons.check_rounded,
                                        size: 16),
                                    label: Text(
                                      quotaFull
                                          ? 'Quota plein'
                                          : 'Valider',
                                    ),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: _isBusy
                                        ? null
                                        : () => _reviewPendingRequest(
                                              req,
                                              'REJECTED',
                                            ),
                                    icon: const Icon(Icons.close_rounded,
                                        size: 16),
                                    label: const Text('Refuser'),
                                  ),
                                  if (req.proofPath.isNotEmpty)
                                    TextButton.icon(
                                      onPressed: () =>
                                          _openProof(req.proofPath),
                                      icon: const Icon(
                                        Icons.attach_file_rounded,
                                        size: 16,
                                      ),
                                      label: const Text('Justificatif'),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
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

class _DpfRejectReasonDialog extends StatefulWidget {
  const _DpfRejectReasonDialog();

  @override
  State<_DpfRejectReasonDialog> createState() => _DpfRejectReasonDialogState();
}

class _DpfRejectReasonDialogState extends State<_DpfRejectReasonDialog> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Refuser la demande'),
      content: TextField(
        controller: _ctrl,
        maxLines: 3,
        decoration: const InputDecoration(
          labelText: 'Motif communiqué au candidat (optionnel)',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_ctrl.text.trim()),
          child: const Text('Confirmer le refus'),
        ),
      ],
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
