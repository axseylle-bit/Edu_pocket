import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/responsive_markdown_body.dart';
import '../course_supervision_models.dart';

/// Carte d'aperçu visuel **Avant / Après** d'une proposition de modification
/// générée par Aleckse en Mode Supervision.
/// Aucune écriture en base n'a lieu tant que le superviseur n'a pas cliqué
/// sur « Valider et appliquer ».
class CourseSupervisionDiffCard extends StatefulWidget {
  final CourseEditProposal proposal;
  final SupervisionRole role;
  final bool isApplying;
  final ValueChanged<bool> onApply;
  final VoidCallback onCancel;

  const CourseSupervisionDiffCard({
    super.key,
    required this.proposal,
    required this.role,
    required this.isApplying,
    required this.onApply,
    required this.onCancel,
  });

  @override
  State<CourseSupervisionDiffCard> createState() =>
      _CourseSupervisionDiffCardState();
}

class _CourseSupervisionDiffCardState extends State<CourseSupervisionDiffCard> {
  bool _showRenderedMath = true;
  late bool _publishDirectly;

  @override
  void initState() {
    super.initState();
    _publishDirectly = widget.role.canValidateAndPublish;
  }

  @override
  Widget build(BuildContext context) {
    final proposal = widget.proposal;

    return Container(
      key: const Key('supervision_diff_card'),
      margin: const EdgeInsets.only(top: 10, bottom: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFD4AF37),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.compare_arrows_rounded,
                color: Color(0xFF001B2A),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Aperçu Avant / Après (${proposal.operations.length} modification${proposal.operations.length > 1 ? 's' : ''})',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF001B2A),
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showRenderedMath = !_showRenderedMath;
                  });
                },
                icon: Icon(
                  _showRenderedMath
                      ? Icons.code_rounded
                      : Icons.visibility_rounded,
                  size: 16,
                ),
                label: Text(
                  _showRenderedMath ? 'Voir code brut' : 'Aperçu rendu',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          if (proposal.changeSummary.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              proposal.changeSummary,
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.textDark.withValues(alpha: 0.78),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          const SizedBox(height: 10),
          for (int i = 0; i < proposal.operations.length; i++) ...[
            _buildOperationDiff(i + 1, proposal.operations[i]),
            const SizedBox(height: 10),
          ],
          if (proposal.unmatchedBlocks.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.shade400),
              ),
              child: Text(
                'Attention : ${proposal.unmatchedBlocks.length} extrait(s) cité(s) par Aleckse ne correspondent pas exactement au texte actuel du cours. Par sécurité, l\'enregistrement est bloqué : demandez à Aleckse de cibler le passage exact.',
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.4,
                  color: Colors.amber.shade900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (widget.role.canValidateAndPublish)
            CheckboxListTile(
              key: const Key('supervision_publish_checkbox'),
              dense: true,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _publishDirectly,
              onChanged: widget.isApplying
                  ? null
                  : (v) => setState(() => _publishDirectly = v ?? true),
              title: Text(
                _publishDirectly
                    ? 'Statut après application : Validé (publié directement)'
                    : 'Statut après application : Corrigé',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.hourglass_top_rounded,
                    size: 16,
                    color: Colors.orange.shade800,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Rôle DPFA : la modification enregistrera le cours en statut « En attente de validation ».',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange.shade900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                key: const Key('supervision_cancel_proposal_btn'),
                onPressed: widget.isApplying ? null : widget.onCancel,
                icon: const Icon(Icons.close_rounded, size: 17),
                label: const Text('Annuler'),
              ),
              const SizedBox(width: 10),
              FilledButton.icon(
                key: const Key('supervision_apply_proposal_btn'),
                onPressed: (!proposal.canApply || widget.isApplying)
                    ? null
                    : () => widget.onApply(
                          widget.role.canValidateAndPublish && _publishDirectly,
                        ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F3D2E),
                  foregroundColor: Colors.white,
                ),
                icon: widget.isApplying
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.check_circle_outline_rounded, size: 18),
                label: Text(
                  widget.isApplying ? 'Enregistrement...' : 'Valider et appliquer',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOperationDiff(int index, CourseEditOperation op) {
    final badgeText = op.replaceAllOccurrences
        ? 'Passage #$index · Remplacement global (${op.appliedCount} occurrence${op.appliedCount > 1 ? 's' : ''})'
        : 'Passage #$index';

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            badgeText,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF001B2A),
            ),
          ),
          const SizedBox(height: 8),
          _buildPane(
            label: 'AVANT',
            text: op.before,
            bgColor: const Color(0xFFFFF1F2),
            borderColor: const Color(0xFFFECDD3),
            labelColor: const Color(0xFFBE123C),
          ),
          const SizedBox(height: 8),
          _buildPane(
            label: 'APRÈS',
            text: op.after,
            bgColor: const Color(0xFFECFDF5),
            borderColor: const Color(0xFFA7F3D0),
            labelColor: const Color(0xFF047857),
          ),
        ],
      ),
    );
  }

  Widget _buildPane({
    required String label,
    required String text,
    required Color bgColor,
    required Color borderColor,
    required Color labelColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 6),
          if (_showRenderedMath)
            ResponsiveMarkdownBody(data: text)
          else
            SelectableText(
              text,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12.5,
                height: 1.4,
                color: AppColors.textDark,
              ),
            ),
        ],
      ),
    );
  }
}
