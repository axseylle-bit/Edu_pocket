import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/services/tts_service.dart';

/// Bouton discret d'écoute dynamique pour la voix clonée d'Aleckse.
///
/// Récupère obligatoirement le [text] réellement affiché à l'écran et le transmet
/// à [TtsService] (Edge Function `tts-aleckse` + ElevenLabs + cache par hash).
/// Ne lit jamais aucun échantillon statique de référence.
class AleckseVoiceButton extends StatelessWidget {
  final String text;
  final TtsService? ttsService;
  final String? idleLabel;
  final String? playingLabel;
  final String? loadingLabel;
  final bool compact;
  final Color? color;
  final VoidCallback? onBeforePlay;
  final Future<void> Function(String normalizedText)? onFallbackToDeviceTts;

  const AleckseVoiceButton({
    super.key,
    required this.text,
    this.ttsService,
    this.idleLabel = 'Écouter',
    this.playingLabel = 'Arrêter',
    this.loadingLabel = 'Chargement…',
    this.compact = false,
    this.color,
    this.onBeforePlay,
    this.onFallbackToDeviceTts,
  });

  /// Helper réutilisable pour attacher un bouton vocal dynamique à n'importe
  /// quel texte affiché. Retourne [fallback] si [text] est vide ou `null`.
  static Widget optional({
    Key? key,
    required String? text,
    TtsService? ttsService,
    String? idleLabel = 'Écouter',
    String? playingLabel = 'Arrêter',
    String? loadingLabel = 'Chargement…',
    bool compact = false,
    Color? color,
    VoidCallback? onBeforePlay,
    Future<void> Function(String normalizedText)? onFallbackToDeviceTts,
    Widget fallback = const SizedBox.shrink(),
  }) {
    final cleaned = text?.trim() ?? '';
    if (cleaned.isEmpty) {
      return fallback;
    }
    return AleckseVoiceButton(
      key: key,
      text: cleaned,
      ttsService: ttsService,
      idleLabel: idleLabel,
      playingLabel: playingLabel,
      loadingLabel: loadingLabel,
      compact: compact,
      color: color,
      onBeforePlay: onBeforePlay,
      onFallbackToDeviceTts: onFallbackToDeviceTts,
    );
  }

  /// Enrichit un widget existant avec un bouton d'écoute dynamique pour [text].
  static Widget wrapWithOptionalAudio({
    required Widget child,
    required String? text,
    TtsService? ttsService,
    String? idleLabel = 'Écouter Aleckse',
    bool compact = false,
    VoidCallback? onBeforePlay,
    Future<void> Function(String normalizedText)? onFallbackToDeviceTts,
  }) {
    final cleaned = text?.trim() ?? '';
    if (cleaned.isEmpty) return child;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        child,
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: AleckseVoiceButton(
            text: cleaned,
            ttsService: ttsService,
            idleLabel: idleLabel,
            compact: compact,
            onBeforePlay: onBeforePlay,
            onFallbackToDeviceTts: onFallbackToDeviceTts,
          ),
        ),
      ],
    );
  }

  void _showDiscreteError(BuildContext context, String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontSize: 13),
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final service = ttsService ?? TtsService.shared;
    final baseColor = color ?? AppColors.primary;
    final textHash = TtsService.computeTextHash(text);

    return ValueListenableBuilder<TtsState>(
      valueListenable: service.state,
      builder: (context, ttsState, _) {
        final isLoading = ttsState.isLoadingForHash(textHash);
        final isPlaying = ttsState.isPlayingForHash(textHash);

        final activeColor = isPlaying ? Colors.redAccent : baseColor;
        final tooltip = isPlaying
            ? 'Arrêter la voix d’Aleckse'
            : (isLoading
                ? 'Génération de la voix d’Aleckse…'
                : 'Écouter la voix d’Aleckse');

        Widget leadingIcon;
        if (isLoading) {
          leadingIcon = SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(baseColor),
            ),
          );
        } else {
          leadingIcon = Icon(
            isPlaying ? Icons.stop_circle_rounded : Icons.volume_up_rounded,
            size: compact ? 16 : 15,
            color: activeColor,
          );
        }

        final label = isPlaying
            ? playingLabel
            : (isLoading ? loadingLabel : idleLabel);

        return Tooltip(
          message: tooltip,
          child: InkWell(
            onTap: () {
              if (!isPlaying && !isLoading) {
                onBeforePlay?.call();
              }
              service.toggleSpeak(
                text,
                onFallbackToDeviceTts: onFallbackToDeviceTts,
                onError: (msg) {
                  if (context.mounted) {
                    _showDiscreteError(context, msg);
                  }
                },
              );
            },
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 6 : 8,
                vertical: compact ? 4 : 3,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  leadingIcon,
                  if (!compact && label != null && label.isNotEmpty) ...[
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: activeColor,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
