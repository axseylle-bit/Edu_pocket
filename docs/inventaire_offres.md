# Inventaire des offres PhiloPocket / EduPocket — CLÔTURÉ ✅ (20/12/2026)

> **Statut final (commit `f8b0835` · Render `Live` · Supabase vérifié) :**
> Toutes les anomalies prioritaires de cet inventaire ont été corrigées et déployées en production :
> - Tarifs dynamiques branchés sur `public.app_settings` (`13` clés vérifiées, `0` paiement de test restant).
> - Préfixes Mobile Money **Airtel** (`074, 076, 077`) et **Moov** (`060, 062, 065, 066`) verrouillés côté Flutter et RLS Supabase (`regle_prefixes_active = true`).
> - Pass Bac Blanc / Pass BEPC Blanc séparés des formules ; `TD & Bac` renommé `TD guidés` sous Platon ; palier gratuit Technique renommé `Héron`.
> - Choix de durée autonome `1 / 3 / 6 / 9 mois (−15 % arrondi aux 50 FCFA)` sur chaque carte payante (prix barré + pastille verte visible) : Général Essentiel `6 400 / 12 750 / 19 150 F`, Général Confort `12 750 / 25 500 / 38 250 F`, Tech Essentiel `7 650 / 15 300 / 22 950 F`, Tech Confort `15 300 / 30 600 / 45 900 F`.
> - Étanchéité stricte par niveau (`Essentiel` ne débloque jamais `Confort`) et par discipline/pôle (`public.edupocket_palier_pole` + `effectiveTierForDiscipline`, incluant le 5ᵉ pôle `arts_sport`), avec durées serveur exactes (`30 / 90 / 180 / 270` jours).
- Points secondaires audités et clôturés (20/12/2026) : `ai_service.dart` et `bac_blanc_service.dart` 100 % branchés sur `app_settings` (0 prix en dur), `ParentDashboardScreen` vérifié, et migration SQL `20261220_ai_quota_and_arts_pole_alignment.sql` alignant `consume_daily_ai_quota()` (`5 / 40 / 150` strict sur tous les pôles et durées) et `edupocket_palier_pole` (`arts_sport`).

---

## Archive de l'inventaire initial (lecture seule)

Aucun fichier du projet n'a été modifié. Base : recherche ciblée dans `philo_pocket/lib` et `philo_pocket/supabase`. Les points que je n'ai **pas** pu vérifier sont signalés « non vérifié ».

