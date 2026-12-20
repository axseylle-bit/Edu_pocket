-- ==============================================================================
-- FOYER D'ENTRAIDE — MESSAGES COURTS MODÉRÉS (2026-12-18)
-- 1. Ajoute custom_text (140 caractères max) sur public.foyer_messages.
-- 2. Ajoute une modération serveur stricte (_foyer_valider_message_court) :
--    - Longueur : 3 à 140 caractères
--    - Zéro injure / insulte / harcèlement
--    - Zéro numéro de téléphone / réseau social / lien / email / donnée perso
--    - Thématique scolaire (cours, notes/moyennes, avancées appli, entraide)
-- 3. Met à jour envoyer_message_foyer pour accepter 'progress_grade' et 'custom_short'.
-- ==============================================================================

ALTER TABLE public.foyer_messages
    ADD COLUMN IF NOT EXISTS custom_text TEXT;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'foyer_messages_custom_text_len_check'
          AND conrelid = 'public.foyer_messages'::regclass
    ) THEN
        ALTER TABLE public.foyer_messages
            ADD CONSTRAINT foyer_messages_custom_text_len_check
            CHECK (custom_text IS NULL OR char_length(custom_text) <= 140);
    END IF;
END $$;

CREATE OR REPLACE FUNCTION public._foyer_valider_message_court(
    p_raw TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_clean TEXT;
    v_norm TEXT;
    v_leet TEXT;
    v_phone_match TEXT[];
    v_digits TEXT;
BEGIN
    v_clean := TRIM(regexp_replace(COALESCE(p_raw, ''), '\s+', ' ', 'g'));

    IF char_length(v_clean) < 3 THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Écris un message court d''au moins 3 caractères.'
        );
    END IF;

    IF char_length(v_clean) > 140 THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Message trop long (140 caractères maximum).'
        );
    END IF;

    -- Normalisation sans accents en minuscules
    v_norm := translate(
        LOWER(v_clean),
        'àáâäãåçèéêëìíîïñòóôöõùúûüýÿ',
        'aaaaaaceeeeiiiinooooouuuuyy'
    );
    v_norm := replace(replace(v_norm, 'œ', 'oe'), 'æ', 'ae');

    -- Normalisation anti-contournement (leetspeak + lettres répétées)
    v_leet := translate(v_norm, '013457@$', 'oieastas');
    v_leet := regexp_replace(v_leet, '([a-z])\1{2,}', '\1', 'g');

    -- 1. Interdiction des injures / insultes / harcèlement
    IF v_norm ~ '\m(con|cons|conne|connes|connard|connards|connasse|connasses|salope|salopes|salopard|pute|putes|putain|putains|merde|merdes|merdique|encule|encules|enculee|enculer|fdp|ntm|nique|niques|niquer|batard|batards|batar|enfoire|enfoires|abruti|abrutis|cretin|cretins|debile|debiles|idiot|idiots|idiote|imbecile|imbeciles|tg|ftg|gueule|suce|bite|bites|couille|couilles|chier|bouffon|bouffons|clochard|clochards|boloss|tocard|tocards|pd|pds|tapette|tapettes|negro|negros|bougnoule|creve|crever|suicide|bordel|salaud|salauds|ordure|ordures|dechet|dechets|minable|minables|nullard|nullards|couillon|couillons|foutre|emmerde|emmerder|garce|petasse|pouffiasse|cul)\M'
       OR v_leet ~ '\m(con|cons|conne|connard|connasse|salope|pute|putain|merde|encule|fdp|ntm|nique|batard|enfoire|abruti|cretin|debile|idiot|imbecile|tg|ftg|gueule|suce|bite|couille|chier|bouffon|clochard|boloss|tocard|tapette|negro|bougnoule|suicide|salaud|ordure|couillon|foutre|petasse)\M'
       OR v_norm ~ '\m(ta\s+gueule|ferme\s+ta\s+gueule|ferme\s+la|va\s+te\s+faire|fils\s+de\s+pute|nique\s+ta|ta\s+mere|tue\s+toi|sale\s+race|nul\s+a\s+chier)\M'
    THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Les injures et propos irrespectueux sont interdits au Foyer.'
        );
    END IF;

    -- 2. Interdiction des numéros de téléphone et réseaux sociaux
    IF v_clean ~ '(\+?241[\s.\-]*\d{6,8}|\m0[67]\d[\s.\-]?\d{2}[\s.\-]?\d{2}[\s.\-]?\d{2}\M)' THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Interdit de partager un numéro de téléphone ou un réseau social.'
        );
    END IF;

    FOR v_phone_match IN
        SELECT regexp_matches(v_clean, '\+?\d[\d\s.\-()/]{5,}\d', 'g')
    LOOP
        v_digits := regexp_replace(v_phone_match[1], '\D', '', 'g');
        IF char_length(v_digits) >= 7 THEN
            RETURN jsonb_build_object(
                'allowed', false,
                'message', 'Interdit de partager un numéro de téléphone ou un réseau social.'
            );
        END IF;
    END LOOP;

    IF v_norm ~ '\m(mon\s+num(ero)?|mon\s+tel(ephone)?|numero\s+de\s+tel(ephone)?|appelle[\s\-]?moi|contacte[\s\-]?moi|en\s+prive|dm\s+moi|pv\s+moi|viens\s+pv|viens\s+dm|whatsapp|watsapp|whatsap|wsp|telegram|snapchat|mon\s+snap|instagram|mon\s+insta|tiktok|mon\s+tiktok|facebook|mon\s+fb|messenger)\M' THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Interdit de partager un numéro de téléphone ou un réseau social.'
        );
    END IF;

    -- 3. Interdiction des emails, liens, handles et données personnelles
    IF v_clean ~* '[a-z0-9._%+\-]+@[a-z0-9.\-]+\.[a-z]{2,}'
       OR v_clean ~* '(https?://|www\.|\mwa\.me\M|\mt\.me\M|\m[a-z0-9\-]+\.(com|fr|ga|net|org|io|me|ly)\M)'
       OR v_clean ~* '(^|\s)@[a-z0-9_.]{2,}'
       OR replace(replace(v_norm, '''', ' '), '’', ' ') ~ '\m(j\s*habite|mon\s+adresse|mon\s+quartier|ma\s+rue|mon\s+nom\s+complet|mon\s+nom\s+de\s+famille|mon\s+vrai\s+nom|mon\s+lycee\s+c\s*est|mon\s+college\s+c\s*est|mon\s+ecole\s+c\s*est|je\s+suis\s+au\s+lycee|je\s+suis\s+au\s+college)\M'
    THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Protège ta vie privée : aucun email, lien, adresse ou établissement.'
        );
    END IF;

    -- 4. Cadre thématique : cours, notes/moyennes, progrès appli, anecdotes scolaires, entraide
    IF NOT (
        v_clean ~ '\m\d{1,2}([.,]\d{1,2})?\s*/\s*(10|20|100)\M'
        OR v_clean ~ '\m\d{1,3}\s*%'
        OR v_norm ~ '\m(bonjour|bonsoir|salut|coucou|bienvenue|bravo|felicitations|felicitation|courage|force|chapeau|merci|entraide|ensemble|emulation|fier|fiere|reussi|reussir|reussite|objectif|objectifs|super|genial|camarade|camarades|equipe|moyenne|moyennes|note|notes|bulletin|trimestre|mention|major|premier|premiere|classement|score|scores|point|points|devoir|devoirs|interro|interrogation|compo|composition|examen|examens|bac|bepc|epreuve|sujet|sujets|appli|application|philopocket|aleckse|foyer|table|province|provinces|campus|pavillon|jauge|badge|badges|bronze|argent|or|rituel|synthese|quiz|qcm|tache|taches|valide|validee|valider|progres|progression|progresse|progresser|avance|avancee|avancer|niveau|rang|elitis|primus|survivor|warrior|cor|confo|neo|bibliotheque|lecture|streak|flamme|serie|defi|challenge|record|palier|etape|rythme|regularite|effort|efforts|motivation|motive|motivee|termine|terminee|fini|finie|boucle|bouclee|victoire|fierte|champion|championne|bosseur|bosseuse|anecdote|anecdotes|cahier|cahiers|stylo|crayon|fiche|fiches|copie|copies|brouillon|feuille|feuilles|tableau|salle|banc|recre|recreation|sonnerie|oral|expose|controle|controles|correction|corrige|corrigee|memoire|retenu|retenir|compris|comprendre|astuce|astuces|conseil|conseils|aide|aider|question|questions|reponse|reponses|erreur|erreurs|piege|drole|marrant|rire|souvenir|reve|pause|chrono|stress|stresse|ouf|enfin|incroyable|surprise|oublie|oubliee|concentration|concentre|retard|cours|chapitre|chapitres|notion|notions|lecon|lecons|exercice|exercices|revision|revisions|reviser|revise|etude|etudes|etudier|apprendre|appris|travail|travailler|travaille|bosser|bosse|classe|lycee|college|ecole|prof|professeur|philo|philosophie|dissert|dissertation|commentaire|explication|methode|methodo|methodologie|plan|problematique|these|antithese|argument|arguments|citation|citations|auteur|auteurs|texte|textes|livre|livres|math|maths|mathematiques|francais|histoire|geo|geographie|svt|physique|chimie|anglais|espagnol|allemand|economie|eco|platon|aristote|socrate|descartes|kant|freud|nietzsche|sartre|rousseau|spinoza|hegel|marx|pascal|epicure|epictete|bachelard|popper|hountondji|obenga|diop|towa|mbembe|conscience|inconscient|liberte|verite|raison|science|etat|justice|art|culture|nature|technique|bonheur|autrui|temps|langage|religion|foi|dieu|morale|politique|droit|logique|democratie|ecologie|dignite|coutume|sacre|experience|theorie|corps|ame|existence|passion|desir)\M'
    ) THEN
        RETURN jsonb_build_object(
            'allowed', false,
            'message', 'Reste dans le thème : cours, notes, progression, anecdotes scolaires ou encouragements.'
        );
    END IF;

    RETURN jsonb_build_object(
        'allowed', true,
        'sanitized', v_clean
    );
END;
$$;

REVOKE ALL ON FUNCTION public._foyer_valider_message_court(TEXT) FROM PUBLIC;

-- Remplace proprement l'ancienne signature 5 paramètres par la signature 6 paramètres rétrocompatible
DROP FUNCTION IF EXISTS public.envoyer_message_foyer(UUID, TEXT, TEXT, TEXT, BOOLEAN);

CREATE OR REPLACE FUNCTION public.envoyer_message_foyer(
    p_table_id UUID,
    p_template_id TEXT,
    p_notion_label TEXT DEFAULT NULL,
    p_daily_progress_tag TEXT DEFAULT NULL,
    p_preview BOOLEAN DEFAULT FALSE,
    p_custom_text TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_cycle TEXT;
    v_prenom TEXT;
    v_province TEXT;
    v_last_sent TIMESTAMPTZ;
    v_msg_id UUID;
    v_mod JSONB;
    v_sanitized_custom TEXT := NULL;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Authentification requise.');
    END IF;

    IF p_template_id NOT IN (
        'greet_hello',
        'greet_team',
        'chapter_today',
        'chapter_quiz',
        'progress_share',
        'progress_bronze',
        'progress_grade',
        'support_courage',
        'support_evening',
        'custom_short'
    ) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Modèle de message non autorisé.');
    END IF;

    IF p_template_id = 'custom_short' THEN
        v_mod := public._foyer_valider_message_court(p_custom_text);
        IF COALESCE((v_mod ->> 'allowed')::BOOLEAN, FALSE) = FALSE THEN
            RETURN jsonb_build_object(
                'success', false,
                'message', COALESCE(v_mod ->> 'message', 'Message refusé par la modération.')
            );
        END IF;
        v_sanitized_custom := v_mod ->> 'sanitized';
    END IF;

    SELECT ft.cycle, fp.prenom_public, fp.province
    INTO v_cycle, v_prenom, v_province
    FROM public.foyer_participants fp
    JOIN public.foyer_tables ft ON ft.id = fp.table_id
    WHERE fp.table_id = p_table_id
      AND fp.utilisateur_id = v_user_id;

    IF v_cycle IS NULL THEN
        RETURN jsonb_build_object('success', false, 'message', 'Rejoignez d''abord une table du Foyer.');
    END IF;

    IF NOT public._foyer_slot_allowed(v_cycle, p_preview) THEN
        RETURN jsonb_build_object('success', false, 'message', 'Créneau du Foyer terminé.');
    END IF;

    SELECT MAX(created_at)
    INTO v_last_sent
    FROM public.foyer_messages
    WHERE table_id = p_table_id
      AND utilisateur_id = v_user_id;

    IF v_last_sent IS NOT NULL AND (NOW() - v_last_sent) < INTERVAL '5 seconds' THEN
        RETURN jsonb_build_object('success', false, 'message', 'Patientez 5 secondes entre deux messages.');
    END IF;

    INSERT INTO public.foyer_messages (
        table_id,
        utilisateur_id,
        prenom_public,
        province,
        template_id,
        custom_text,
        notion_label,
        daily_progress_tag
    )
    VALUES (
        p_table_id,
        v_user_id,
        v_prenom,
        v_province,
        p_template_id,
        v_sanitized_custom,
        LEFT(NULLIF(TRIM(COALESCE(p_notion_label, '')), ''), 90),
        LEFT(NULLIF(TRIM(COALESCE(p_daily_progress_tag, '')), ''), 40)
    )
    RETURNING id INTO v_msg_id;

    RETURN jsonb_build_object('success', true, 'id', v_msg_id);
END;
$$;

GRANT EXECUTE ON FUNCTION public.envoyer_message_foyer(UUID, TEXT, TEXT, TEXT, BOOLEAN, TEXT) TO authenticated;
