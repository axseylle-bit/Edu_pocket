import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

/// Tableau de bord administrateur des rapports générés par Aleckse
/// en Mode Supervision (`public.course_reports`).
class AdminCourseReportsScreen extends StatefulWidget {
  const AdminCourseReportsScreen({super.key});

  @override
  State<AdminCourseReportsScreen> createState() =>
      _AdminCourseReportsScreenState();
}

class _AdminCourseReportsScreenState extends State<AdminCourseReportsScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  String? _errorMessage;
  List<Map<String, dynamic>> _reports = const [];

  String _statusFilter = 'all';
  String _roleFilter = 'all';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchReports();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchReports() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final rows = await _client
          .from('course_reports')
          .select()
          .order('created_at', ascending: false)
          .limit(200);

      if (!mounted) return;
      setState(() {
        _reports = (rows as List)
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList();
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Impossible de charger les rapports de supervision (course_reports) : $e';
      });
    }
  }

  List<Map<String, dynamic>> get _filteredReports {
    final q = _searchQuery.trim().toLowerCase();
    return _reports.where((r) {
      final status = (r['course_status'] ?? '').toString().trim().toLowerCase();
      final role = (r['author_role'] ?? '').toString().trim().toLowerCase();
      if (_statusFilter != 'all' && status != _statusFilter) return false;
      if (_roleFilter != 'all' && role != _roleFilter) return false;
      if (q.isEmpty) return true;

      final haystack = [
        r['discipline'],
        r['niveau'],
        r['chapitre'],
        r['course_key'],
        r['author_name'],
        r['course_state'],
      ].map((v) => (v ?? '').toString().toLowerCase()).join(' ');
      return haystack.contains(q);
    }).toList();
  }

  static String _roleLabel(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'ip':
      case 'ip_inspector':
        return 'IP';
      case 'dpf_principal':
      case 'dpf_director':
        return 'DPF principal';
      case 'dpfa':
      case 'dpf_deputy':
        return 'DPFA';
      case 'admin':
        return 'Admin';
      default:
        return raw.isNotEmpty ? raw : 'Superviseur';
    }
  }

  static String _statusLabel(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'valide':
        return 'Validé';
      case 'corrige':
        return 'Corrigé';
      case 'en_attente_validation':
        return 'En attente de validation';
      case 'en_revision':
        return 'En révision';
      default:
        return raw.isNotEmpty ? raw : 'En révision';
    }
  }

  static Color _statusColor(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'valide':
        return AppColors.success;
      case 'corrige':
        return const Color(0xFF2563EB);
      case 'en_attente_validation':
        return const Color(0xFFD97706);
      default:
        return const Color(0xFF7C3AED);
    }
  }

  static String _formatDate(dynamic raw) {
    final dt = raw != null ? DateTime.tryParse(raw.toString()) : null;
    if (dt == null) return 'Date inconnue';
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.day)}/${two(local.month)}/${local.year} à ${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredReports;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rapports de Supervision Pédagogique (Aleckse)',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Historique structuré des interventions et diagnostics des IP, DPF principaux et DPFA sur les cours.',
                    style: TextStyle(fontSize: 13.5, color: AppColors.textMuted),
                  ),
                ],
              ),
              FilledButton.icon(
                onPressed: _isLoading ? null : _fetchReports,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Actualiser'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_errorMessage != null)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.error),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline_rounded, color: AppColors.error),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _fetchReports,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
          _buildFiltersBar(),
          const SizedBox(height: 16),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? Center(
                        child: Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.fact_check_outlined,
                                size: 48,
                                color: AppColors.textMuted,
                              ),
                              SizedBox(height: 12),
                              Text(
                                'Aucun rapport de supervision enregistré pour ces critères.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) =>
                            _buildReportCard(filtered[index]),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersBar() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 280,
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                isDense: true,
                prefixIcon: Icon(Icons.search_rounded, size: 19),
                hintText: 'Matière, chapitre, intervenant...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          DropdownButton<String>(
            value: _roleFilter,
            onChanged: (v) => setState(() => _roleFilter = v ?? 'all'),
            items: const [
              DropdownMenuItem(value: 'all', child: Text('Tous les rôles')),
              DropdownMenuItem(value: 'ip', child: Text('IP')),
              DropdownMenuItem(
                value: 'dpf_principal',
                child: Text('DPF principal'),
              ),
              DropdownMenuItem(value: 'dpfa', child: Text('DPFA')),
              DropdownMenuItem(value: 'admin', child: Text('Admin')),
            ],
          ),
          DropdownButton<String>(
            value: _statusFilter,
            onChanged: (v) => setState(() => _statusFilter = v ?? 'all'),
            items: const [
              DropdownMenuItem(value: 'all', child: Text('Tous les statuts')),
              DropdownMenuItem(value: 'valide', child: Text('Validé')),
              DropdownMenuItem(value: 'corrige', child: Text('Corrigé')),
              DropdownMenuItem(
                value: 'en_attente_validation',
                child: Text('En attente de validation'),
              ),
              DropdownMenuItem(value: 'en_revision', child: Text('En révision')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(Map<String, dynamic> r) {
    final discipline = (r['discipline'] ?? '').toString().trim();
    final niveau = (r['niveau'] ?? '').toString().trim();
    final chapitre = (r['chapitre'] ?? '').toString().trim();
    final courseKey = (r['course_key'] ?? '').toString().trim();
    final authorName = (r['author_name'] ?? '').toString().trim();
    final authorRole = (r['author_role'] ?? '').toString().trim();
    final courseState = (r['course_state'] ?? '').toString().trim();
    final rawStatus = (r['course_status'] ?? '').toString().trim();
    final version = r['version'];
    final rawMods = r['modifications'];
    final mods = rawMods is List
        ? rawMods
            .map((e) => e.toString().trim())
            .where((s) => s.isNotEmpty)
            .toList()
        : const <String>[];

    final statusColor = _statusColor(rawStatus);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${discipline.isNotEmpty ? discipline.toUpperCase() : 'COURS'}${niveau.isNotEmpty ? ' · $niveau' : ''} — ${chapitre.isNotEmpty ? chapitre : courseKey}${version != null ? ' (v$version)' : ''}',
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: statusColor),
                ),
                child: Text(
                  _statusLabel(rawStatus),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Intervenant : ${authorName.isNotEmpty ? authorName : 'Superviseur'} (${_roleLabel(authorRole)}) · ${_formatDate(r['created_at'])}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
            ),
          ),
          if (courseState.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'État rapide du cours : $courseState',
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: AppColors.textDark,
              ),
            ),
          ],
          if (mods.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Text(
              'Modifications / Observations :',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            for (final m in mods)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  '• $m',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textDark,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