| # | Offre | Prix & paiement | Contenu & avantages (code) | Statut réel | Anomalies |
|---|---|---|---|---|---|
| 1 | **Socrate (Gratuit)** · `SubscriptionTier.gratuit`, db `socrate` | 0 FCFA, aucun paiement | Fiches de cours simples IPN, 1 quiz/notion, **Aleckse 5 q/jour** (`dailyFreeQuota`), EVA : statut Initié + 50 crédits | Complet | Le compteur « X/5 » du Lot 2 n'est pas confirmé par tests (vérif. interrompue). |
| 2 | **Platon (Essentiel)** · `essentiel`, db `platon` | **2 500 FCFA/mois**. Airtel 077 14 19 12, Moov 066 61 53 99 | Tout Socrate + citations, TD, quiz illimités, **Aleckse 40 q/j**, bulletin hebdo parents (`canAccessParentReport`), EVA Disciple + crédits ×2 (+100 crédits en code) | Complet côté accès. Bulletin parents : écran non vérifié | Prix en dur dans `course_viewer_screen.dart` (l.979, 1111) et `course_viewer_screen`/`teacher_contributions` (`isAristote ? 5000 : 2500`) au lieu de `app_settings`. Libellés mixtes « Essentiel » / « Platon ». |
| 3 | **Aristote (Confort)** · `confort`, db `aristote` | **5 000 FCFA/mois**. Mêmes numéros | Tout Platon + Mythes 3D (1ère), TP/Labo Philo-Sciences (Tle), Agora/Chat des 58 philosophes, **Aleckse 150 q/j**, mode hors ligne, EVA Maître + badges d'excellence (+250 crédits) | Complet côté accès (`canAccessTP`, `canAccessPhilosopherChat`, `canAccessOfflineMode`) | **Bac Blanc encore annoncé dedans** : `course_viewer_screen.dart` l.859 (« Inclus : Mythes 3D, Bac Blanc… »), l.967, l.1053 ; description enum `student_level.dart` l.16 « TP, Bac Blanc & ALECKSE Avancé » ; `aleckse_chat_screen.dart` l.215 « Bac blanc corrigé par ALECKSE (Palier Aristote) ». Contredit `canAccessBacBlanc => false`. |
| 4 | **Pass Bac Blanc** (forfait séparé, par session) | Défaut **3 500 FCFA** (`BacBlancService.defaultPassPriceFcfa`), clé `PASS_BAC_BLANC_PRICE_FCFA` dans `app_settings`. Même Mobile Money | Inscription à une session, n° de table virtuel, salle d'examen, copies, relevé, espace enseignant (correcteur/secrétariat) | Partiel : module complet en code, migration `20261219_bac_blanc_module.sql` à vérifier comme appliquée ; données de démo en repli local | Session démo à **2 500** (`bac_blanc_service.dart` l.602) vs défaut 3 500. Pas de lien avec `SubscriptionTier`. Textes Aristote contredisent « non inclus ». |
| 5 | **Pôle Technique : Archimède / Léonard de Vinci / Gustave Eiffel** | Gratuit / **3 000** / **6 000 FCFA/mois** (`subscription_choice_screen.dart` l.410-414) | Syllabus, cours STI/STL/STMG/CET, QCM d'atelier, TP, annales CGBT/CAP, hors ligne, EVA « Pro » | Partiel : montants en dur, hors `app_settings` | `fromDbValue` les mappe sur les mêmes paliers (vinci→Platon, eiffel→Aristote) : quotas Aleckse identiques au général. |
| 6 | **Pôle Sciences : Thalès & Pythagore / Archimède / Isaac Newton** | Gratuit / 2 500 / 5 000 | Annales du Bac résolues, etc. (détail non lu) | Partiel (montants en dur) | Le nom « Archimède » est réutilisé dans le pôle technique pour le palier gratuit : risque de confusion. |
| 7 | **Palier unique Littérature & Langues** (Montesquieu) | Gratuit / 2 500 (« palier unique ») | Annales Bac Série A, contenu gratuit | Partiel | Un seul payant, pas d'équivalent Aristote. |
| 8 | **Palier unique Économie & SHS** | Gratuit / 2 500 | Annales Bac B (Éco, Histoire-Géo) | Partiel | Idem. |
| 9 | **Palier unique (5ᵉ pôle, ligne 574)** | Gratuit / 2 500 | « Tout le contenu gratuit » (pôle exact non identifié) | Partiel / non vérifié | À identifier. |
| 10 | **Accès Super Admin / `hasFullAccess`** | Aucun | Tout Aristote, Aleckse illimité (`student_provider.dart` l.55-56) | Complet | Normal ; `adminPreviewTier` permet de simuler un palier. |
| 11 | **Offres cachées via `fromDbValue`** | Aucun prix | Valeurs DB `trimestre`, `annuel`, `filiere`, `expert`, `eiffel`, `confort` → Aristote ; `solo`, `premium`, `vinci`, `essentiel` → Platon | Incomplet / caché : aucun écran ni prix pour « trimestre/annuel/solo/premium » | Offres fantômes : si une ligne DB porte ces valeurs, l'élève reçoit un palier sans achat visible. Toute valeur inconnue retombe sur gratuit. |
| 12 | **Accès enseignant : contributions modulaires** | Aucun (gating par `tier_access`) | Une contribution est réservée à gratuit / Platon / Aristote (`teacher_contribution_model.dart`) | Complet | Prix d'upsell en dur `isAristote ? 5000 : 2500`. |
| 13 | **Espace Enseignant Bac Blanc / onboarding enseignant** | Versement en Airtel/Moov Money (liste déroulante) | Rôles correcteur/secrétariat (`mock_exam_teacher_roles`) | Partiel : paiement des enseignants = simple choix de méthode, aucun flux de rémunération vu | À confirmer. |
| 14 | **Crédits EVA / Académie** | Crédits offerts : 50 (Socrate), +100 (Platon), +250 (Aristote) | Statuts Initié/Disciple/Maître, badges d'excellence | Partiel | Les « badges Excels » n'apparaissent sous ce nom nulle part dans le code. Aucun gating des badges vérifié. |
| 15 | **Pavillons (Standard / Médium / Prestige)** | Aucun | Progression trimestrielle ascendante (`academic_progression.dart`) | Complet, **non lié à un forfait** | Non payant ; synchro `pavillon_campus` / `campus_state` non vérifiée. |
| 16 | **Foyer Collège / Lycée** | Aucun | Horaires par cycle (`foyer_models.dart`) | Complet, **non lié à un forfait** | Aucun quota ni palier trouvé. |
| 17 | **Quota Aleckse + modale d'upsell** | Platon 2 500 / Aristote 5 000 (via `app_settings`, repli en dur) | Socrate→Platon, Platon→Aristote, bouton « Plus tard » (`progressive_upgrade_modal.dart`) | Complet en code ; vérification Lot 2 non confirmée | `ai_service._quotaMessage` (l.575) dit « Palier Essentiel (2 500 FCFA/mois) ou Confort » et **cite 2 500 en dur**. Le quota serveur (`consume_daily_ai_quota`, migrations 20261019 / 20261207) : valeurs 5/40/150 non vérifiées côté SQL. |
| 18 | **Chat des philosophes (Agora)** | Aristote 5 000 (texte en dur) | Edge function `chat-gemini` | Complet | Cadenas : prix 5 000 en dur dans `philosophers_hub_screen` l.248 et `philosopher_chat_screen` l.413. |
| 19 | **Bouton « Continuer gratuitement »** | 0 | Passe par `tierKey == 'socrate'` / `'gratuit'` | Complet | Comparaisons de chaînes brutes (l.52-53), contraire à la règle `SubscriptionTier`. |

