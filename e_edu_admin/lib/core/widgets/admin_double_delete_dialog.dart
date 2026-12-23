import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Élément résumé affiché dans les fenêtres de double confirmation de suppression.
class AdminDeletePreviewItem {
  final String title;
  final String? subtitle;
  final String? warning;

  const AdminDeletePreviewItem({
    required this.title,
    this.subtitle,
    this.warning,
  });
}

/// Nombre maximal d'éléments pouvant être sélectionnés et supprimés en un seul lot.
const int kMaxAdminBulkDelete = 5;

/// Affiche un avertissement clair lorsque l'administrateur tente de dépasser la limite de 5 éléments.
void showAdminSelectionLimitSnackBar(BuildContext context) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      const SnackBar(
        content: Text(
          'Limite atteinte : vous pouvez supprimer au maximum $kMaxAdminBulkDelete éléments à la fois.',
        ),
        backgroundColor: Color(0xFFB45309),
        behavior: SnackBarBehavior.floating,
      ),
    );
}

/// Résultat d'exécution retourné par le rappel de suppression côté serveur.
class AdminDeleteResult {
  final bool success;
  final String? errorMessage;

  const AdminDeleteResult.ok()
      : success = true,
        errorMessage = null;

  const AdminDeleteResult.error(this.errorMessage) : success = false;
}

/// Enchaîne une double confirmation sécurisée (Étape 1/2 : récapitulatif des
/// éléments cochés ; Étape 2/2 : case à cocher + saisie exacte de `SUPPRIMER`)
/// avant d'exécuter [onConfirmDelete].
///
/// Retourne `true` si la suppression a réussi, `false` si annulée ou échouée.
Future<bool> showAdminDoubleDeleteDialog({
  required BuildContext context,
  required String singularLabel,
  required String pluralLabel,
  required String warningNote,
  required String checkboxLabel,
  required List<AdminDeletePreviewItem> items,
  required Future<AdminDeleteResult> Function() onConfirmDelete,
}) async {
  if (items.isEmpty) return false;
  if (items.length > kMaxAdminBulkDelete) {
    showAdminSelectionLimitSnackBar(context);
    return false;
  }
  final isSingle = items.length == 1;
  final targetLabel = isSingle ? singularLabel : '${items.length} $pluralLabel';

  final step1Ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: AppColors.error),
          const SizedBox(width: 8),
          Expanded(child: Text('Étape 1/2 · Supprimer $targetLabel ?')),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460, maxHeight: 380),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                warningNote,
                style: const TextStyle(fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) const Divider(height: 14),
                      Text(
                        items[i].title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      if (items[i].subtitle != null &&
                          items[i].subtitle!.trim().isNotEmpty)
                        Text(
                          items[i].subtitle!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      if (items[i].warning != null &&
                          items[i].warning!.trim().isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            items[i].warning!,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF7A5600),
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          child: const Text('Continuer (Étape 2/2)'),
        ),
      ],
    ),
  );

  if (step1Ok != true || !context.mounted) return false;

  final deleted = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _Step2ConfirmDialog(
      isSingle: isSingle,
      pluralLabel: pluralLabel,
      firstTitle: items.first.title,
      itemCount: items.length,
      checkboxLabel: checkboxLabel,
      onConfirmDelete: onConfirmDelete,
    ),
  );
  return deleted == true;
}

class _Step2ConfirmDialog extends StatefulWidget {
  final bool isSingle;
  final String pluralLabel;
  final String firstTitle;
  final int itemCount;
  final String checkboxLabel;
  final Future<AdminDeleteResult> Function() onConfirmDelete;

  const _Step2ConfirmDialog({
    required this.isSingle,
    required this.pluralLabel,
    required this.firstTitle,
    required this.itemCount,
    required this.checkboxLabel,
    required this.onConfirmDelete,
  });

  @override
  State<_Step2ConfirmDialog> createState() => _Step2ConfirmDialogState();
}

class _Step2ConfirmDialogState extends State<_Step2ConfirmDialog> {
  final _confirmCtrl = TextEditingController();
  bool _checked = false;
  bool _deleting = false;
  String? _dialogError;

  @override
  void dispose() {
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phraseOk = _confirmCtrl.text.trim().toUpperCase() == 'SUPPRIMER';
    final canSubmit = _checked && phraseOk && !_deleting;
    return AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.shield_outlined, color: AppColors.error),
          SizedBox(width: 8),
          Expanded(child: Text('Étape 2/2 · Double confirmation')),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.isSingle
                  ? 'Vous allez supprimer définitivement : ${widget.firstTitle}.'
                  : 'Vous allez supprimer définitivement ${widget.itemCount} ${widget.pluralLabel}.',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _checked,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                widget.checkboxLabel,
                style: const TextStyle(fontSize: 12.5),
              ),
              onChanged: _deleting
                  ? null
                  : (v) => setState(() => _checked = v == true),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _confirmCtrl,
              enabled: !_deleting,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Tapez exactement SUPPRIMER',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (_) => setState(() => _dialogError = null),
            ),
            if (_dialogError != null) ...[
              const SizedBox(height: 10),
              Text(
                _dialogError!,
                style: const TextStyle(
                  color: AppColors.error,
                  fontSize: 12.5,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _deleting ? null : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton.icon(
          onPressed: canSubmit
              ? () async {
                  setState(() {
                    _deleting = true;
                    _dialogError = null;
                  });
                  final result = await widget.onConfirmDelete();
                  if (!mounted) return;
                  if (result.success) {
                    Navigator.of(this.context).pop(true);
                  } else {
                    setState(() {
                      _deleting = false;
                      _dialogError = result.errorMessage ??
                          'La suppression a été refusée par le serveur.';
                    });
                  }
                }
              : null,
          icon: _deleting
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.delete_forever_rounded),
          label: Text(
            _deleting
                ? 'Suppression…'
                : (widget.isSingle
                    ? 'Supprimer définitivement'
                    : 'Supprimer (${widget.itemCount})'),
          ),
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
        ),
      ],
    );
  }
}
