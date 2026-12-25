import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/external_link.dart';

const String _kPrivateTestFormUrl = 'https://forms.gle/GBAQdEcK4UjLGizX8';
const String _kPrivateTestResponsesSheetUrl =
    'https://docs.google.com/spreadsheets/d/1cM4rD18h1VN13r-U70amP7rLa4Kvcsef1SsJ_FY0gCs/edit?usp=sharing';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  int _totalUsers = 0;
  int _pendingPayments = 0;
  int _pendingTeachers = 0;
  int _pendingApplications = 0;
  int _activeSubs = 0;
  String? _loadWarning;
  List<Map<String, dynamic>> _recentPayments = [];

  @override
  void initState() {
    super.initState();
    _loadMetrics();
  }

  Future<void> _loadMetrics() async {
    setState(() => _isLoading = true);

    var usersCount = 0;
    var pendingPayCount = 0;
    var pendingTeachCount = 0;
    var pendingAppsCount = 0;
    var activeSubsCount = 0;
    var recentPay = <Map<String, dynamic>>[];
    final warnings = <String>[];

    try {
      final users = await _client.from('utilisateurs').select('id');
      usersCount = (users as List).length;
    } catch (e) {
      warnings.add('utilisateurs ($e)');
    }

    try {
      final pays = await _client
          .from('paiements_mobile_money')
          .select('id, reference_transaction, operateur, montant, palier_key, statut, cree_le')
          .order('cree_le', ascending: false)
          .limit(50);
      final list = List<Map<String, dynamic>>.from(pays as List);
      pendingPayCount =
          list.where((p) => p['statut']?.toString() == 'en_attente').length;
      recentPay = list.take(6).toList();
    } catch (e) {
      warnings.add('paiements ($e)');
    }

    try {
      final contrib = await _client
          .from('contrib_members')
          .select('id')
          .eq('status', 'ACTIVE');
      pendingTeachCount = (contrib as List).length;
    } catch (e) {
      warnings.add('contributeurs ($e)');
    }

    try {
      final apps = await _client
          .from('role_applications')
          .select('id')
          .eq('status', 'PENDING');
      pendingAppsCount = (apps as List).length;
    } catch (e) {
      warnings.add('demandes ($e)');
    }

    try {
      final subs = await _client
          .from('abonnements')
          .select('id')
          .eq('statut', 'actif');
      activeSubsCount = (subs as List).length;
    } catch (e) {
      warnings.add('abonnements ($e)');
    }

    if (!mounted) return;
    setState(() {
      _totalUsers = usersCount;
      _pendingPayments = pendingPayCount;
      _pendingTeachers = pendingTeachCount;
      _pendingApplications = pendingAppsCount;
      _activeSubs = activeSubsCount;
      _recentPayments = recentPay;
      _loadWarning = warnings.isEmpty
          ? null
          : 'Certains indicateurs n’ont pas pu être chargés : ${warnings.join(' · ')}';
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24.0),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vue Générale',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Données en direct depuis Supabase (EduPocket / PhiloPocket).',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 15),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: _isLoading ? null : _loadMetrics,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Actualiser'),
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (_isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else ...[
          if (_loadWarning != null)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.shade400),
              ),
              child: Text(
                _loadWarning!,
                style: TextStyle(color: Colors.orange.shade900, fontSize: 12.5),
              ),
            ),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _buildKpiCard(
                'Demandes d’habilitation',
                '$_pendingApplications',
                'En attente',
                Icons.assignment_ind_rounded,
                Colors.deepOrange.shade700,
                onTap: () => context.go('/applications'),
              ),
              _buildKpiCard(
                'Paiements en attente',
                '$_pendingPayments',
                'À valider',
                Icons.payments_rounded,
                Colors.orange.shade800,
                onTap: () => context.go('/payments'),
              ),
              _buildKpiCard(
                'Contributeurs actifs',
                '$_pendingTeachers',
                'Sous quotas DPF',
                Icons.groups_rounded,
                Colors.blue.shade700,
                onTap: () => context.go('/contributors'),
              ),
              _buildKpiCard(
                'Utilisateurs inscrits',
                '$_totalUsers',
                'Total base',
                Icons.people_alt_rounded,
                AppColors.primary,
                onTap: () => context.go('/users'),
              ),
              _buildKpiCard(
                'Abonnements actifs',
                '$_activeSubs',
                'Platon & Aristote',
                Icons.workspace_premium_rounded,
                Colors.purple.shade600,
                onTap: () => context.go('/users'),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Actions Rapides',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildActionButton(
                      'Valider les paiements',
                      Icons.payments_rounded,
                      Colors.orange.shade800,
                      () => context.go('/payments'),
                    ),
                    _buildActionButton(
                      'Demandes d’habilitation',
                      Icons.assignment_ind_rounded,
                      Colors.blue.shade700,
                      () => context.go('/applications'),
                    ),
                    _buildActionButton(
                      'Modérer les cours',
                      Icons.menu_book_rounded,
                      AppColors.primary,
                      () => context.go('/cours'),
                    ),
                    _buildActionButton(
                      'Documents IPN',
                      Icons.folder_copy_rounded,
                      Colors.teal.shade700,
                      () => context.go('/documents'),
                    ),
                    _buildActionButton(
                      'Tarifs & Numéros',
                      Icons.tune_rounded,
                      Colors.purple.shade700,
                      () => context.go('/settings'),
                    ),
                    _buildActionButton(
                      'Retours Test Privé (Form)',
                      Icons.assignment_turned_in_rounded,
                      Colors.indigo.shade700,
                      () => context.go('/feedback'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildPrivateTestFeedbackCard(context),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Derniers paiements Mobile Money',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/payments'),
                      child: const Text('Voir tout'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (_recentPayments.isEmpty)
                  const Text(
                    'Aucun paiement enregistré pour le moment.',
                    style: TextStyle(color: AppColors.textMuted),
                  )
                else
                  ..._recentPayments.map((p) {
                    final statut = p['statut']?.toString() ?? 'en_attente';
                    final isPending = statut == 'en_attente';
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: (isPending ? Colors.orange : AppColors.success)
                            .withValues(alpha: 0.12),
                        child: Icon(
                          isPending ? Icons.hourglass_top_rounded : Icons.check_rounded,
                          color: isPending ? Colors.orange.shade800 : AppColors.success,
                          size: 18,
                        ),
                      ),
                      title: Text(
                        '${(p['operateur'] ?? '').toString().toUpperCase()} · ${p['montant'] ?? 0} FCFA · ${p['palier_key'] ?? '-'}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('Réf. ${p['reference_transaction'] ?? '-'}'),
                      trailing: Text(
                        statut,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isPending ? Colors.orange.shade800 : AppColors.success,
                        ),
                      ),
                      onTap: () => context.go('/payments'),
                    );
                  }),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildKpiCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivateTestFeedbackCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.assignment_turned_in_rounded,
                  color: Colors.indigo.shade700,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Test Privé — Questionnaire Google Forms',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Accès direct au formulaire partagé aux testeurs et à tes réponses Google Forms.',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: () => context.go('/feedback'),
                icon: const Icon(Icons.bar_chart_rounded, size: 18),
                label: const Text('Lire les réponses ici'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.indigo.shade700,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => openExternalUrl(_kPrivateTestResponsesSheetUrl),
                icon: const Icon(Icons.table_chart_rounded, size: 18),
                label: const Text('Ouvrir Google Sheets'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.green.shade800,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => openExternalUrl(_kPrivateTestFormUrl),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: const Text('Ouvrir le lien élèves'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.indigo.shade700,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  await Clipboard.setData(
                    const ClipboardData(text: _kPrivateTestFormUrl),
                  );
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Lien du questionnaire copié : $_kPrivateTestFormUrl',
                      ),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.copy_rounded, size: 18),
                label: const Text('Copier le lien'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textDark,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withValues(alpha: 0.1),
        foregroundColor: color,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
