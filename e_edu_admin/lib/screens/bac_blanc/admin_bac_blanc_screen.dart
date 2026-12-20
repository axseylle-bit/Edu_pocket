import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

class AdminBacBlancScreen extends StatefulWidget {
  const AdminBacBlancScreen({super.key});

  @override
  State<AdminBacBlancScreen> createState() => _AdminBacBlancScreenState();
}

class _AdminBacBlancScreenState extends State<AdminBacBlancScreen> {
  final _client = Supabase.instance.client;
  static const _sessionStatuses = <String, String>{
    'a_venir': 'À venir',
    'inscriptions_ouvertes': 'Inscriptions ouvertes',
    'en_cours': 'Épreuves en cours',
    'correction': 'En correction',
    'delibere': 'Délibéré',
  };

  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  List<Map<String, dynamic>> _sessions = [];
  String? _selectedSessionId;
  List<Map<String, dynamic>> _registrations = [];
  Map<String, String> _seriesById = {};
  Map<String, Map<String, dynamic>> _studentsById = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final sessionRows = await _client
          .from('mock_exam_sessions')
          .select()
          .order('date_debut', ascending: false);
      final sessions = List<Map<String, dynamic>>.from(sessionRows as List);

      final seriesMap = <String, String>{};
      try {
        final seriesRows = await _client.from('mock_exam_series').select('id, code, libelle');
        for (final raw in (seriesRows as List)) {
          final s = Map<String, dynamic>.from(raw);
          final id = s['id']?.toString();
          if (id != null) {
            seriesMap[id] = s['code']?.toString() ?? '-';
          }
        }
      } catch (_) {}

      String? selectedId = _selectedSessionId;
      if (sessions.isNotEmpty &&
          (selectedId == null || !sessions.any((s) => s['id']?.toString() == selectedId))) {
        selectedId = sessions.first['id']?.toString();
      }

      if (!mounted) return;
      setState(() {
        _sessions = sessions;
        _seriesById = seriesMap;
        _selectedSessionId = selectedId;
        _isLoading = false;
      });

