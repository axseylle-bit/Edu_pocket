import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/services/aleckse_audio_service.dart';

/// Bouton discret d'écoute pour un extrait vocal pré-enregistré d'Aleckse
/// stocké dans le bucket Supabase Storage `aleckse-voices`.
///
/// Affiche automatiquement :
/// - `Icons.volume_up_rounded` à l'état `idle`
/// - un `CircularProgressIndicator` compact à l'état `loading`
/// - `Icons.stop_circle_rounded` à l'état `playing`
///
/// En cas d'erreur réseau ou de fichier manquant, affiche un retour discret
/// en français via `SnackBar` sans jamais faire planter l'application.
class AleckseVoiceButton extends StatelessWidget {
  final String audioFileName;
  final AleckseAudioService? audioService;
  final String? idleLabel;
  final String? playingLabel;
  final String? loadingLabel;
  final bool compact;
  final Color? color;
  final VoidCallback? onBeforePlay;

  const AleckseVoiceButton({
    super.key,
    required this.audioFileName,
    this.audioService,
    this.idleLabel = 'Écouter',
    this.playingLabel = 'Arrêter',
    this.loadingLabel = 'Chargement…',
    this.compact = false,
    this.color,
    this.onBeforePlay,
  });

  /// Helper réutilisable pour attacher un [audioFileName] optionnel à n'importe
  /// quel message fixe, carte ou introduction de leçon.
  ///
  /// Retourne [fallback] (ou `SizedBox.shrink()`) si [audioFileName] est vide
  /// ou `null`.
  static Widget optional({
    Key? key,
    required String? audioFileName,
    AleckseAudioService? audioService,
    String? idleLabel = 'Écouter',
    String? playingLabel = 'Arrêter',
    String? loadingLabel = 'Chargement…',
    bool compact = false,
    Color? color,
    VoidCallback? onBeforePlay,
    Widget fallback = const SizedBox.shrink(),
  }) {
    final cleaned = audioFileName?.trim() ?? '';
    if (cleaned.isEmpty) {
      return fallback;
    }
    return AleckseVoiceButton(
      key: key,
      audioFileName: cleaned,
      audioService: audioService,
      idleLabel: idleLabel,
      playingLabel: playingLabel,
      loadingLabel: loadingLabel,
      compact: compact,
      color: color,
      onBeforePlay: onBeforePlay,
    );
  }

  /// Helper réutilisable pour enrichir un widget existant (ex. introduction de
  /// cours, encadré pédagogique ou message fixe) avec un bouton d'écoute
  /// optionnel aligné à droite.
  static Widget wrapWithOptionalAudio({
    required Widget child,
    required String? audioFileName,
    AleckseAudioService? audioService,
    String? idleLabel = 'Écouter Aleckse',
    bool compact = false,
    VoidCallback? onBeforePlay,
  }) {
    final cleaned = audioFileName?.trim() ?? '';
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
            audioFileName: cleaned,
            audioService: audioService,
            idleLabel: idleLabel,
            compact: compact,
            onBeforePlay: onBeforePlay,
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
    final service = audioService ?? AleckseAudioService.shared;
    final baseColor = color ?? AppColors.primary;

    return ValueListenableBuilder<AleckseAudioState>(
      valueListenable: service.state,
      builder: (context, audioState, _) {
        final isLoading = audioState.isLoadingFor(audioFileName);
        final isPlaying = audioState.isPlayingFor(audioFileName);

        final activeColor = isPlaying ? Colors.redAccent : baseColor;
        final tooltip = isPlaying
            ? 'Arrêter la voix d’Aleckse'
            : (isLoading
                ? 'Chargement de la voix d’Aleckse…'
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
              service.togglePlay(
                audioFileName,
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
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: activeColor,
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
