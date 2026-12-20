import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/tts_service.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';
import '../chat/widgets/aleckse_voice_button.dart';

class AleckseScreen extends StatelessWidget {
  static const String presentationText =
      'Bonjour ! Je suis Aleckse, votre professeure virtuelle sur PhiloPocket. '
      'J’explique clairement et simplement, je réponds à vos questions de cours, '
      'je guide votre progression, je motive en toute bienveillance et j’inspire '
      'votre réflexion. Ensemble, cultivons la pensée !';

  const AleckseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header fidèle à la bannière officielle Aleckse
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Aleckse',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      color: AppColors.primary,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 90,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFC89B3C),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Votre Professeure Virtuelle',
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF8EC),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFC89B3C),
                        width: 1.2,
                      ),
                    ),
                    child: const Text(
                      'Assistante IA · PhiloPocket',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Contenu principal (Image + Liste)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Portrait interactif Aleckse
                    Expanded(
                      flex: 4,
                      child: Center(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final avatarSize = constraints.maxWidth
                                .clamp(110.0, 260.0)
                                .toDouble();
                            return ValueListenableBuilder<TtsState>(
                              valueListenable: TtsService.shared.state,
                              builder: (context, ttsState, _) {
                                return AleckseAvatarWidget(
                                  size: avatarSize,
                                  isSpeaking: ttsState.isPlayingForText(
                                    AleckseScreen.presentationText,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Liste des caractéristiques
                    Expanded(
                      flex: 5,
                      child: ListView(
                        children: [
                          _buildFeatureItem(
                            icon: Icons.menu_book_outlined,
                            title: 'Explique',
                            subtitle: 'Clairement et simplement',
                          ),
                          _buildFeatureItem(
                            icon: Icons.chat_bubble_outline,
                            title: 'Répond',
                            subtitle: 'À vos questions de cours',
                          ),
                          _buildFeatureItem(
                            icon: Icons.trending_up,
                            title: 'Guide',
                            subtitle: 'Votre progression',
                          ),
                          _buildFeatureItem(
                            icon: Icons.handshake_outlined,
                            title: 'Motive',
                            subtitle: 'En toute bienveillance',
                          ),
                          _buildFeatureItem(
                            icon: Icons.local_fire_department_outlined,
                            title: 'Inspire',
                            subtitle: 'Votre réflexion',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Ensemble, cultivons la pensée !',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 8),

              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDF8EC),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFC89B3C).withValues(alpha: 0.7),
                    ),
                  ),
                  child: const AleckseVoiceButton(
                    text: AleckseScreen.presentationText,
                    idleLabel: 'Écouter la présentation d’Aleckse',
                    playingLabel: 'Arrêter la voix',
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Bouton Continuer
              ElevatedButton(
                onPressed: () {
                  TtsService.shared.stop();
                  context.go('/auth');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Continuer',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(
      {required IconData icon,
      required String title,
      required String subtitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFDF8EC),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFC89B3C),
                width: 1.5,
              ),
            ),
            child: Icon(icon, color: const Color(0xFFB58623), size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15.5,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textDark.withValues(alpha: 0.72),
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
