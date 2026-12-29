---
description: Gouvernance officielle EduPocket (organigramme DPF/DPFA/IP, enveloppe 40 %) et garde-fous techniques du Mode Supervision Aleckse (RBAC, priorité DB + repli assets, préservation LaTeX).
---

# Gouvernance DPF / IP & Mode Supervision Aleckse (EduPocket)

Appliquer ces règles pour toute évolution touchant l'organigramme, les espaces DPF / Contributeurs / IP, le lecteur de cours (`CourseViewerScreen` / `CourseCacheService`) ou l'édition assistée par Aleckse (`lib/modules/course_supervision/`, `chat-gemini`) :

1. **Organigramme & Enveloppe Pédagogique (40 %)** :
   - Hiérarchie officielle : **Direction / Fondatrice** (60 % des recettes nettes conservées par EduPocket) → **Noyau dur décisionnel** (Comité Éditorial & Scientifique + **DPF Principaux**, matricule obligatoire) → **Pilotage opérationnel** (**DPF Adjoints / DPFA**, sans matricule, + pôles annexés à enveloppe propre) → **Enseignants Contributeurs** ; pilier séparé **Formation Continue (IP)** réservé aux Inspecteurs Pédagogiques.
   - Répartition de l'Enveloppe Pédagogique d'un pôle (40 % des recettes nettes du pôle) : **35 %** DPF Principal, **30 %** DPF Adjoint, **35 %** Pool des Enseignants Contributeurs (5 % à 25 % selon cours validés).

2. **Correspondance RBAC stricte (zéro rôle doublon)** :
   - Toujours mapper les rôles métier de supervision sur les rôles techniques existants : `ip_inspector` → **IP**, `dpf_director` → **DPF principal**, `dpf_deputy` → **DPFA**, `is_edupocket_admin` / `hasFullAccess` → **Admin**.
   - Masquer intégralement le « Mode Supervision Aleckse » pour `eleve`, `contributor`, `ip_learner`, `parent`, visiteur non connecté, ainsi qu'en mode aperçu élève (`isPreviewingStudentTier`).
   - Droits différenciés : seuls **Admin**, **IP** et **DPF principal** peuvent valider/publier directement en `valide` (`validate_course_content`) et restaurer une version antérieure (`restore_course_version`) ; un **DPFA** enregistre toujours ses corrections en `en_attente_validation`.

3. **Stockage hybride des cours & édition chirurgicale versionnée** :
   - Lire en priorité `public.course_contents` (avec cache local hors-ligne) et conserver systématiquement le fichier embarqué `assets/.../*.md` (`rootBundle`) en secours automatique (hors-ligne et `flutter test`).
   - Appliquer uniquement des remplacements ciblés **Avant / Après** validés par le superviseur (`apply_course_edit`), sans jamais réécrire tout le cours en aveugle, en historisant chaque version dans `public.course_content_versions` et chaque bilan dans `public.course_reports`.

4. **Bouclier LaTeX obligatoire dans `chat-gemini` (`supervisionMode: true`)** :
   - L'Edge Function `chat-gemini` convertit par défaut le LaTeX en Unicode élève (`formatReadableMath` transforme `$\overrightarrow{AB}$` en `vecteur AB`) et limite `systemInstruction` à 16 000 caractères.
   - Pour toute requête d'édition de cours en Mode Supervision, passer `supervisionMode: true` (vérifié côté serveur via `course_supervision_role()`) afin de désactiver `formatReadableMath` et préserver au caractère près le Markdown et les formules LaTeX `$...$`.
