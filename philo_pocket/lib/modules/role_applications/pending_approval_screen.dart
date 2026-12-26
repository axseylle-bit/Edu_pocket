import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'role_application_service.dart';

/// Écran unique et apaisant affiché aux candidats en attente (ou refusés)
/// afin qu'ils ne tombent jamais sur un tableau de bord élève ni une erreur.
class PendingApprovalScreen extends ConsumerStatefulWidget {
  const PendingApprovalScreen({super.key});

  @override
  ConsumerState<PendingApprovalScreen> createState() =>
      _PendingApprovalScreenState();
}

class _PendingApprovalScreenState extends ConsumerState<PendingApprovalScreen> {
  final _service = RoleApplicationService();
  bool _isLoading = true;
  String? _error;
  RoleApplicationItem? _app;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      await ref.read(studentProvider.notifier).loadStudentData();
      final role =
          (await SupabaseService().getCurrentUserRole())?.trim().toLowerCase() ??
              '';
      if (!mounted) return;
      if (role == 'contributor' ||
          role == 'dpf_director' ||
          role == 'dpf_deputy') {
        context.go('/contributeurs');
        return;
      }
      if (role == 'ip_inspector') {
        context.go('/formation-ip');
        return;
      }
      final app = await _service.fetchMyLatestApplication();
      if (!mounted) return;
      setState(() {
        _app = app;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible d’actualiser le statut : $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = _app;
    final isRejected = app?.status == 'REJECTED';

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Suivi de ma demande'),
        centerTitle: true,
        backgroundColor: const Color(0xFF001B2A),
        foregroundColor: Colors.white,
        fallbackRoute: '/equipe-pedagogique',
        breadcrumbs: const [
          EduBreadcrumbItem(
            'Espace DPF & Contributeurs',
            route: '/equipe-pedagogique',
          ),
          EduBreadcrumbItem('Suivi de ma demande'),
        ],
        actions: [
          IconButton(
            tooltip: 'Actualiser',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refresh,
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(22),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: isRejected
                              ? Colors.red.shade300
                              : const Color(0xFFD4AF37),
                          width: 1.4,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isRejected
                                ? Icons.error_outline_rounded
                                : Icons.hourglass_top_rounded,
                            size: 54,
                            color: isRejected
                                ? Colors.red.shade700
                                : const Color(0xFFD97706),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            app == null
                                ? 'Aucune demande en cours'
                                : (isRejected
                                    ? 'Demande refusée'
                                    : 'En attente de validation'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (_error != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                _error!,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          if (app != null) ...[
                            Text(
                              'Rôle demandé : ${app.roleLabel}\nPôle / Discipline : ${app.poleOrDiscipline}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isRejected
                                  ? 'Motif : ${app.rejectionReason?.isNotEmpty == true ? app.rejectionReason : 'Non précisé.'}'
                                  : 'Votre demande est en cours d’examen par ${app.validatorLabel}. Dès validation, votre espace dédié s’ouvrira automatiquement à la connexion.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textMuted,
                                height: 1.45,
                              ),
                            ),
                          ] else
                            const Text(
                              'Vous n’avez pas encore déposé de demande d’habilitation.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.textMuted),
                            ),
                          const SizedBox(height: 22),
                          if (app == null || isRejected)
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: () => context.push(
                                  '/demande-habilitation?role=${app?.requestedRole ?? 'contributor'}',
                                ),
                                icon: const Icon(Icons.edit_document),
                                label: Text(
                                  isRejected
                                      ? 'Corriger et renvoyer ma demande'
                                      : 'Déposer une demande',
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F3D2E),
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: _refresh,
                                icon: const Icon(Icons.refresh_rounded),
                                label: const Text('Vérifier si ma demande est validée'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F3D2E),
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () => context.go('/hub?view=disciplines'),
                              icon: const Icon(Icons.explore_rounded),
                              label: const Text('Explorer EduPocket en attendant'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () => context.go('/equipe-pedagogique'),
                              icon: const Icon(Icons.arrow_back_rounded),
                              label: const Text('Retour à l’espace DPF & Contributeurs'),
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextButton.icon(
                            onPressed: () async {
                              await SupabaseService().signOut();
                              if (context.mounted) context.go('/welcome');
                            },
                            icon: const Icon(Icons.logout_rounded, size: 18),
                            label: const Text('Se déconnecter'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
