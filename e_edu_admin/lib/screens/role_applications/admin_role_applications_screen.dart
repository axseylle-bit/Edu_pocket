import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

/// File hiérarchique des demandes d'habilitation auto-inscrites :
/// - **DPF** & **Inspecteurs IP** : validés directement par le Super Admin.
/// - **Contributeurs** : gérés par leur DPF sous quota, visibles ici en recours.
class AdminRoleApplicationsScreen extends StatefulWidget {
  const AdminRoleApplicationsScreen({super.key});

  @override
  State<AdminRoleApplicationsScreen> createState() =>
      _AdminRoleApplicationsScreenState();
}

class _AdminRoleApplicationsScreenState
    extends State<AdminRoleApplicationsScreen>
    with SingleTickerProviderStateMixin {
  final _client = Supabase.instance.client;
  late final TabController _tabController;

  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  String _statusFilter = 'PENDING';
  List<Map<String, dynamic>> _apps = const [];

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
      final rows = await _client
          .from('role_applications')
          .select()
          .order('created_at', ascending: true);
      if (!mounted) return;
      setState(() {
        _apps = List<Map<String, dynamic>>.from(rows as List);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les demandes d’habilitation : $e';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _filterForRole(String? role) {
    return _apps.where((a) {
      if (_statusFilter != 'ALL' &&
          (a['status']?.toString() ?? '') != _statusFilter) {
        return false;
      }
      final reqRole = a['requested_role']?.toString() ?? '';
      if (role == 'dpf_director') {
        return reqRole == 'dpf_director' || reqRole == 'dpf_deputy';
      }
      if (role != null && reqRole != role) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _copyProofLink(String path) async {
    try {
      final url = await _client.storage
          .from('role-application-proofs')
          .createSignedUrl(path, 900);
      await Clipboard.setData(ClipboardData(text: url));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lien temporaire (15 min) du justificatif copié.'),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible de générer le lien : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _review(Map<String, dynamic> app, String decision) async {
    String? reason;
    if (decision == 'REJECTED') {
      reason = await showDialog<String>(
        context: context,
        builder: (_) => const _AdminRejectReasonDialog(),
      );
      if (reason == null) return;
    }

    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'review_role_application',
        params: {
          'p_application_id': app['id'].toString(),
          'p_decision': decision,
          'p_reason': (reason == null || reason.isEmpty) ? null : reason,
        },
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            decision == 'APPROVED'
                ? 'Demande validée pour ${app['full_name'] ?? 'ce candidat'} !'
                : 'Demande refusée.',
          ),
          backgroundColor:
              decision == 'APPROVED' ? AppColors.success : Colors.orange.shade800,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la décision : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingDpf = _apps
        .where(
          (a) =>
              a['status']?.toString() == 'PENDING' &&
              (a['requested_role']?.toString() == 'dpf_director' ||
                  a['requested_role']?.toString() == 'dpf_deputy'),
        )
        .length;
    final pendingIp = _apps
        .where(
          (a) =>
              a['status']?.toString() == 'PENDING' &&
              a['requested_role']?.toString() == 'ip_inspector',
        )
        .length;
    final pendingContrib = _apps
        .where(
          (a) =>
              a['status']?.toString() == 'PENDING' &&
              a['requested_role']?.toString() == 'contributor',
        )
        .length;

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
                      'Demandes d’habilitation',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Validez les demandes de DPF et d’Inspecteurs IP. Les demandes de Contributeurs sont traitées par leur DPF (visibles ici en recours).',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              IconButton.outlined(
                tooltip: 'Actualiser',
                onPressed: _isLoading || _isBusy ? null : _loadData,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _statusChip('En attente', 'PENDING'),
              _statusChip('Validées', 'APPROVED'),
              _statusChip('Refusées', 'REJECTED'),
              _statusChip('Toutes', 'ALL'),
            ],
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
              Tab(text: 'DPF ($pendingDpf)'),
              Tab(text: 'Inspecteurs IP ($pendingIp)'),
              Tab(text: 'Contributeurs · recours ($pendingContrib)'),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildList(_filterForRole('dpf_director')),
                      _buildList(_filterForRole('ip_inspector')),
                      _buildList(_filterForRole('contributor')),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String label, String value) {
    final selected = _statusFilter == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textDark,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => setState(() => _statusFilter = value),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> items) {
    if (items.isEmpty) {
      return const Center(
        child: Text(
          'Aucune demande dans cette catégorie.',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, idx) {
        final a = items[idx];
        final status = a['status']?.toString() ?? 'PENDING';
        final proof = a['proof_path']?.toString().trim() ?? '';
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      a['full_name']?.toString() ?? 'Candidat',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  _badge(status),
                ],
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  if (a['requested_role']?.toString() == 'dpf_director')
                    const Text(
                      'Rang : DPF Principal',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  if (a['requested_role']?.toString() == 'dpf_deputy')
                    const Text(
                      'Rang : DPF Adjoint',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  Text('Pôle / Discipline : ${a['pole_or_discipline'] ?? '-'}'),
                  if ((a['matricule']?.toString() ?? '').isNotEmpty)
                    Text(
                      'Matricule : ${a['matricule']}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  if ((a['whatsapp_phone']?.toString() ?? '').isNotEmpty)
                    Text('WhatsApp : ${a['whatsapp_phone']}'),
                  if ((a['institution_name']?.toString() ?? '').isNotEmpty)
                    Text('Établissement : ${a['institution_name']}'),
                  if ((a['city']?.toString() ?? '').isNotEmpty)
                    Text('Ville : ${a['city']}'),
                ],
              ),
              if ((a['motivation']?.toString() ?? '').isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  a['motivation'].toString(),
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              ],
              if ((a['rejection_reason']?.toString() ?? '').isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  'Motif de refus : ${a['rejection_reason']}',
                  style: const TextStyle(color: AppColors.error),
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  if (status == 'PENDING') ...[
                    FilledButton.icon(
                      onPressed: _isBusy ? null : () => _review(a, 'APPROVED'),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text('Valider'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.success,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _isBusy ? null : () => _review(a, 'REJECTED'),
                      icon: const Icon(Icons.close_rounded, size: 18),
                      label: const Text('Refuser'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                      ),
                    ),
                  ],
                  if (proof.isNotEmpty)
                    ActionChip(
                      avatar: const Icon(Icons.attach_file_rounded, size: 16),
                      label: const Text('Copier le justificatif (15 min)'),
                      onPressed: () => _copyProofLink(proof),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _badge(String status) {
    final color = status == 'APPROVED'
        ? AppColors.success
        : (status == 'REJECTED' ? AppColors.error : Colors.orange.shade800);
    final label = status == 'APPROVED'
        ? 'Validée'
        : (status == 'REJECTED' ? 'Refusée' : 'En attente');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _AdminRejectReasonDialog extends StatefulWidget {
  const _AdminRejectReasonDialog();

  @override
  State<_AdminRejectReasonDialog> createState() =>
      _AdminRejectReasonDialogState();
}

class _AdminRejectReasonDialogState extends State<_AdminRejectReasonDialog> {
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