## Anomalies prioritaires
1. **Bac Blanc présent dans les textes Aristote** (5 endroits) alors qu'il est un forfait séparé.
2. **Prix en dur dans au moins 8 fichiers** malgré `app_settings` (course viewer, philosophes, enseignants, écran de choix, `ai_service`). Une promo dans Supabase ne se propagera pas partout.
3. **Prix Pass Bac Blanc** : 3 500 (défaut) contre 2 500 (démo).
4. **Pôles Technique/Science/etc.** : prix et paliers non pilotables par la base.
5. **Valeurs DB fantômes** (`trimestre`, `annuel`, `solo`, `premium`).
6. **Libellés incohérents** Essentiel/Platon, Confort/Aristote.

## Où sont stockées les offres
**Tables Supabase**
- `public.app_settings` : `AIRTEL_MONEY_NUMBER`, `MOOV_MONEY_NUMBER`, `PLATON_PRICE_FCFA`, `ARISTOTE_PRICE_FCFA`, `PASS_BAC_BLANC_PRICE_FCFA`
- `public.mock_exam_sessions`, `mock_exam_series`, `mock_exam_subjects`, `mock_exam_registrations`, `mock_exam_papers`, `mock_exam_submissions`, `mock_exam_teacher_roles`
- Palier de l'élève : colonne de palier du profil (`palier`/`subscription_tier`, nom exact non vérifié) ; quotas Aleckse : fonction `consume_daily_ai_quota`
- Contributions enseignants : colonne `tier_access`
- Migrations : `20261019_authorization_and_ai_quota_hardening.sql`, `20261019_payment_client_hardening.sql`, `20261207_ai_quota_admin_alignment.sql`, `20261217_app_settings_mobile_money.sql`, `20261219_bac_blanc_module.sql`

**Fichiers de constantes / code**
- [student_level.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/core/models/student_level.dart) (enum `SubscriptionTier`, droits)
- [ai_service.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/core/services/ai_service.dart) (quotas 5/40/150)
- [payment_settings_service.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/modules/payments/payment_settings_service.dart) (numéros et prix par défaut)
- [subscription_choice_screen.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/screens/auth/subscription_choice_screen.dart), [progressive_upgrade_modal.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/modules/payments/progressive_upgrade_modal.dart), [bac_blanc_service.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/modules/bac_blanc/bac_blanc_service.dart)
- [academic_progression.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/core/models/academic_progression.dart), [foyer_models.dart](file:///c:/Users/NVT/Documents/Codex/2026-07-27/b/work/philopocket-render/philo_pocket/lib/core/models/foyer_models.dart)
