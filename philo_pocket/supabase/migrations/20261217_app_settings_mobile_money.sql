-- ==============================================================================
-- 20261217 — Paramétrage centralisé Mobile Money & Tarifs (`public.app_settings`)
-- ------------------------------------------------------------------------------
-- Stocke les numéros Airtel Money/ & Moov Money ainsi que les tarifs mensuels
-- officiels dans une table unique lue dynamiquement par EduPocket / PhiloPocket.
-- Lecture autorisée à tous (anon + authenticated), écriture réservée Super Admin.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.app_settings (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public reads app_settings" ON public.app_settings;
CREATE POLICY "Public reads app_settings"
    ON public.app_settings
    FOR SELECT
    TO anon, authenticated
    USING (true);

DROP POLICY IF EXISTS "Admin manages app_settings" ON public.app_settings;
CREATE POLICY "Admin manages app_settings"
    ON public.app_settings
    FOR ALL
    TO authenticated
    USING (public.is_edupocket_admin())
    WITH CHECK (public.is_edupocket_admin());

INSERT INTO public.app_settings (key, value, description)
VALUES
    ('AIRTEL_MONEY_NUMBER', '077 14 19 12', 'Numéro officiel Airtel Money EduPocket / PhiloPocket'),
    ('MOOV_MONEY_NUMBER', '066 61 53 99', 'Numéro officiel Moov Money EduPocket / PhiloPocket'),
    ('PLATON_PRICE_FCFA', '2500', 'Tarif mensuel officiel du palier Platon (Essentiel) en FCFA'),
    ('ARISTOTE_PRICE_FCFA', '5000', 'Tarif mensuel officiel du palier Aristote (Confort) en FCFA')
ON CONFLICT (key) DO UPDATE
SET value = EXCLUDED.value,
    description = EXCLUDED.description,
    updated_at = timezone('utc', now());
