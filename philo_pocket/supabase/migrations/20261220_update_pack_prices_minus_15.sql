-- ==============================================================================
-- 20261220 — Alignement des packs longue durée (Option A : tarif Confort × durée − 15 %)
-- ------------------------------------------------------------------------------
-- Général Confort (5 000 F/mois) :
--   - Trimestre (3 mois) : 15 000 F − 15 % = 12 750 FCFA
--   - Annuel (9 mois)    : 45 000 F − 15 % = 38 250 FCFA
-- Technique Confort (6 000 F/mois) :
--   - Trimestre (3 mois) : 18 000 F − 15 % = 15 300 FCFA
--   - Annuel (9 mois)    : 54 000 F − 15 % = 45 900 FCFA
-- ==============================================================================

INSERT INTO public.app_settings (key, value, description)
VALUES
  ('PACK_GENERAL_TRIMESTRE_PRICE_FCFA', '12750', 'Pack Trimestre Général Confort : 5 000 × 3 − 15 % (au lieu de 15 000 FCFA)'),
  ('PACK_GENERAL_ANNUEL_PRICE_FCFA',    '38250', 'Pack Annuel Général Confort 9 mois : 5 000 × 9 − 15 % (au lieu de 45 000 FCFA)'),
  ('PACK_TECH_TRIMESTRE_PRICE_FCFA',    '15300', 'Pack Trimestre Technique Confort : 6 000 × 3 − 15 % (au lieu de 18 000 FCFA)'),
  ('PACK_TECH_ANNUEL_PRICE_FCFA',       '45900', 'Pack Annuel Technique Confort 9 mois : 6 000 × 9 − 15 % (au lieu de 54 000 FCFA)')
ON CONFLICT (key) DO UPDATE
SET value = EXCLUDED.value,
    description = EXCLUDED.description,
    updated_at = timezone('utc', now());
