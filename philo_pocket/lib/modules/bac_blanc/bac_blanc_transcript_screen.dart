import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'bac_blanc_models.dart';

class BacBlancTranscriptScreen extends StatelessWidget {
  final MockExamSession session;
  final MockExamSerie serie;
  final MockExamRegistration registration;
  final List<MockExamSubject> subjects;
  final List<MockExamSubmission> submissions;
  final String studentName;

  const BacBlancTranscriptScreen({
    super.key,
    required this.session,
    required this.serie,
    required this.registration,
    required this.subjects,
    required this.submissions,
    required this.studentName,
  });

  @override
  Widget build(BuildContext context) {
    final delib = computeBacBlancDeliberation(
      subjects: subjects,
      submissions: submissions,
      selectedOptionalSubjectIds: registration.matieresFacultativesIds,
    );
    final subBySubject = {for (final s in submissions) s.subjectId: s};
    final decisionColor = delib.decision == MockResultDecision.admis
        ? Colors.green
        : delib.decision == MockResultDecision.admissible2eTour
            ? Colors.orange
            : Colors.red;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Relevé de notes & PV'),
        fallbackRoute: '/bac-blanc',
        actions: [
          IconButton(
            tooltip: 'Copier le relevé',
            icon: const Icon(Icons.copy_rounded),
            onPressed: () {
              final text = _buildPlainTranscript(delib, subBySubject);
              Clipboard.setData(ClipboardData(text: text));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Relevé copié dans le presse-papiers.')),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.titre,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Candidat : $studentName · ${serie.code}',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Text(
                  'N° Table : ${registration.numeroTableVirtuel} · Anonymat : ${registration.codeAnonymat}',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'MOYENNE GÉNÉRALE',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                        Text(
                          '${delib.moyenneGenerale.toStringAsFixed(2)} / 20',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: decisionColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        delib.decision.label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...subjects.map((subj) {
            final copy = subBySubject[subj.id];
            final note = copy?.effectiveGrade;
            final isSelectedFac = !subj.estFacultative ||
                registration.matieresFacultativesIds.contains(subj.id);
            if (!isSelectedFac) return const SizedBox.shrink();

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            subj.estFacultative
                                ? '${subj.nomMatiere} (Facultative · pts > 10)'
                                : '${subj.nomMatiere} (Coef ${subj.coefficient})',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                        Text(
                          note != null ? '${note.toStringAsFixed(1)}/20' : 'Non notée',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    if (copy?.appreciation != null &&
                        copy!.appreciation!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        copy.appreciation!,
                        style: const TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  String _buildPlainTranscript(
    DeliberationResult delib,
    Map<String, MockExamSubmission> subBySubject,
  ) {
    final buf = StringBuffer()
      ..writeln(session.titre)
      ..writeln('Candidat : $studentName | Série : ${serie.code}')
      ..writeln('Table : ${registration.numeroTableVirtuel}')
      ..writeln(
          'Moyenne : ${delib.moyenneGenerale.toStringAsFixed(2)}/20 — ${delib.decision.label}')
      ..writeln('---');
    for (final s in subjects) {
      if (s.estFacultative &&
          !registration.matieresFacultativesIds.contains(s.id)) {
        continue;
      }
      final note = subBySubject[s.id]?.effectiveGrade;
      buf.writeln(
          '${s.nomMatiere} (Coef ${s.coefficient}) : ${note?.toStringAsFixed(1) ?? '-'}/20');
    }
    return buf.toString();
  }
}
