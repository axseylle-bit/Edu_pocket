-- ==============================================================================
-- CAMPUS STATE JSONB MIGRATION (2026-12-13)
-- Persiste l'historique complet de progression Campus (dailyLogs, dailyQuizCounts,
-- validatedTrimesters, currentTrimesterProgress) sur public.profils_eleves
-- afin de préserver les badges Bronze/Argent/Or/Émeraude lors d'un changement d'appareil.
-- ==============================================================================

ALTER TABLE public.profils_eleves
    ADD COLUMN IF NOT EXISTS campus_state JSONB NOT NULL DEFAULT '{}'::jsonb;
