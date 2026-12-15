-- ==============================================================================
-- CAMPUS PROGRESSION MIGRATION (2026-12-13)
-- Ajoute les colonnes optionnelles de progression du Campus sur profils_eleves :
--   - pavillon_campus    : 'standard' | 'medium' | 'prestige'
--   - trimestres_valides : 0..3
-- Script idempotent sûr à exécuter plusieurs fois dans le SQL Editor Supabase.
-- ==============================================================================

ALTER TABLE public.profils_eleves
    ADD COLUMN IF NOT EXISTS pavillon_campus TEXT NOT NULL DEFAULT 'standard',
    ADD COLUMN IF NOT EXISTS trimestres_valides INTEGER NOT NULL DEFAULT 0;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'profils_eleves_pavillon_campus_check'
          AND conrelid = 'public.profils_eleves'::regclass
    ) THEN
        ALTER TABLE public.profils_eleves
            ADD CONSTRAINT profils_eleves_pavillon_campus_check
            CHECK (pavillon_campus IN ('standard', 'medium', 'prestige'));
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'profils_eleves_trimestres_valides_check'
          AND conrelid = 'public.profils_eleves'::regclass
    ) THEN
        ALTER TABLE public.profils_eleves
            ADD CONSTRAINT profils_eleves_trimestres_valides_check
            CHECK (trimestres_valides >= 0 AND trimestres_valides <= 3);
    END IF;
END $$;
