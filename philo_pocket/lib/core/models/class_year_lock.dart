import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Exception levée lorsqu'un élève tente de changer de classe hors de la
/// période de fin d'année académique (réouverture le 1er juillet).
class ClassYearLockedException implements Exception {
  final String message;
  const ClassYearLockedException(this.message);

  @override
  String toString() => message;
}

/// Politique de verrouillage annuel de la classe d'un élève (calendrier Gabon).
///
/// - À la première inscription (`!hasSavedClass`), l'élève choisit sa classe librement.
/// - Une fois la classe choisie, elle est verrouillée pour toute l'année académique.
/// - Le changement de classe se rouvre chaque **1er juillet** afin de permettre
///   à l'élève d'anticiper les cours de la classe supérieure pour la rentrée suivante.
/// - Dès que l'élève choisit sa nouvelle classe à partir du 1er juillet, elle est
///   de nouveau verrouillée jusqu'au 1er juillet de l'année suivante.
/// - Les comptes Super Admin peuvent toujours tester n'importe quelle classe.
class ClassYearLock {
  ClassYearLock._();

  /// Mois de bascule vers la nouvelle année académique (1er juillet).
  static const int unlockMonth = DateTime.july;

  /// Retourne l'année académique de référence pour le choix de classe à la date [now].
  /// Exemples :
  /// - 23 décembre 2026 → `'2026-2027'`
  /// - 15 mars 2027 → `'2026-2027'`
  /// - 1er juillet 2027 → `'2027-2028'`
  static String academicYearForClassSelection([DateTime? now]) {
    final d = (now ?? DateTime.now()).toLocal();
    if (d.month >= unlockMonth) {
      return '${d.year}-${d.year + 1}';
    }
    return '${d.year - 1}-${d.year}';
  }

  /// Prochaine date d'ouverture du changement de classe (toujours un 1er juillet).
  static DateTime nextUnlockDate([DateTime? now]) {
    final d = (now ?? DateTime.now()).toLocal();
    final year = d.month >= unlockMonth ? d.year + 1 : d.year;
    return DateTime(year, unlockMonth, 1);
  }

  /// Libellé court en français de la prochaine date de réouverture.
  static String nextUnlockLabel({bool short = false, DateTime? now}) {
    final next = nextUnlockDate(now);
    return short ? '1er juil. ${next.year}' : '1er juillet ${next.year}';
  }

  /// Indique si la classe de l'élève est actuellement verrouillée.
  static bool isLocked({
    required bool hasSavedClass,
    required String lockedYear,
    required bool isAdmin,
    DateTime? now,
  }) {
    if (isAdmin) return false;
    if (!hasSavedClass) return false;
    final trimmed = lockedYear.trim();
    // Sécurité rétroactive : un élève déjà inscrit avant la mise en place de
    // cette règle (champ vide) reste verrouillé sur l'année académique en cours.
    if (trimmed.isEmpty) return true;
    return trimmed == academicYearForClassSelection(now);
  }

  /// Message clair et bienveillant affiché lorsque la classe est verrouillée.
  static String lockedExplanation({
    required String currentClassLabel,
    DateTime? now,
  }) {
    final year = academicYearForClassSelection(now);
    final unlock = nextUnlockLabel(now: now);
    final cls = currentClassLabel.trim().isEmpty
        ? 'ta classe actuelle'
        : 'la classe $currentClassLabel';
    return 'Tu es inscrit en $cls pour l’année académique $year.\n\n'
        'Une seule classe est autorisée pendant toute l’année afin de garder un suivi cohérent. '
        'Le changement de classe se rouvrira le $unlock pour te permettre d’anticiper les cours de l’année suivante.\n\n'
        'En cas d’erreur lors de ton inscription, contacte l’équipe EduPocket pour une correction exceptionnelle.';
  }

  /// Affiche une fenêtre d'information propre lorsque l'élève clique sur sa
  /// classe verrouillée.
  static Future<void> showLockedDialog(
    BuildContext context, {
    required String currentClassLabel,
    DateTime? now,
  }) {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.lock_outline_rounded, color: AppColors.primary),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Classe verrouillée pour l’année',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Text(
          lockedExplanation(
            currentClassLabel: currentClassLabel,
            now: now,
          ),
          style: const TextStyle(fontSize: 13.5, height: 1.45),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Compris'),
          ),
        ],
      ),
    );
  }
}
