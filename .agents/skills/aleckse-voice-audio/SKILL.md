---
name: aleckse-voice-audio
description: >-
  Use when adding, updating, or troubleshooting pre-recorded human voice clips
  for Aleckse in EduPocket / PhiloPocket (Supabase Storage bucket `aleckse-voices`,
  `AleckseAudioService`, `AleckseVoiceButton`, or TTS pronunciation of "Aleckse").
---

# Voix d’Aleckse — Supabase Storage (`aleckse-voices`) & TTS

## Architecture gratuite (zéro API payante)
- **Phrases clés fixes** : fichiers `.mp3` enregistrés avec la vraie voix de l’auteure, hébergés dans le bucket public Supabase Storage **`aleckse-voices`** (lecture publique `TO anon, authenticated`, écriture réservée au dashboard Supabase / `service_role`, limite 5 Mo).
- **Réponses dynamiques IA** : synthèse vocale gratuite du téléphone (`MythNarratorService` / `flutter_tts`), avec normalisation obligatoire `Aleckse` → `Alexe` dans `_normalizeForSpeech` pour éviter qu’elle n’épelle son nom.

## Fichiers clés Flutter
- Service centralisé : `philo_pocket/lib/core/services/aleckse_audio_service.dart` (`AleckseAudioService.shared` + catalogue `AleckseVoiceClips`).
- Widget réutilisable : `philo_pocket/lib/screens/chat/widgets/aleckse_voice_button.dart` (`AleckseVoiceButton`, `AleckseVoiceButton.optional`, `AleckseVoiceButton.wrapWithOptionalAudio`).
- Migration SQL de référence : `philo_pocket/supabase/migrations/20261226_aleckse_voices_storage.sql`.

## Procédure pour ajouter un nouvel extrait vocal
1. Ajouter la constante du nom de fichier `.mp3` dans `AleckseVoiceClips` (ex. `introPhilo = 'intro_philo.mp3'`).
2. Attacher `AleckseVoiceButton.optional(audioFileName: ...)` ou `AleckseVoiceButton.wrapWithOptionalAudio(...)` sur l’écran ou la carte ciblée.
3. Si l’écran utilise aussi `MythNarratorService`, passer `onBeforePlay: () => _voice.stop()` et appeler `_audioService.stop()` avant tout appel TTS afin de garantir qu’un seul audio joue à la fois.
4. Vérifier avec `flutter analyze` et `flutter test test/aleckse_audio_service_test.dart`, puis demander à l’utilisatrice uniquement d’uploader le fichier `.mp3` exact dans `Storage > aleckse-voices`.
