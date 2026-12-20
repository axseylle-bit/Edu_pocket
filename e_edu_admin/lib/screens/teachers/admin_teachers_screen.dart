import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

class AdminTeachersScreen extends StatefulWidget {
  const AdminTeachersScreen({super.key});

  @override
  State<AdminTeachersScreen> createState() => _AdminTeachersScreenState();
}

class _AdminTeachersScreenState extends State<AdminTeachersScreen> {
  final _client = Supabase.instance.client;
  static const _privateBucket = 'teacher-credentials-private';

  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  String _statusFilter = 'PENDING_REVIEW';
  List<Map<String, dynamic>> _applications = [];
  Map<String, List<Map<String, dynamic>>> _docsByAppId = {};

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final rows = await _client
          .from('teacher_partner_applications')
          .select()
          .order('updated_at', ascending: false);
      final apps = List<Map<String, dynamic>>.from(rows as List);

      final docsMap = <String, List<Map<String, dynamic>>>{};
      try {
        final docRows = await _client
            .from('teacher_verification_documents')
            .select()
            .order('uploaded_at', ascending: false);
        for (final raw in (docRows as List)) {
          final doc = Map<String, dynamic>.from(raw);
          final appId = doc['application_id']?.toString() ?? '';
          if (appId.isNotEmpty) {
            docsMap.putIfAbsent(appId, () => []).add(doc);
          }
        }
      } catch (_) {
        // Les pièces justificatives restent optionnelles si la table est vide ou inaccessible.
      }

