import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:convert';

import 'package:pdfrx/pdfrx.dart';

import '../legal/legal_document_viewer_screen.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/widgets/responsive_markdown_body.dart';

class IpnResourcesScreen extends StatefulWidget {
  final String? initialCategory;
  final String? initialOrder;
  final String? filterDiscipline;
  final String? filterPole;

  const IpnResourcesScreen({
    super.key,
    this.initialCategory,
    this.initialOrder,
    this.filterDiscipline,
    this.filterPole,
  });

  @override
  State<IpnResourcesScreen> createState() => _IpnResourcesScreenState();
}

class _IpnResourcesScreenState extends State<IpnResourcesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  List<Map<String, dynamic>> _remoteEducationDocs = [];
  String? _remoteDocsError;
  String _selectedOrder = 'general';

  bool get _isScoped =>
      (widget.filterDiscipline ?? '').trim().isNotEmpty ||
      (widget.filterPole ?? '').trim().isNotEmpty;

  String? _resolveScopedCategoryName(String raw) {
    final normalized = raw.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    switch (normalized) {
      case 'philo':
      case 'philosophie':
        return 'Philosophie & IPN';
      case 'maths':
      case 'mathematiques':
      case 'mathématiques':
        return 'Mathématiques';
      case 'pc':
      case 'physique':
      case 'physique_chimie':
      case 'physique-chimie':
        return 'Physique-Chimie';
      case 'svt':
        return 'Sciences de la Vie et de la Terre (SVT)';
      case 'litterature':
      case 'francais':
      case 'français':
      case 'anglais':
      case 'espagnol':
      case 'allemand':
      case 'chinois':
      case 'arabe':
      case 'fang':
      case 'punu':
      case 'myene':
      case 'myènè':
        return 'Français & Lettres';
      case 'economie':
      case 'économie':
      case 'ses':
      case 'histoire_geo':
      case 'histoire-géographie':
      case 'eco_familiale':
        return 'S.E.S (Économie)';
      case 'arts_sport':
      case 'eps':
      case 'arts_plastiques':
      case 'musique':
      case 'theatre':
        return 'Arts, culture & EPS';
      case 'stmg':
        return 'Série STMG (Gestion)';
      case 'bac_pro':
      case 'bac pro':
      case 'tga':
      case 'tcg':
      case 'cet':
        return 'Bac Pro & TGA';
      default:
        if (normalized.startsWith('stmg')) return 'Série STMG (Gestion)';
        if (normalized.startsWith('cap') ||
            normalized.startsWith('bep') ||
            normalized.startsWith('cet') ||
            normalized.contains('pro')) {
          return 'Bac Pro & TGA';
        }
        return null;
    }
  }

  List<Map<String, dynamic>> get _visibleCategories {
    if (!_isScoped) {
      return _categories
          .where((category) => category['order'] == _selectedOrder)
          .toList();
    }

    final disc = (widget.filterDiscipline ?? '').trim().toLowerCase();
    final pole = (widget.filterPole ?? '').trim().toLowerCase();

    // Pôle complet contenant plusieurs disciplines
    if (disc == 'science' || (disc.isEmpty && pole == 'science')) {
      return _categories
          .where((c) => const {
                'Mathématiques',
                'Physique-Chimie',
                'Sciences de la Vie et de la Terre (SVT)',
              }.contains(c['name']))
          .toList();
    }
    if (disc == 'technique' || (disc.isEmpty && pole == 'technique')) {
      return _categories.where((c) => c['order'] == 'technique').toList();
    }

    final mapped = _resolveScopedCategoryName(disc) ??
        _resolveScopedCategoryName(pole);
    if (mapped != null) {
      return _categories.where((c) => c['name'] == mapped).toList();
    }

    if (pole == 'technique' || widget.initialOrder == 'technique') {
      return _categories
          .where((c) =>
              c['name'] == 'Autres filières techniques & professionnelles')
          .toList();
    }

    return _categories
        .where((category) => category['order'] == _selectedOrder)
        .toList();
  }

  String get _appBarTitle {
    if (_isScoped && _visibleCategories.length == 1) {
      return 'Progressions IPN · ${_visibleCategories.first['name']}';
    }
    if ((widget.filterDiscipline ?? '').toLowerCase() == 'science' ||
        (widget.filterPole ?? '').toLowerCase() == 'science') {
      return 'Progressions IPN · Pôle Sciences';
    }
    if ((widget.filterDiscipline ?? '').toLowerCase() == 'technique' ||
        (widget.filterPole ?? '').toLowerCase() == 'technique') {
      return 'Progressions IPN · Technique & Pro';
    }
    return 'Bibliothèque des Progressions & IPN';
  }

  String get _fallbackRoute {
    final disc = (widget.filterDiscipline ?? '').trim().toLowerCase();
    final pole = (widget.filterPole ?? '').trim().toLowerCase();
    if (disc == 'philo' || pole == 'philo') {
      return '/philo-pocket';
    }
    if (disc.isNotEmpty) {
      return '/discipline-space?discipline=$disc${pole.isNotEmpty ? '&pole=$pole' : ''}';
    }
    return '/hub?view=disciplines';
  }

  final List<Map<String, dynamic>> _categories = const [
    {
      'name': 'Français & Lettres',
      'order': 'general',
      'icon': Icons.menu_book_rounded,
      'color': Color(0xFFE65100),
      'docs': [
        {
          'title': '6ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_6eme.md',
          'type': 'md',
          'desc': 'Entrée au collège (APC)',
        },
        {
          'title': '5ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_5eme.md',
          'type': 'md',
          'desc': 'Cycle d’observation (APC)',
        },
        {
          'title': '4ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_4eme.md',
          'type': 'md',
          'desc': 'Cycle secondaire 1 (APC)',
        },
        {
          'title': '3ème — Progression Nationale & BEPC',
          'path': 'assets/ipn/francais/progression_3eme.md',
          'type': 'md',
          'desc': 'Préparation au BEPC Gabon',
        },
        {
          'title': '2nde — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_2nde.md',
          'type': 'md',
          'desc': 'Second cycle (Lycée)',
        },
        {
          'title': '1ère — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_1ere.md',
          'type': 'md',
          'desc': 'Préparation épreuve anticipée / Lycée',
        },
        {
          'title': 'Terminale — Progression Nationale 2026-2027',
          'path': 'assets/ipn/francais/progression_tle.md',
          'type': 'md',
          'desc': 'Baccalauréat Général & Technique',
        },
        {
          'title': 'Proposition de progressions APC — 6e, 5e, 4e et 3e',
          'path':
              'assets/ipn/francais/IPN_GABON_FRANCAIS_PROGRESSIONS_COLLEGE.pdf',
          'type': 'pdf',
          'desc':
              'Proposition de progressions APC pour le premier cycle. Document transmis par l’équipe.',
        },
        {
          'title': 'Progressions du second cycle — 2023-2024',
          'path':
              'assets/ipn/francais/IPN_GABON_FRANCAIS_PROGRESSIONS_LYCEE.pdf',
          'type': 'pdf',
          'desc':
              'Progressions de Français du second cycle, année scolaire 2023-2024.',
        },
        {
          'title': 'Français — Chaîne intégrale des programmes',
          'path':
              'assets/ipn/francais/IPN_GABON_FRANCAIS_SYNTHESE_NATIONALE.pdf',
          'type': 'pdf',
          'desc':
              'Document de synthèse sur les programmes intégrés du collège et du lycée.',
        },
        {
          'title': 'TDR curricula — Document de travail',
          'path':
              'assets/ipn/francais/IPN_GABON_FRANCAIS_TDR_SEMINAIRE_NATIONAL.pdf',
          'type': 'pdf',
          'desc':
              'Termes de référence des curricula transmis comme document de travail.',
        },
      ],
    },
    {
      'name': 'Mathématiques',
      'order': 'general',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF1E88E5),
      'docs': [
        {
          'title': 'Doc 2 — Référentiel des Objectifs & Compétences Clés (APC)',
          'path':
              'assets/ipn/maths/referentiel_objectifs_apprentissage_competences.md',
          'type': 'md',
          'desc':
              'Les 5 compétences transversales, savoirs & savoir-faire par cycle',
        },
        {
          'title': 'Doc 3 — Didactique de la Classe & Fiches de TD (APC)',
          'path': 'assets/ipn/maths/didactique_fiches_pedagogiques_et_td.md',
          'type': 'md',
          'desc':
              'Canevas de fiche de cours en 4 moments & TD graduel 3 niveaux',
        },
        {
          'title':
              'Doc 4 — Confection, Harmonisation & Remédiation des Épreuves',
          'path':
              'assets/ipn/maths/confection_epreuves_harmonisation_remediation.md',
          'type': 'md',
          'desc':
              'Tableau de spécification, tolérances d\'harmonisation & grille C1-C4',
        },
        {
          'title': 'Doc 1 — Progressions Pédagogiques & Horaires Officiels',
          'path': 'assets/ipn/maths/progressions_paliers_horaires_officiels.md',
          'type': 'md',
          'desc':
              'Grille horaire hebdomadaire, coefficients & découpage trimestriel',
        },
        {
          'title': 'Doc 2 Officiel (PDF) — Objectifs & Compétences APC',
          'path':
              'assets/ipn/maths/IPN_GABON_MATHS_2_OBJECTIFS_ET_REFERENTIEL_COMPETENCES.pdf',
          'type': 'pdf',
          'desc': 'Document officiel IPN / IGS sous format ministériel',
        },
        {
          'title': 'Doc 3 Officiel (PDF) — Fiches Pédagogiques & TD',
          'path':
              'assets/ipn/maths/IPN_GABON_MATHS_3_FICHES_PEDAGOGIQUES_ET_TD.pdf',
          'type': 'pdf',
          'desc': 'Modèle didactique officiel IPN pour séances et TD',
        },
        {
          'title':
              'Doc 4 Officiel (PDF) — Confection, Correction & Harmonisation',
          'path':
              'assets/ipn/maths/IPN_GABON_MATHS_4_CONFECTION_EPREUVES_CORRECTION_ET_HARMONISATION.pdf',
          'type': 'pdf',
          'desc':
              'Matrice docimologique, protocole d\'harmonisation BEPC / Bac',
        },
        {
          'title': 'Doc 1 Officiel (PDF) — Progressions & Volumes Horaires',
          'path':
              'assets/ipn/maths/IPN_GABON_MATHS_1_PROGRESSIONS_ET_HORAIRES.pdf',
          'type': 'pdf',
          'desc': 'Horaires hebdomadaires et découpage trimestriel national',
        },
        {
          'title': '6ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_6eme.md',
          'type': 'md',
          'desc': 'Entrée au collège',
        },
        {
          'title': '5ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_5eme.md',
          'type': 'md',
          'desc': 'Cycle d\'observation',
        },
        {
          'title': '4ème — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_4eme.md',
          'type': 'md',
          'desc': 'Cycle secondaire 1',
        },
        {
          'title': '3ème — Progression Nationale & Référentiel BEPC',
          'path': 'assets/ipn/maths/progression_3eme.md',
          'type': 'md',
          'desc': 'Classe d\'examen BEPC Gabon',
        },
        {
          'title': '2nde LE & STMG — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_2de_le_stmg.md',
          'type': 'md',
          'desc': 'Séries tertiaires et littéraires',
        },
        {
          'title': '2nde S & STI — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_2de_s_sti.md',
          'type': 'md',
          'desc': 'Tronc commun scientifique',
        },
        {
          'title': '1ère A1 & B — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_1ere_a1_b.md',
          'type': 'md',
          'desc': 'Séries littéraires et économiques',
        },
        {
          'title': '1ère A2 — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_1ere_a2.md',
          'type': 'md',
          'desc': 'Série littéraire & langues vivantes',
        },
        {
          'title': '1ère S & SI — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_1ere_s_si.md',
          'type': 'md',
          'desc': 'Séries scientifiques et industrielles',
        },
        {
          'title': 'Terminale A1 & B — Progression Nationale 2026-2027',
          'path': 'assets/ipn/maths/progression_tle_a1_b.md',
          'type': 'md',
          'desc': 'Séries littéraires et économiques',
        },
        {
          'title': 'Référentiel d\'Évaluation & Typologie BEPC',
          'path': 'assets/ipn/maths/referentiel_evaluation_bepc.md',
          'type': 'md',
          'desc': 'Cadre officiel de certification IPN',
        },
        {
          'title': 'Banque d\'Épreuves de Mathématiques',
          'path': 'assets/ipn/maths/epreuves_mathematiques.md',
          'type': 'md',
          'desc': 'Sujets officiels et exercices d\'application',
        },
        // ── Fiches APC (50 min), Livrets TD & 4 Sujets Type BEPC 2027 (6e à 3e) ──
        {
          'title': '3ème — 4 Sujets Type BEPC 2027 (Corrigés & Grille 100 pts)',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_4_Sujets_Type_BEPC_2027_Corriges_IPN.md',
          'type': 'md',
          'desc':
              'Conformes au Nouveau Référentiel BEPC 2027 (QCM + Num + Géom + SI)',
        },
        {
          'title': '3ème — Livret Complet TD & Remédiation (48 séquences)',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Complément officiel des 6 h/semaine avec corrigés (BEPC)',
        },
        {
          'title': '3ème · T1 Palier 1 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 1 à 7 + 2 Situations d\'Intégration',
        },
        {
          'title': '3ème · T1 Palier 2 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 8 à 15 + 2 Situations d\'Intégration',
        },
        {
          'title': '3ème · T2 Palier 3 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 16 à 23 + 2 Situations d\'Intégration',
        },
        {
          'title': '3ème · T2 Palier 4 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 24 à 31 + 2 Situations d\'Intégration',
        },
        {
          'title': '3ème · T3 Palier 5 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 32 à 41 + 2 Situations d\'Intégration',
        },
        {
          'title': '3ème · T3 Palier 6 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/3eme/Maths_3eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 42 à 48 + Bilan annuel BEPC',
        },
        {
          'title': '4ème — Livret Complet TD & Remédiation (36 séquences)',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Complément officiel des 4 h/semaine (72 séances TD corrigées)',
        },
        {
          'title': '4ème · T1 Palier 1 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 1 à 5 + 2 Situations d\'Intégration',
        },
        {
          'title': '4ème · T1 Palier 2 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 6 à 10 + 2 Situations d\'Intégration',
        },
        {
          'title': '4ème · T2 Palier 3 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 11 à 17 + 2 Situations d\'Intégration',
        },
        {
          'title': '4ème · T2 Palier 4 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 18 à 24 + 2 Situations d\'Intégration',
        },
        {
          'title': '4ème · T3 Palier 5 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 25 à 30 + 2 Situations d\'Intégration',
        },
        {
          'title': '4ème · T3 Palier 6 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/4eme/Maths_4eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 31 à 36 + Bilan annuel 4ème',
        },
        {
          'title': '5ème — Livret Complet TD & Remédiation (33 séquences)',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Complément officiel des 4 h/semaine (66 séances TD corrigées)',
        },
        {
          'title': '5ème · T1 Palier 1 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T1_Palier1_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 1 à 5 + 2 Situations d\'Intégration',
        },
        {
          'title': '5ème · T1 Palier 2 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T1_Palier2_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 6 à 11 + 2 Situations d\'Intégration',
        },
        {
          'title': '5ème · T2 Palier 3 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 12 à 16 + 2 Situations d\'Intégration',
        },
        {
          'title': '5ème · T2 Palier 4 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 17 à 21 + 2 Situations d\'Intégration',
        },
        {
          'title': '5ème · T3 Palier 5 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 22 à 27 + 2 Situations d\'Intégration',
        },
        {
          'title': '5ème · T3 Palier 6 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/5eme/Maths_5eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 28 à 33 + Bilan annuel 5ème',
        },
        {
          'title': '6ème — Livret Complet TD & Remédiation (26 séquences)',
          'path':
              'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_Livret_TD_Exercices_Remediation_Paliers1a6_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Complément officiel des 4 h/semaine (52 séances TD corrigées)',
        },
        {
          'title': '6ème · T2 Palier 3 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T2_Palier3_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 11, 12, 13 & 15 + 2 Situations d\'Intégration',
        },
        {
          'title': '6ème · T2 Palier 4 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T2_Palier4_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 16 à 19 + 2 Situations d\'Intégration',
        },
        {
          'title': '6ème · T3 Palier 5 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T3_Palier5_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 20 à 23 + 2 Situations d\'Intégration',
        },
        {
          'title': '6ème · T3 Palier 6 — Fiches APC (50 min) & Intégration',
          'path':
              'assets/ipn/maths/fiches_apc/6eme/Maths_6eme_T3_Palier6_Fiches_APC_IPN_2026_2027.md',
          'type': 'md',
          'desc': 'Séquences 24 à 27 + Bilan annuel 6ème',
        },
      ],
    },
    {
      'name': 'Physique-Chimie',
      'order': 'general',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
      'docs': [
        {
          'title': 'Doc 2 — Référentiel des Objectifs d\'Apprentissage (APC)',
          'path':
              'assets/ipn/physique_chimie/referentiel_objectifs_apprentissage.md',
          'type': 'md',
          'desc': 'Savoirs, savoir-faire et compétences clés Collège & Lycée',
        },
        {
          'title': 'Doc 3 — Méthodologie Fiches Pédagogiques & TP (APC)',
          'path':
              'assets/ipn/physique_chimie/methodologie_fiches_pedagogiques_tp.md',
          'type': 'md',
          'desc':
              'Canevas 4 colonnes et protocole officiel de Travaux Pratiques',
        },
        {
          'title': 'Doc 4 — Évaluation Critériée & Situations d\'Intégration',
          'path':
              'assets/ipn/physique_chimie/evaluation_criteriee_situations_integration.md',
          'type': 'md',
          'desc':
              'Critères C1-C4, barème type et typologie des situations d\'intégration',
        },
        {
          'title':
              'Doc 5 — Confection, Harmonisation & Remédiation des Épreuves',
          'path':
              'assets/ipn/physique_chimie/confection_correction_harmonisation_remediation.md',
          'type': 'md',
          'desc':
              'Matrice taxonomique, tolérances BEPC/Bac et fiche de remédiation',
        },
        {
          'title': '6ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_6eme.md',
          'type': 'md',
          'desc': 'Initiation aux sciences physiques',
        },
        {
          'title': '5ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_5eme.md',
          'type': 'md',
          'desc': 'Physique-Chimie Collège',
        },
        {
          'title': '4ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_4eme.md',
          'type': 'md',
          'desc': 'Physique-Chimie Collège',
        },
        {
          'title': '3ème — Progression Annuelle BEPC',
          'path': 'assets/ipn/physique_chimie/progression_3eme.md',
          'type': 'md',
          'desc': 'Préparation au BEPC',
        },
        {
          'title': '2nde S & STI — Progression Nationale 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_2nde_s_sti.md',
          'type': 'md',
          'desc': 'Sciences Physiques 2nde',
        },
        {
          'title': '1ère S & SI — Progression Nationale 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_1ere_s_si.md',
          'type': 'md',
          'desc': 'Lycée Général & Technologique',
        },
        {
          'title': 'Terminale C & SI — Progression Nationale 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_tle_c_si.md',
          'type': 'md',
          'desc': 'Baccalauréat Mathématiques & Technique',
        },
        {
          'title': 'Terminale D — Progression Nationale 2026-2027',
          'path': 'assets/ipn/physique_chimie/progression_tle_d.md',
          'type': 'md',
          'desc': 'Baccalauréat Scientifique D',
        },
      ],
    },
    {
      'name': 'Sciences de la Vie et de la Terre (SVT)',
      'order': 'general',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF2E7D32),
      'docs': [
        {
          'title': 'Doc 1 Officiel (PDF) — Progressions & Volumes Horaires',
          'path': 'assets/ipn/svt/IPN_GABON_SVT_1_PROGRESSIONS_ET_HORAIRES.pdf',
          'type': 'pdf',
          'desc':
              'Horaires hebdomadaires et découpage trimestriel national (6e à Tle)',
        },
        {
          'title': 'Doc 2 Officiel (PDF) — Objectifs & Compétences APC',
          'path':
              'assets/ipn/svt/IPN_GABON_SVT_2_OBJECTIFS_ET_REFERENTIEL_COMPETENCES.pdf',
          'type': 'pdf',
          'desc':
              'Référentiel des compétences et savoirs exigibles Collège & Lycée',
        },
        {
          'title':
              'Doc 3 Officiel (PDF) — Fiches Pédagogiques & TP Laboratoire',
          'path':
              'assets/ipn/svt/IPN_GABON_SVT_3_FICHES_PEDAGOGIQUES_ET_TP.pdf',
          'type': 'pdf',
          'desc':
              'Modèle officiel IPN de déroulement de séance et travaux pratiques',
        },
        {
          'title':
              'Doc 4 Officiel (PDF) — Confection, Harmonisation & Remédiation',
          'path':
              'assets/ipn/svt/IPN_GABON_SVT_4_CONFECTION_EPREUVES_CORRECTION_ET_HARMONISATION.pdf',
          'type': 'pdf',
          'desc':
              'Matrices docimologiques, protocoles jurys BEPC et Baccalauréat D/C',
        },
        {
          'title': 'Doc 1 — Progressions Pédagogiques & Horaires Officiels',
          'path': 'assets/ipn/svt/progressions_paliers_horaires_officiels.md',
          'type': 'md',
          'desc':
              'Découpage par trimestre et grilles officielles des horaires et coefficients',
        },
        {
          'title': 'Doc 2 — Référentiel des Objectifs & Compétences Clés (APC)',
          'path':
              'assets/ipn/svt/referentiel_objectifs_apprentissage_competences.md',
          'type': 'md',
          'desc':
              'Compétences méthodologiques, savoirs et démarches d\'investigation',
        },
        {
          'title': 'Doc 3 — Didactique de la Classe & Travaux Pratiques (TP)',
          'path': 'assets/ipn/svt/didactique_fiches_pedagogiques_et_tp.md',
          'type': 'md',
          'desc':
              'Canevas de fiche pédagogique et normes du dessin d\'observation',
        },
        {
          'title':
              'Doc 4 — Confection, Harmonisation & Remédiation des Épreuves',
          'path':
              'assets/ipn/svt/confection_epreuves_harmonisation_remediation.md',
          'type': 'md',
          'desc':
              'Tableaux de spécification BEPC/Bac et grille critériée C1-C4',
        },
        {
          'title': '6ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/svt/progression_6eme.md',
          'type': 'md',
          'desc':
              'Écosystèmes du Gabon, respiration, nutrition végétale et roches',
        },
        {
          'title': '5ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/svt/progression_5eme.md',
          'type': 'md',
          'desc':
              'Respiration des êtres vivants, digestion et géologie de surface',
        },
        {
          'title': '4ème — Progression Annuelle 2026-2027',
          'path': 'assets/ipn/svt/progression_4eme.md',
          'type': 'md',
          'desc': 'Séismes, volcanisme, reproduction et système immunitaire',
        },
        {
          'title': '3ème — Progression Annuelle BEPC',
          'path': 'assets/ipn/svt/progression_3eme.md',
          'type': 'md',
          'desc':
              'Tectonique des plaques, reproduction humaine/ESSR et génétique',
        },
        {
          'title': '2nde S — Progression Nationale 2026-2027',
          'path': 'assets/ipn/svt/progression_2nde_s.md',
          'type': 'md',
          'desc':
              'Biologie cellulaire, métabolisme, roches et écosystèmes gabonais',
        },
        {
          'title': 'Terminale D — Progression Nationale 2026-2027',
          'path': 'assets/ipn/svt/progression_tle_d.md',
          'type': 'md',
          'desc':
              'Baccalauréat Scientifique D (Génétique, Immunologie, Neurobiologie)',
        },
      ],
    },
    {
      'name': 'S.E.S (Économie)',
      'order': 'general',
      'icon': Icons.trending_up_rounded,
      'color': Color(0xFF0288D1),
      'docs': [
        {
          'title': '2de LE & S — Progression Indicative 2026-2027',
          'path': 'assets/ipn/ses/progression_2de.md',
          'type': 'md',
          'desc': 'Initiation à l\'économie et la société',
        },
        {
          'title': '1ère B — Progression Indicative 2026-2027',
          'path': 'assets/ipn/ses/progression_1ere_b.md',
          'type': 'md',
          'desc': 'Sciences Économiques et Sociales 1ère B',
        },
        {
          'title': 'Terminale B — Progression Indicative 2026-2027',
          'path': 'assets/ipn/ses/progression_terminale_b.md',
          'type': 'md',
          'desc': 'Sciences Éco & Sociales · Bac Série B',
        },
      ],
    },
    {
      'name': 'Arts, culture & EPS',
      'order': 'general',
      'icon': Icons.palette_rounded,
      'color': Color(0xFF7B1FA2),
      'docs': <Map<String, dynamic>>[],
    },
    {
      'name': 'Philosophie & IPN',
      'order': 'general',
      'icon': Icons.local_fire_department_rounded,
      'color': AppColors.primary,
      'docs': [
        {
          'title':
              'Première Générale (Séries A1-A2, B, S) — Progressions IPN',
          'path': 'assets/ipn/philosophie/progression_premiere_generale.md',
          'type': 'md',
          'desc':
              'Découpage mensuel officiel, segments, méthodologie et 7 œuvres',
        },
        {
          'title':
              'Terminale Générale (Séries A1-A2, B, C & D) — Progressions IPN',
          'path': 'assets/ipn/philosophie/progression_terminale_generale.md',
          'type': 'md',
          'desc':
              'Découpage mensuel officiel, segments, notions et 13 œuvres Oral Bac',
        },
        {
          'title':
              'Première Technique & Pro (SI/STI/STL, STMG, PRO) — Progressions IPN',
          'path':
              'assets/ipn/philosophie/progression_premiere_technique_pro.md',
          'type': 'md',
          'desc':
              'Progressions nationales Première SI, STI, STL, STMG et Bac Pro',
        },
        {
          'title':
              'Terminale Technique & Pro (SI/STI/STL, STMG, PRO) — Progressions IPN',
          'path':
              'assets/ipn/philosophie/progression_terminale_technique_pro.md',
          'type': 'md',
          'desc':
              'Progressions nationales adaptées aux séries technologiques et professionnelles',
        },
        {
          'title': 'Progressions Nationales 2025-2026 (PDF)',
          'path': 'assets/ipn/progressions_nationales.pdf',
          'type': 'pdf',
          'desc': 'Document cadre officiel IPN Gabon',
        },
        {
          'title': 'Méthodologies Nationales de Philosophie v2 (PDF)',
          'path': 'assets/ipn/methodologies_nationales_philosophie_v2.pdf',
          'type': 'pdf',
          'desc': 'Dissertation, commentaire de texte et démarches',
        },
        {
          'title': 'L\'Épreuve Orale de Philosophie (PDF)',
          'path': 'assets/ipn/epreuve_orale_philosophie.pdf',
          'type': 'pdf',
          'desc': 'Modalités et critères d\'évaluation de l\'oral',
        },
        {
          'title': 'Grilles d\'Évaluation Officielles (PDF)',
          'path': 'assets/ipn/grilles_evaluation_philosophie.pdf',
          'type': 'pdf',
          'desc': 'Barèmes et grilles harmonisées des jurys',
        },
        {
          'title': 'Critères d\'Élaboration des Épreuves (PDF)',
          'path': 'assets/ipn/criteres_elaboration_epreuves.pdf',
          'type': 'pdf',
          'desc': 'Conception des sujets d\'examen officiel',
        },
        {
          'title': 'Étude d\'une Œuvre Philosophique (PDF)',
          'path': 'assets/ipn/etude_oeuvre_philosophique.pdf',
          'type': 'pdf',
          'desc': 'Guide méthodologique d\'étude intégrale',
        },
      ],
    },
    {
      'name': 'Série STMG (Gestion)',
      'order': 'technique',
      'icon': Icons.business_center_rounded,
      'color': Color(0xFF6A1B9A),
      'docs': [
        {
          'title': '1ère STMG — Programme Intégral Tronc Commun (2024-2026)',
          'path': 'assets/ipn/stmg/programme_1ere_stmg.md',
          'type': 'md',
          'desc':
              'SGDN (8h), Économie, Droit, Management, Maths, CMC, Philo, Langues, Arts',
        },
        {
          'title':
              'Terminale STMG — Épreuve Orale & Projet de Gestion Officiel',
          'path': 'assets/ipn/stmg/epreuve_projet_gestion_stmg.md',
          'type': 'md',
          'desc':
              'Guide officiel IPN, plan 15-20 pages, fiche de suivi et grille de notation /20',
        },
        {
          'title':
              'Philosophie STMG (1ère & Terminale) — Progressions Officielles IPN',
          'path':
              'assets/ipn/philosophie/progression_terminale_technique_pro.md',
          'type': 'md',
          'desc':
              'Segments, notions adaptées (Mathématiques et réalité, Échanges...) et œuvres',
        },
      ],
    },
    {
      'name': 'Bac Pro & TGA',
      'order': 'technique',
      'icon': Icons.work_outline_rounded,
      'color': Color(0xFFC2185B),
      'docs': [
        {
          'title': 'Bac Pro TGA — Référentiels & Progression (2nde, 1ère, Tle)',
          'path': 'assets/ipn/bac_pro/progression_bac_pro_tga.md',
          'type': 'md',
          'desc':
              'Les 4 pôles, grille horaire, 16 semaines de stages, épreuves et philo adaptée',
        },
        {
          'title':
              'Philosophie Filières PRO (TCG, TGA, STG) — Progressions IPN',
          'path':
              'assets/ipn/philosophie/progression_terminale_technique_pro.md',
          'type': 'md',
          'desc':
              'Progressions officielles 2h/semaine Première et Terminale Bac Pro',
        },
      ],
    },
    {
      'name': 'Autres filières techniques & professionnelles',
      'order': 'technique',
      'icon': Icons.precision_manufacturing_rounded,
      'color': Color(0xFF1E3A8A),
      'docs': [
        {
          'title':
              'Philosophie Séries SI – STI – STL (Terminale · 3h/semaine)',
          'path':
              'assets/ipn/philosophie/progression_terminale_technique_pro.md',
          'type': 'md',
          'desc':
              'Progression nationale officielle IPN/IGS pour les séries technologiques et industrielles',
        },
        {
          'title':
              'Philosophie Séries SI – STI – STL (Première · 2h/semaine)',
          'path':
              'assets/ipn/philosophie/progression_premiere_technique_pro.md',
          'type': 'md',
          'desc':
              'Progression nationale officielle IPN/IGS pour la classe de Première technique',
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();

    int initialIdx = 0;
    if (widget.initialOrder == 'technique') _selectedOrder = 'technique';

    if (_isScoped) {
      if (_visibleCategories.isNotEmpty) {
        _selectedOrder = _visibleCategories.first['order'] as String;
      }
      initialIdx = 0;
    } else if (widget.initialCategory != null) {
      final found = _categories.indexWhere(
        (c) => (c['name'] as String)
            .toLowerCase()
            .contains(widget.initialCategory!.toLowerCase()),
      );

      if (found != -1) {
        _selectedOrder = _categories[found]['order'] as String;
        initialIdx = _categories
            .where((category) => category['order'] == _selectedOrder)
            .toList()
            .indexWhere(
                (category) => category['name'] == _categories[found]['name']);
      }
    }

    _tabController = TabController(
        length: _visibleCategories.length,
        vsync: this,
        initialIndex: initialIdx);
    _loadRemoteEducationDocuments();
  }

  @override
  void dispose() {
    _searchController.dispose();

    _tabController.dispose();

    super.dispose();
  }

  void _openDocument(BuildContext context, Map<String, dynamic> doc) {
    final title = doc['title'] as String;

    final path = doc['path'] as String;

    final type = doc['type'] as String;

    if (doc['remote'] == true) {
      final storagePath = doc['storagePath'] as String;
      if (type == 'pdf') {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) =>
              PdfViewerScreen(title: title, pdfPath: path, isNetwork: true),
        ));
      } else {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => RemoteTextDocumentScreen(
            title: title,
            storagePath: storagePath,
          ),
        ));
      }
      return;
    }

    if (type == 'pdf') {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => PdfViewerScreen(title: title, pdfPath: path),
        ),
      );
    } else {
      LegalDocumentViewerScreen.show(context, title: title, assetPath: path);
    }
  }

  String _documentCategoryForSubject(String? subject) {
    switch ((subject ?? '').trim().toLowerCase()) {
      case 'francais':
      case 'français':
      case 'anglais':
      case 'espagnol':
      case 'allemand':
      case 'chinois':
      case 'arabe':
      case 'fang':
      case 'punu':
      case 'myene':
      case 'myènè':
      case 'litterature':
        return 'Français & Lettres';
      case 'maths':
      case 'mathematiques':
      case 'mathématiques':
        return 'Mathématiques';
      case 'physique_chimie':
      case 'physique-chimie':
        return 'Physique-Chimie';
      case 'svt':
        return 'Sciences de la Vie et de la Terre (SVT)';
      case 'ses':
      case 'economie':
      case 'économie':
      case 'eco_familiale':
      case 'histoire_geo':
      case 'histoire-géographie':
        return 'S.E.S (Économie)';
      case 'philo':
      case 'philosophie':
        return 'Philosophie & IPN';
      case 'eps':
      case 'education_physique':
      case 'éducation physique':
      case 'arts_sport':
      case 'arts_plastiques':
      case 'arts plastiques':
      case 'dessin':
      case 'musique':
      case 'theatre':
      case 'théâtre':
      case 'art_dramatique':
      case 'art dramatique':
        return 'Arts, culture & EPS';
      case 'stmg':
        return 'Série STMG (Gestion)';
      case 'bac_pro':
      case 'bac pro':
      case 'tga':
        return 'Bac Pro & TGA';
      default:
        return 'Autres filières techniques & professionnelles';
    }
  }

  Future<void> _loadRemoteEducationDocuments() async {
    try {
      dynamic rows;
      try {
        rows = await Supabase.instance.client
            .from('education_documents')
            .select(
                'title, description, subject, level, category, file_name, storage_path, mime_type')
            .eq('is_active', true)
            .order('sort_order', ascending: true)
            .order('updated_at', ascending: false);
      } catch (_) {
        rows = await Supabase.instance.client
            .from('education_documents')
            .select(
                'title, description, subject, level, category, file_name, storage_path, mime_type')
            .eq('is_active', true)
            .order('updated_at', ascending: false);
      }
      final documents = rows.map<Map<String, dynamic>>((row) {
        final path = row['storage_path'] as String;
        final mime = row['mime_type'] as String? ?? '';
        final isPdf = mime == 'application/pdf' ||
            (row['file_name'] as String? ?? '').toLowerCase().endsWith('.pdf');
        return {
          'title': row['title'] as String? ??
              row['file_name'] as String? ??
              'Document pédagogique',
          'desc': [row['description'], row['level'], row['category']]
              .whereType<String>()
              .where((part) => part.isNotEmpty)
              .join(' · '),
          'path': Supabase.instance.client.storage
              .from('education-documents')
              .getPublicUrl(path),
          'storagePath': path,
          'type': isPdf ? 'pdf' : 'md',
          'remote': true,
          'categoryName':
              _documentCategoryForSubject(row['subject'] as String?),
        };
      }).toList();
      if (mounted) {
        setState(() {
          _remoteEducationDocs = documents;
          _remoteDocsError = null;
        });
      }
    } catch (e) {
      debugPrint('Chargement des documents Supabase : $e');
      if (mounted) {
        setState(() => _remoteDocsError =
            'Les documents ajoutés par l’administration ne sont pas disponibles pour le moment.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleCategories;
    final showOrderSwitcher = !_isScoped;
    final showTabBar = visible.length > 1;
    final bottomHeight = (showOrderSwitcher ? 68.0 : 0.0) +
        (showTabBar ? 62.0 : 0.0);

    return Scaffold(
      appBar: EduAppBar(
        title: Text(
          _appBarTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        fallbackRoute: _fallbackRoute,
        bottom: bottomHeight == 0
            ? null
            : PreferredSize(
                preferredSize: Size.fromHeight(bottomHeight),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showOrderSwitcher)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                        child: SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(
                              value: 'general',
                              label: Text('Général'),
                              icon: Icon(Icons.school_rounded),
                            ),
                            ButtonSegment(
                              value: 'technique',
                              label: Text('Technique & Pro'),
                              icon:
                                  Icon(Icons.precision_manufacturing_rounded),
                            ),
                          ],
                          selected: {_selectedOrder},
                          onSelectionChanged: (selection) {
                            final newOrder = selection.first;
                            if (newOrder == _selectedOrder) return;
                            final newCategories = _categories
                                .where(
                                    (category) => category['order'] == newOrder)
                                .toList();
                            final oldController = _tabController;
                            setState(() {
                              _selectedOrder = newOrder;
                              _tabController = TabController(
                                length: newCategories.length,
                                vsync: this,
                              );
                            });
                            oldController.dispose();
                          },
                        ),
                      ),
                    if (showTabBar)
                      TabBar(
                        controller: _tabController,
                        isScrollable: true,
                        indicatorColor: AppColors.primary,
                        labelColor: AppColors.primary,
                        unselectedLabelColor: Colors.black54,
                        labelStyle: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13),
                        tabs: visible.map((cat) {
                          return Tab(
                            icon: Icon(cat['icon'] as IconData, size: 20),
                            text: cat['name'] as String,
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
      ),
      body: Column(
        children: [
          // Barre de recherche instantanée

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Rechercher un programme, épreuve, chapitre...',
                hintStyle: const TextStyle(fontSize: 13, color: Colors.black45),
                prefixIcon: const Icon(Icons.search_rounded,
                    size: 20, color: AppColors.primary),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded, size: 18),
                        onPressed: () {
                          _searchController.clear();

                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) =>
                  setState(() => _searchQuery = val.trim().toLowerCase()),
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _visibleCategories.map((cat) {
                final List<Map<String, dynamic>> allDocs =
                    List<Map<String, dynamic>>.from(
                        cat['docs'] as List<Map<String, dynamic>>);
                allDocs.addAll(_remoteEducationDocs
                    .where((doc) => doc['categoryName'] == cat['name']));

                final Color catColor = cat['color'] as Color;

                final docs = allDocs.where((doc) {
                  if (_searchQuery.isEmpty) return true;

                  final title = (doc['title'] as String).toLowerCase();

                  final desc = (doc['desc'] as String? ?? '').toLowerCase();

                  return title.contains(_searchQuery) ||
                      desc.contains(_searchQuery);
                }).toList();

                if (docs.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off_rounded,
                              size: 56, color: Colors.grey.shade400),
                          const SizedBox(height: 12),
                          Text(
                            'Aucun document trouvé pour "$_searchQuery"',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.textDark),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Vérifiez l\'orthographe ou consultez un autre onglet.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton.icon(
                            onPressed: () {
                              _searchController.clear();

                              setState(() => _searchQuery = '');
                            },
                            icon: const Icon(Icons.refresh_rounded, size: 16),
                            label: const Text('Réinitialiser la recherche'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  children: [
                    if (cat == _visibleCategories.first &&
                        _remoteDocsError != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12)),
                        child: Row(children: [
                          Expanded(
                              child: Text(_remoteDocsError!,
                                  style: TextStyle(
                                      color: Colors.orange.shade900))),
                          IconButton(
                              onPressed: _loadRemoteEducationDocuments,
                              tooltip: 'Réessayer',
                              icon: const Icon(Icons.refresh)),
                        ]),
                      ),
                    Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: catColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(16),
                        border:
                            Border.all(color: catColor.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        children: [
                          Icon(cat['icon'] as IconData,
                              color: catColor, size: 28),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Progressions Officielles IPN · ${cat['name']}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: catColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _searchQuery.isNotEmpty
                                      ? '${docs.length} document(s) correspondant(s)'
                                      : 'Référentiels pédagogiques nationaux conformes à l\'année 2026-2027.',
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black87),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ...docs.map((doc) {
                      final isPdf = doc['type'] == 'pdf';

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12.0),
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isPdf
                                  ? Colors.red.shade50
                                  : catColor.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isPdf
                                  ? Icons.picture_as_pdf_rounded
                                  : Icons.description_rounded,
                              color: isPdf ? Colors.redAccent : catColor,
                              size: 22,
                            ),
                          ),
                          title: Text(
                            doc['title']!,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13.5),
                          ),
                          subtitle: Text(
                            doc['desc']!,
                            style: const TextStyle(
                                fontSize: 11.5, color: Colors.black54),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios_rounded,
                              size: 14, color: Colors.black45),
                          onTap: () => _openDocument(context, doc),
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class PdfViewerScreen extends StatelessWidget {
  final String title;

  final String pdfPath;

  final bool isNetwork;

  const PdfViewerScreen({
    super.key,
    required this.title,
    required this.pdfPath,
    this.isNetwork = false,
  });

  @override
  Widget build(BuildContext context) {
    final viewerParams = PdfViewerParams(
      errorBannerBuilder: (context, error, stackTrace, documentRef) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.picture_as_pdf_outlined,
                    size: 48, color: Colors.redAccent),
                const SizedBox(height: 12),
                Text(
                  'Impossible d\'ouvrir ce document :\n$error',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );

    return Scaffold(
      appBar: EduAppBar(title: Text(title), fallbackRoute: '/ipn'),
      body: isNetwork
          ? PdfViewer.uri(
              Uri.parse(pdfPath),
              params: viewerParams,
            )
          : PdfViewer.asset(
              pdfPath,
              params: viewerParams,
            ),
    );
  }
}

class RemoteTextDocumentScreen extends StatelessWidget {
  const RemoteTextDocumentScreen(
      {super.key, required this.title, required this.storagePath});

  final String title;
  final String storagePath;

  @override
  Widget build(BuildContext context) {
    final content = Supabase.instance.client.storage
        .from('education-documents')
        .download(storagePath)
        .then((bytes) => utf8.decode(bytes));
    return Scaffold(
      appBar: EduAppBar(
          title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          fallbackRoute: '/ipn'),
      body: FutureBuilder<String>(
        future: content,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
                child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Impossible de charger ce document. Vérifie ta connexion puis réessaie.\n${snapshot.error ?? ''}',
                textAlign: TextAlign.center,
              ),
            ));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ResponsiveMarkdownBody(
              data: snapshot.data!,
              selectable: true,
            ),
          );
        },
      ),
    );
  }
}
