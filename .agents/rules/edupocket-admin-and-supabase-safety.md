---
description: Garde-fous de fiabilité et UX sécurisée pour e_edu_admin, edupocket_parent et les migrations SQL Supabase (zéro erreur silencieuse, sélection/suppression max 5, SQL défensif, format de code parent-élève).
---

# Garde-fous Admin, Parent & Supabase (EduPocket)

Appliquer ces règles pour toute modification de `e_edu_admin/`, `edupocket_parent/` ou `philo_pocket/supabase/migrations/` :

1. **Zéro `catch (_)` muet sur les écrans admin (`e_edu_admin`)** :
   - Toujours afficher un bandeau d'erreur explicite si une requête échoue, et un libellé clair lorsque la réponse est vide (ex. `Aucun enfant lié` au lieu de `—`).
   - Garder à l'esprit qu'une politique RLS `SELECT` absente renvoie `[]` sans exception : pour les vues globales admin, privilégier une RPC `SECURITY DEFINER` protégée par `public.is_edupocket_admin()`.

2. **SQL défensif et idempotent** :
   - Avant d'écrire une RPC ou une vue, vérifier les colonnes réelles dans les migrations existantes (`utilisateurs` utilise notamment `nom`, sans colonne `prenom` garantie).
   - Lire les champs optionnels ou susceptibles de varier entre environnements via `to_jsonb(t) ->> 'colonne'` pour éviter tout échec `column does not exist`.

3. **Parité de saisie du code d'invitation parent ↔ élève** :
   - Normaliser les espaces et tirets (majuscules, retrait des `-` et espaces) avant validation d'un code d'invitation, aussi bien côté Flutter que dans la RPC SQL `lier_parent_eleve`.
   - Aligner les exemples affichés dans l'interface (`ex. 7KJ9XP`) sur le format réellement généré.

4. **Standard de sélection et suppression sécurisée dans `e_edu_admin`** :
   - **Zéro poubelle par ligne et zéro case à cocher à gauche** : ne jamais placer d'icône de suppression sur chaque ligne ni de `Checkbox` en colonne de gauche (sur un `DataTable`, toujours mettre `showCheckboxColumn: false`). La sélection se fait par **clic en surbrillance** sur la ligne ou la carte (les comptes admins restent verrouillés avec cadenas et non sélectionnables).
   - **Zéro « Tout cocher » / « Tout supprimer »** : ne jamais proposer de sélection globale ; afficher uniquement un lien `Annuler sélection` lorsqu'au moins 1 élément est sélectionné.
   - **Limite stricte de 5 éléments par lot (`kMaxAdminBulkDelete = 5`)** : bloquer toute 6e sélection avec `showAdminSelectionLimitSnackBar(context)` et garder le blocage défensif dans `showAdminDoubleDeleteDialog`.
   - **Bouton masqué + double confirmation obligatoire** : cacher complètement le bouton `Supprimer (N/5)` tant qu'aucun élément n'est sélectionné, et toujours passer par `showAdminDoubleDeleteDialog` (Étape 1/2 récapitulatif + Étape 2/2 case + saisie exacte de `SUPPRIMER`).
   - **Cycle de vie sûr dans les dialogues animés** : tout `TextEditingController` utilisé dans une boîte de dialogue doit être créé et libéré (`dispose()`) dans un `StatefulWidget` dédié à ce dialogue.