      if (!mounted) return;
      setState(() {
        _applications = apps;
        _docsByAppId = docsMap;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les dossiers enseignants : $e';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filtered {
    if (_statusFilter == 'ALL') return _applications;
    return _applications
        .where((a) => (a['verification_status']?.toString() ?? '') == _statusFilter)
        .toList();
  }

  Future<void> _reviewApplication(
    Map<String, dynamic> app,
    String newStatus, {
    bool requireReason = false,
  }) async {
    final appId = app['id']?.toString();
    if (appId == null) return;

    String? reason;
    if (requireReason) {
      final controller = TextEditingController();
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(
            newStatus == 'ADDITIONAL_INFO_REQUIRED'
                ? 'Demander un complément'
                : 'Rejeter le dossier',
          ),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Motif / message à l’enseignant',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Confirmer'),
            ),
          ],
        ),
      );
      reason = controller.text.trim();
      controller.dispose();
      if (ok != true) return;
    }

    setState(() => _isBusy = true);
    try {
      await _client.rpc(
        'admin_review_teacher_application',
        params: {
          'p_application_id': appId,
          'p_new_status': newStatus,
          'p_reason': (reason == null || reason.isEmpty) ? null : reason,
        },
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newStatus == 'APPROVED'
                ? 'Enseignant certifié (Carte Partenaire générée) !'
                : 'Décision enregistrée ($newStatus).',
          ),
          backgroundColor:
              newStatus == 'APPROVED' ? AppColors.success : AppColors.primary,
        ),
      );
      await _loadApplications();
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

  Future<void> _copySignedDocLink(Map<String, dynamic> doc) async {
    final path = doc['storage_path']?.toString() ?? '';
    if (path.isEmpty) return;
    try {
      final url = await _client.storage
          .from(_privateBucket)
          .createSignedUrl(path, 900);
      await Clipboard.setData(ClipboardData(text: url));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Lien temporaire (15 min) copié pour "${doc['original_file_name'] ?? 'justificatif'}". Collez-le dans un onglet pour consulter le document.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Impossible de générer le lien signé : $e'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = _applications
        .where((a) => a['verification_status']?.toString() == 'PENDING_REVIEW')
        .length;
    final filtered = _filtered;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enseignants Partenaires',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Vérifiez les dossiers d’habilitation et attribuez le statut Enseignant Partenaire Certifié.',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _isLoading || _isBusy ? null : _loadApplications,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Actualiser'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _filterChip('À valider ($pendingCount)', 'PENDING_REVIEW'),
              _filterChip('Certifiés', 'APPROVED'),
              _filterChip('Complément demandé', 'ADDITIONAL_INFO_REQUIRED'),
              _filterChip('Rejetés', 'REJECTED'),
              _filterChip('Tous (${_applications.length})', 'ALL'),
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
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'Aucun dossier dans cette catégorie.',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final app = filtered[index];
                          final appId = app['id']?.toString() ?? '';
                          final docs = _docsByAppId[appId] ?? const [];
                          final status =
                              app['verification_status']?.toString() ?? 'DRAFT';
                          final disciplines = (app['disciplines'] as List?)
                                  ?.map((e) => e.toString())
                                  .join(', ') ??
                              '-';
                          return Container(
                            padding: const EdgeInsets.all(18),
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
                                        app['full_name']?.toString().isNotEmpty == true
                                            ? app['full_name'].toString()
                                            : (app['email']?.toString() ?? 'Candidat'),
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ),
                                    _statusBadge(status),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 16,
                                  runSpacing: 6,
                                  children: [
                                    Text('Catégorie : ${app['teacher_category'] ?? '-'}'),
                                    if ((app['matricule_number']?.toString() ?? '').isNotEmpty)
                                      Text('Matricule : ${app['matricule_number']}'),
                                    Text('Établissement : ${app['institution_name'] ?? '-'}'),
                                    Text('Ville : ${app['city'] ?? '-'}, ${app['country'] ?? '-'}'),
                                    Text('WhatsApp : ${app['whatsapp_phone'] ?? '-'}'),
                                    Text('Disciplines : $disciplines'),
                                    if ((app['partner_card_code']?.toString() ?? '').isNotEmpty)
                                      Text(
                                        'Carte Partenaire : ${app['partner_card_code']}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.success,
                                        ),
                                      ),
                                  ],
                                ),
                                if (docs.isNotEmpty) ...[
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: docs.map((d) {
                                      return ActionChip(
                                        avatar: const Icon(Icons.description_outlined, size: 16),
                                        label: Text(
                                          '${d['document_type'] ?? 'Doc'} · ${d['original_file_name'] ?? 'fichier'}',
                                        ),
                                        onPressed: () => _copySignedDocLink(d),
                                      );
                                    }).toList(),
                                  ),
                                ],
                                const SizedBox(height: 14),
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 8,
                                  children: [
                                    if (status != 'APPROVED')
                                      FilledButton.icon(
                                        onPressed: _isBusy
                                            ? null
                                            : () => _reviewApplication(app, 'APPROVED'),
                                        icon: const Icon(Icons.verified_rounded, size: 18),
                                        label: const Text('Certifier (Approuver)'),
                                        style: FilledButton.styleFrom(
                                          backgroundColor: AppColors.success,
                                        ),
                                      ),
                                    OutlinedButton.icon(
                                      onPressed: _isBusy
                                          ? null
                                          : () => _reviewApplication(
                                                app,
                                                'ADDITIONAL_INFO_REQUIRED',
                                                requireReason: true,
                                              ),
                                      icon: const Icon(Icons.help_outline_rounded, size: 18),
                                      label: const Text('Demander complément'),
                                    ),
                                    if (status != 'REJECTED')
                                      OutlinedButton.icon(
                                        onPressed: _isBusy
                                            ? null
                                            : () => _reviewApplication(
                                                  app,
                                                  'REJECTED',
                                                  requireReason: true,
                                                ),
                                        icon: const Icon(Icons.close_rounded, size: 18),
                                        label: const Text('Rejeter'),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.error,
                                          side: const BorderSide(color: AppColors.error),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, String value) {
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

  Widget _statusBadge(String status) {
    Color color;
    String label;
    switch (status) {
      case 'APPROVED':
        color = AppColors.success;
        label = 'Certifié';
        break;
      case 'PENDING_REVIEW':
        color = Colors.orange.shade800;
        label = 'À valider';
        break;
      case 'ADDITIONAL_INFO_REQUIRED':
        color = Colors.blue.shade700;
        label = 'Complément';
        break;
      case 'REJECTED':
      case 'SUSPENDED':
        color = AppColors.error;
        label = status == 'SUSPENDED' ? 'Suspendu' : 'Rejeté';
        break;
      default:
        color = AppColors.textMuted;
        label = 'Brouillon';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
