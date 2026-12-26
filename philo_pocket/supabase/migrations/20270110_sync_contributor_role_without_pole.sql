-- ==============================================================================
-- 20270110 — Resynchronisation des comptes Enseignants Contributeurs sans pôle
-- ------------------------------------------------------------------------------
-- Corrige tout compte non-admin qui a le rôle `dpf_director` ou `dpf_deputy`
-- dans `public.utilisateurs` alors qu'il ne dirige aucun pôle actif dans
-- `contrib_poles` ni `contrib_pole_deputies`, mais dispose d'une carte active
-- dans `contrib_members` (ex. ancien compte de test basculé en Contributeur).
-- Script 100 % idempotent.
-- ==============================================================================

UPDATE public.utilisateurs u
   SET role = 'contributor'
 WHERE u.role IN ('dpf_director', 'dpf_deputy')
   AND coalesce(u.is_admin, false) = false
   AND NOT EXISTS (
       SELECT 1
         FROM public.contrib_poles p
        WHERE p.dpf_user_id = u.id
          AND p.is_active = true
   )
   AND NOT EXISTS (
       SELECT 1
         FROM public.contrib_pole_deputies d
        WHERE d.user_id = u.id
          AND d.is_active = true
   )
   AND EXISTS (
       SELECT 1
         FROM public.contrib_members m
        WHERE m.user_id = u.id
          AND m.status = 'ACTIVE'
   );
