import 'package:flutter/material.dart';

/// Charte Graphique Officielle EduPocket & PhiloPocket (Vaisseau Amiral)
class AppColors {
  // Voie Générale — Émeraude & Or Bruni
  static const Color primary = Color(0xFF0F3D2E);
  static const Color primaryLight = Color(0xFF1B5E4A);
  static const Color generalDoorDark = Color(0xFF0A291F);
  static const Color generalDoorMid = Color(0xFF165440);

  // Or signature & accents éditoriaux
  static const Color secondary = Color(0xFFD4AF37);
  static const Color goldSoft = Color(0xFFE9C46A);
  static const Color accent = Color(0xFFC85A32); // Terre Cuite académique

  // Couleurs Officielles des Paliers PhiloPocket
  static const Color socrateGreen = Color(0xFF1B5E4A);
  static const Color platonCoral = Color(0xFFC85A32);
  static const Color aristoteViolet = Color(0xFF5B3E8F);

  // Vaisseau Amiral PhiloPocket — Obsidienne-Améthyste & Or
  static const Color flagshipDark = Color(0xFF14192B);
  static const Color flagshipMid = Color(0xFF261C45);
  static const Color flagshipGlow = Color(0xFF3D286B);

  // Voie Technique & Professionnelle — Blueprint & Cuivre
  static const Color techBlueprintDark = Color(0xFF0D223A);
  static const Color techBlueprintMid = Color(0xFF183D66);
  static const Color techCopper = Color(0xFFD97706);
  static const Color techCopperLight = Color(0xFFF59E0B);

  // Surfaces complémentaires du Cabinet du Philosophe
  static const Color sapphireNight = Color(0xFF14213D);
  static const Color sapphireNightLight = Color(0xFF1E335C);
  static const Color tealNight = Color(0xFF134E4A);
  static const Color tealNightDark = Color(0xFF0F3D3E);
  static const Color parchmentWarm = Color(0xFFF6EED9);
  static const Color slateWarm = Color(0xFF232B3A);
  static const Color ipnCrimson = Color(0xFF8C2D3A);

  // Pôles Voie Générale
  static const Color poleSciences = Color(0xFF1E56A0);
  static const Color poleLitterature = Color(0xFFC85A32);
  static const Color poleEconomie = Color(0xFF1F7A54);
  static const Color poleArtsSport = Color(0xFF7A3E8F);

  // Fonds (Albâtre Parchemin & Obsidienne)
  static const Color backgroundLight = Color(0xFFFAF7F2);
  static const Color surface = surfaceLight;
  static const Color surfaceLight = Color(0xFFFFFFFF);

  static const Color backgroundDark = Color(0xFF0E1320);
  static const Color surfaceDark = Color(0xFF171E31);

  // Typographie & Bordures
  static const Color textDark = Color(0xFF14192B);
  static const Color textLight = Color(0xFFFAF7F2);
  static const Color textMuted = Color(0xFF5C6475);
  static const Color border = Color(0xFFE8E2D6);

  // Couleurs sémantiques (UI)
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF15803D);
  static const Color info = Color(0xFF1E56A0);

  // Gradients officiels
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient flagshipGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [flagshipDark, flagshipMid, flagshipGlow],
  );

  static const LinearGradient premiumGradient = flagshipGradient;

  static const LinearGradient generalDoorGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, generalDoorMid, generalDoorDark],
  );

  static const LinearGradient techDoorGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [techBlueprintDark, techBlueprintMid, Color(0xFF09182B)],
  );

  static const LinearGradient africanHeritageGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0F766E), secondary],
  );

  // Effet Glassmorphism (Fonds translucides)
  static Color glassBackground = Colors.white.withValues(alpha: 0.78);
  static Color glassBorder = border.withValues(alpha: 0.6);
}