      if (selectedId != null) {
        await _loadRegistrations(selectedId);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les sessions Bac Blanc : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _loadRegistrations(String sessionId) async {
    try {
      final rows = await _client
          .from('mock_exam_registrations')
          .select()
          .eq('session_id', sessionId)
          .order('created_at', ascending: false);
      final regs = List<Map<String, dynamic>>.from(rows as List);

      final studentIds = regs
          .map((r) => r['student_id']?.toString())
          .whereType<String>()
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      final studentsMap = <String, Map<String, dynamic>>{};
      if (studentIds.isNotEmpty) {
        try {
          final uRows = await _client
              .from('utilisateurs')
              .select('id, nom, prenom, email')
              .inFilter('id', studentIds);
          for (final raw in (uRows as List)) {
            final u = Map<String, dynamic>.from(raw);
            final id = u['id']?.toString();
            if (id != null) studentsMap[id] = u;
          }
        } catch (_) {}
      }

      if (!mounted) return;
      setState(() {
        _registrations = regs;
        _studentsById = studentsMap;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Erreur lors du chargement des inscrits : $e');
    }
  }

  Future<void> _toggleEnabled(Map<String, dynamic> session, bool enabled) async {
    final id = session['id']?.toString();
    if (id == null) return;
    setState(() => _isBusy = true);
    try {
      await _client
          .from('mock_exam_sessions')
          .update({'is_enabled': enabled, 'updated_at': DateTime.now().toUtc().toIso8601String()})
          .eq('id', id);
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _changeStatus(Map<String, dynamic> session, String newStatus) async {
    final id = session['id']?.toString();
    if (id == null) return;
    setState(() => _isBusy = true);
    try {
      await _client
          .from('mock_exam_sessions')
          .update({'statut': newStatus, 'updated_at': DateTime.now().toUtc().toIso8601String()})
          .eq('id', id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Statut de session mis à jour : ${_sessionStatuses[newStatus] ?? newStatus}'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _deliberateSession(Map<String, dynamic> session) async {
    final id = session['id']?.toString();
    if (id == null) return;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Lancer la délibération officielle ?'),
        content: Text(
          'Session : ${session['titre'] ?? '-'}\n\n'
          'Les moyennes générales et résultats (Admis / 2e tour / Ajourné) seront calculés pour tous les candidats ayant un paiement validé, et la session passera en statut « Délibéré ».',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('Délibérer'),
          ),
        ],
      ),
    );
    if (ok != true) return;

    setState(() => _isBusy = true);
    try {
      final count = await _client.rpc(
        'deliberate_mock_exam_session',
        params: {'p_session_id': id},
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Délibération terminée ($count candidats traités).'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur de délibération : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _markRegistrationPaid(Map<String, dynamic> reg) async {
    final id = reg['id']?.toString();
    if (id == null) return;
    setState(() => _isBusy = true);
    try {
      await _client
          .from('mock_exam_registrations')
          .update({'statut_paiement': 'paye', 'updated_at': DateTime.now().toUtc().toIso8601String()})
          .eq('id', id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Inscription marquée comme payée.'),
          backgroundColor: AppColors.success,
        ),
      );
      if (_selectedSessionId != null) {
        await _loadRegistrations(_selectedSessionId!);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  String _formatDate(dynamic value) {
    if (value == null) return '-';
    try {
      final d = DateTime.parse(value.toString()).toLocal();
      return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    } catch (_) {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      'Pilotage Bac Blanc',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Gérez les sessions d’examen blanc, les inscriptions candidats et la délibération officielle.',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _isLoading || _isBusy ? null : _loadData,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Actualiser'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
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
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    children: [
                      const Text(
                        'Sessions configurées',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ..._sessions.map((s) {
                        final id = s['id']?.toString() ?? '';
                        final isSelected = id == _selectedSessionId;
                        final statut = s['statut']?.toString() ?? 'a_venir';
                        final isEnabled = s['is_enabled'] == true;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.border,
                              width: isSelected ? 1.8 : 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        setState(() => _selectedSessionId = id);
                                        _loadRegistrations(id);
                                      },
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${s['type_examen'] ?? 'BAC'} · ${s['titre'] ?? 'Session'}',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.textDark,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Du ${_formatDate(s['date_debut'])} au ${_formatDate(s['date_fin'])} · Clôture : ${_formatDate(s['date_cloture_inscriptions'])} · ${s['prix_fcfa'] ?? 0} FCFA',
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              color: AppColors.textMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Switch(
                                    value: isEnabled,
                                    onChanged: _isBusy ? null : (v) => _toggleEnabled(s, v),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  DropdownButton<String>(
                                    value: _sessionStatuses.containsKey(statut) ? statut : 'a_venir',
                                    items: _sessionStatuses.entries
                                        .map((e) => DropdownMenuItem(
                                              value: e.key,
                                              child: Text(e.value),
                                            ))
                                        .toList(),
                                    onChanged: _isBusy
                                        ? null
                                        : (v) {
                                            if (v != null && v != statut) {
                                              _changeStatus(s, v);
                                            }
                                          },
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      setState(() => _selectedSessionId = id);
                                      _loadRegistrations(id);
                                    },
                                    icon: const Icon(Icons.people_outline, size: 18),
                                    label: const Text('Voir les inscrits'),
                                  ),
                                  FilledButton.icon(
                                    onPressed: _isBusy ? null : () => _deliberateSession(s),
                                    icon: const Icon(Icons.gavel_rounded, size: 18),
                                    label: const Text('Délibérer'),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 20),
                      Text(
                        'Candidats inscrits (${_registrations.length})',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: _registrations.isEmpty
                            ? const Padding(
                                padding: EdgeInsets.all(24),
                                child: Center(
                                  child: Text(
                                    'Aucun candidat inscrit sur cette session.',
                                    style: TextStyle(color: AppColors.textMuted),
                                  ),
                                ),
                              )
                            : SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: DataTable(
                                  columns: const [
                                    DataColumn(label: Text('Candidat')),
                                    DataColumn(label: Text('Série')),
                                    DataColumn(label: Text('Table')),
                                    DataColumn(label: Text('Anonymat')),
                                    DataColumn(label: Text('Paiement')),
                                    DataColumn(label: Text('Moyenne / Résultat')),
                                    DataColumn(label: Text('Action')),
                                  ],
                                  rows: _registrations.map((r) {
                                    final stu = _studentsById[r['student_id']?.toString() ?? ''];
                                    final name = stu == null
                                        ? (r['student_id']?.toString() ?? '-')
                                        : '${stu['prenom'] ?? ''} ${stu['nom'] ?? ''}'.trim();
                                    final payStatus = r['statut_paiement']?.toString() ?? 'en_attente';
                                    final avg = r['moyenne_generale'];
                                    final res = r['statut_resultat'];
                                    return DataRow(
                                      cells: [
                                        DataCell(Text(name.isEmpty ? (stu?['email']?.toString() ?? '-') : name)),
                                        DataCell(Text(_seriesById[r['serie_id']?.toString() ?? ''] ?? '-')),
                                        DataCell(Text(r['numero_table_virtuel']?.toString() ?? '-')),
                                        DataCell(Text(r['code_anonymat']?.toString() ?? '-')),
                                        DataCell(
                                          Text(
                                            payStatus,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: payStatus == 'paye'
                                                  ? AppColors.success
                                                  : Colors.orange.shade800,
                                            ),
                                          ),
                                        ),
                                        DataCell(
                                          Text(
                                            avg == null ? '-' : '$avg/20 · ${res ?? ''}',
                                          ),
                                        ),
                                        DataCell(
                                          payStatus == 'paye'
                                              ? const Text('Validé', style: TextStyle(color: AppColors.textMuted))
                                              : OutlinedButton(
                                                  onPressed: _isBusy ? null : () => _markRegistrationPaid(r),
                                                  child: const Text('Marquer payé'),
                                                ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
