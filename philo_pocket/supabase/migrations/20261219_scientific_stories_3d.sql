-- ==============================================================================
-- 20261219 — Module « Origine des grandes inventions » (Pôle Scientifique)
-- ------------------------------------------------------------------------------
-- Table dédiée aux anecdotes et scènes 3D éducatives (Maths, Physique-Chimie, SVT)
-- alignées sur la progression officielle IPN Gabon (6ème à Terminale).
-- Script 100 % idempotent : peut être exécuté plusieurs fois sans erreur.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.scientific_stories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    scientist TEXT NOT NULL,
    date_label TEXT NOT NULL,
    subject TEXT NOT NULL CHECK (subject IN ('maths', 'physique_chimie', 'svt')),
    ipn_levels TEXT[] NOT NULL DEFAULT ARRAY['6ème', '3ème', 'Tle']::TEXT[],
    scene_type TEXT NOT NULL CHECK (
        scene_type IN (
            'fleming_petri',
            'meningitis_vaccine',
            'curie_radium',
            'newton_gravity',
            'archimedes_buoyancy',
            'archimedes_lever'
        )
    ),
    anecdote TEXT NOT NULL,
    curriculum_link TEXT NOT NULL,
    model_url TEXT,
    thumbnail_key TEXT NOT NULL,
    hotspots JSONB NOT NULL DEFAULT '[]'::JSONB,
    aleckse_prompt TEXT NOT NULL,
    is_published BOOLEAN NOT NULL DEFAULT true,
    sort_order INTEGER NOT NULL DEFAULT 0 CHECK (sort_order >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

COMMENT ON TABLE public.scientific_stories IS
    'Fiches narratives et métadonnées de scènes 3D pour le module Origine des grandes inventions du Pôle Scientifique EduPocket.';

COMMENT ON COLUMN public.scientific_stories.hotspots IS
    'Tableau JSON de points d''intérêt cliquables : [{id, label, description, x, y, z}].';

-- Index partiel pour filtrage rapide par matière et ordre d'affichage côté app
CREATE INDEX IF NOT EXISTS idx_scientific_stories_published_subject_order
    ON public.scientific_stories (subject, sort_order)
    WHERE is_published = true;

-- Trigger de mise à jour automatique de updated_at
CREATE OR REPLACE FUNCTION public.set_scientific_stories_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    NEW.updated_at = timezone('utc', now());
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_scientific_stories_updated_at ON public.scientific_stories;
CREATE TRIGGER trg_scientific_stories_updated_at
    BEFORE UPDATE ON public.scientific_stories
    FOR EACH ROW
    EXECUTE FUNCTION public.set_scientific_stories_updated_at();

-- Row Level Security (RLS)
ALTER TABLE public.scientific_stories ENABLE ROW LEVEL SECURITY;

-- Lecture publique uniquement pour les fiches publiées ; les admins voient aussi les brouillons.
DROP POLICY IF EXISTS "scientific_stories_select_policy" ON public.scientific_stories;
CREATE POLICY "scientific_stories_select_policy"
    ON public.scientific_stories
    FOR SELECT
    TO anon, authenticated
    USING (
        is_published = true
        OR (SELECT public.is_edupocket_admin())
    );

-- Écriture réservée exclusivement aux administrateurs EduPocket
DROP POLICY IF EXISTS "scientific_stories_admin_insert" ON public.scientific_stories;
CREATE POLICY "scientific_stories_admin_insert"
    ON public.scientific_stories
    FOR INSERT
    TO authenticated
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "scientific_stories_admin_update" ON public.scientific_stories;
CREATE POLICY "scientific_stories_admin_update"
    ON public.scientific_stories
    FOR UPDATE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "scientific_stories_admin_delete" ON public.scientific_stories;
CREATE POLICY "scientific_stories_admin_delete"
    ON public.scientific_stories
    FOR DELETE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()));

-- ==============================================================================
-- Données initiales obligatoires (6 grandes inventions / découvertes)
-- ==============================================================================
INSERT INTO public.scientific_stories (
    slug,
    title,
    scientist,
    date_label,
    subject,
    ipn_levels,
    scene_type,
    anecdote,
    curriculum_link,
    model_url,
    thumbnail_key,
    hotspots,
    aleckse_prompt,
    is_published,
    sort_order
)
VALUES
(
    'penicilline-fleming',
    'La découverte de la pénicilline',
    'Alexander Fleming',
    'Septembre 1928',
    'svt',
    ARRAY['5ème', '3ème', '1ère D', 'Tle D'],
    'fleming_petri',
    'En rentrant de vacances à l''hôpital Saint Mary de Londres, Alexander Fleming remarque qu''une boîte de Petri laissée près d''une fenêtre ouverte a été contaminée par une moisissure bleu-vert : le Penicillium notatum. Au lieu de la jeter, il observe un phénomène surprenant : tout autour de la moisissure, un cercle vide montre que les bactéries staphylocoques ont été détruites. Cette observation attentive a fait naître les antibiotiques et sauvé des millions de vies.',
    'En SVT, cette découverte illustre l''étude des micro-organismes, la distinction entre bactéries et champignons microscopiques, ainsi que le principe d''action des antibiotiques dans la lutte contre les infections bactériennes et la prévention de l''antibiorésistance.',
    NULL,
    'fleming_petri',
    '[
      {"id": "mold", "label": "Moisissure Penicillium", "description": "Champignon microscopique libérant naturellement une substance antibactérienne : la pénicilline.", "x": -0.22, "y": 0.16, "z": 0.15},
      {"id": "halo", "label": "Zone d''inhibition", "description": "Cercle clair sans bactéries : la pénicilline diffuse dans la gélose et bloque la multiplication des staphylocoques.", "x": 0.02, "y": 0.14, "z": 0.02},
      {"id": "bacteria", "label": "Colonies bactériennes", "description": "Staphylocoques dorés cultivés sur la gélose nutritive. Ils survivent loin de la zone atteinte par l''antibiotique.", "x": 0.48, "y": 0.12, "z": -0.22}
    ]'::JSONB,
    'Comment la pénicilline découverte par Alexander Fleming détruit-elle les bactéries, et pourquoi ne fonctionne-t-elle pas contre les virus ?',
    true,
    1
),
(
    'histoire-meningite',
    'La méningite : du mystère au vaccin',
    'Gaspard Vieusseux & Anton Weichselbaum',
    '1805 – 1887 – XXe siècle',
    'svt',
    ARRAY['4ème', '3ème', '1ère D', 'Tle D'],
    'meningitis_vaccine',
    'En 1805, le médecin suisse Gaspard Vieusseux décrit pour la première fois une fièvre foudroyante frappant le cerveau et la moelle épinière. Mais ce n''est qu''en 1887 qu''Anton Weichselbaum identifie au microscope le principal coupable : une bactérie en forme de grain de café, le méningocoque. Au XXe siècle, les chercheurs comprennent comment stimuler nos défenses naturelles grâce aux vaccins conjugués, devenus vitaux dans la ceinture africaine de la méningite.',
    'En SVT, ce thème relie l''anatomie du système nerveux protégé par les méninges, l''action des agents pathogènes bactériens ou viraux et le fonctionnement de la mémoire immunitaire lors de la vaccination préventive.',
    NULL,
    'meningitis_vaccine',
    '[
      {"id": "pathogen", "label": "Méningocoque", "description": "Bactérie responsable de nombreuses méningites graves. Elle se transmet par gouttelettes respiratoires.", "x": -0.45, "y": 0.18, "z": 0.18},
      {"id": "meninges", "label": "Barrière des méninges", "description": "Trois membranes protectrices entourant le cerveau et la moelle épinière. Leur inflammation définit la méningite.", "x": 0.0, "y": -0.05, "z": 0.0},
      {"id": "shield", "label": "Anticorps & vaccin", "description": "La vaccination entraîne le système immunitaire à reconnaître la capsule de la bactérie avant toute infection.", "x": 0.42, "y": 0.25, "z": -0.10}
    ]'::JSONB,
    'Explique-moi ce que sont les méninges, comment le méningocoque provoque la méningite et comment le vaccin protège durablement l''organisme.',
    true,
    2
),
(
    'radioactivite-marie-curie',
    'Marie Curie et la radioactivité',
    'Marie Skłodowska-Curie & Pierre Curie',
    '1898',
    'physique_chimie',
    ARRAY['3ème', '2nde S', '1ère D', 'Tle C', 'Tle D'],
    'curie_radium',
    'Dans un hangar humide de Paris, Marie et Pierre Curie broient et traitent chimiquement des tonnes de pechblende, un minerai noir d''uranium. À force de persévérance, ils remarquent que le minerai émet davantage de rayonnement que l''uranium pur. En 1898, ils isolent deux nouveaux éléments chimiques : le polonium puis le radium, dont les fioles brillent faiblement dans l''obscurité. Marie Curie forge le mot « radioactivité » et reçoit deux prix Nobel en physique puis en chimie.',
    'En Physique-Chimie, cette découverte fonde l''étude du noyau atomique, des isotopes instables, des rayonnements ionisants et de la demi-vie, ainsi que leurs applications médicales en radiothérapie et les règles de radioprotection.',
    NULL,
    'curie_radium',
    '[
      {"id": "radium", "label": "Fiole de radium", "description": "Élément radioactif isolé par Marie et Pierre Curie en 1898, célèbre pour sa luminescence bleutée.", "x": -0.12, "y": 0.30, "z": 0.06},
      {"id": "polonium", "label": "Échantillon de polonium", "description": "Premier élément découvert par le couple Curie, nommé ainsi en hommage à la Pologne natale de Marie.", "x": 0.34, "y": 0.20, "z": -0.12},
      {"id": "ore", "label": "Minerai de pechblende", "description": "Roche riche en uranium dont l''activité électrique exceptionnelle a révélé l''existence d''éléments inconnus.", "x": -0.45, "y": 0.08, "z": 0.14}
    ]'::JSONB,
    'Qu''est-ce que la radioactivité découverte par Marie Curie, quelle est la différence entre un atome stable et un isotope radioactif, et à quoi sert-elle en médecine ?',
    true,
    3
),
(
    'gravite-isaac-newton',
    'Newton et la gravité universelle',
    'Isaac Newton',
    '1666 – 1687',
    'physique_chimie',
    ARRAY['4ème', '3ème', '2nde S', '1ère D', 'Tle C', 'Tle D'],
    'newton_gravity',
    'En 1666, alors qu''il se réfugie dans la ferme familiale de Woolsthorpe pour fuir la peste, le jeune Isaac Newton observe une pomme tomber droit vers le sol. Il se pose alors une question géniale : pourquoi la pomme tombe-t-elle alors que la Lune semble rester suspendue dans le ciel ? Il comprend que la même force d''attraction universelle agit sur la pomme et sur la Lune, laquelle tombe en permanence autour de la Terre sans jamais la heurter.',
    'En Physique-Chimie, la loi de gravitation universelle relie la masse des corps et la distance qui les sépare (F = G × m₁ × m₂ / d²). Elle permet de comprendre la différence entre le poids et la masse ainsi que le mouvement des planètes et satellites.',
    NULL,
    'newton_gravity',
    '[
      {"id": "apple", "label": "Pomme en chute libre", "description": "Soumise au poids dirigé vers le centre de la Terre, elle accélère verticalement dès qu''elle se détache.", "x": -0.22, "y": 0.42, "z": 0.10},
      {"id": "earth", "label": "Terre et champ gravitationnel", "description": "Sa grande masse attire la pomme au sol et retient la Lune sur une orbite courbe presque circulaire.", "x": 0.28, "y": 0.08, "z": -0.08},
      {"id": "moon", "label": "Orbite de la Lune", "description": "Sa vitesse tangentielle combinée à l''attraction terrestre crée un mouvement orbital continu.", "x": 0.56, "y": 0.36, "z": -0.22}
    ]'::JSONB,
    'Peux-tu m''expliquer simplement la loi de la gravitation universelle de Newton et la différence entre le poids d''un objet et sa masse ?',
    true,
    4
),
(
    'poussee-archimede',
    'La poussée d''Archimède',
    'Archimède de Syracuse',
    'Vers 250 av. J.-C.',
    'physique_chimie',
    ARRAY['5ème', '4ème', '3ème', '2nde S'],
    'archimedes_buoyancy',
    'Le roi Hiéron II de Syracuse demande à Archimède de vérifier si l''orfèvre a remplacé une partie de l''or de sa couronne par de l''argent, sans l''abîmer. En entrant dans son bain public, Archimède remarque que l''eau déborde en fonction du volume de son corps immergé. Il bondit en criant « Eurêka ! » : en plongeant la couronne et un lingot d''or pur de même masse dans l''eau, celle qui déplace le plus d''eau n''est pas de l''or pur.',
    'En Physique-Chimie, ce principe explique la masse volumique, la flottabilité des navires et la force de poussée verticale dirigée vers le haut, égale au poids du volume de fluide déplacé : F = ρ × V × g.',
    NULL,
    'archimedes_buoyancy',
    '[
      {"id": "crown", "label": "Couronne d''or", "description": "Deux métaux de même masse mais de masses volumiques différentes n''occupent pas le même volume.", "x": 0.0, "y": 0.28, "z": 0.05},
      {"id": "water", "label": "Niveau d''eau déplacé", "description": "La hausse du niveau d''eau mesure directement le volume exact de l''objet immergé.", "x": 0.34, "y": 0.08, "z": 0.14},
      {"id": "arrow", "label": "Force de poussée", "description": "Dirigée verticalement vers le haut, elle s''oppose au poids et explique pourquoi certains corps flottent.", "x": -0.32, "y": 0.14, "z": 0.0}
    ]'::JSONB,
    'Explique-moi comment fonctionne la poussée d''Archimède, sa formule, et pourquoi un bateau lourd en acier flotte sur l''eau alors qu''un clou coule.',
    true,
    5
),
(
    'barycentre-archimede',
    'Archimède, le levier et le barycentre',
    'Archimède de Syracuse',
    'Vers 240 av. J.-C.',
    'maths',
    ARRAY['4ème', '3ème', '2nde S', '1ère D', 'Tle C', 'Tle D'],
    'archimedes_lever',
    '« Donnez-moi un point d''appui et je soulèverai le monde ! » Cette phrase célèbre résume la découverte mathématique d''Archimède sur la loi des leviers et le centre de gravité des figures. Il démontre qu''un objet léger placé loin du pivot peut équilibrer exactement un objet lourd placé près du pivot. Le point précis qui réalise cet équilibre est la moyenne pondérée des positions : en mathématiques, c''est le barycentre.',
    'En Mathématiques, le barycentre de deux points pondérés (A, m₁) et (B, m₂) est le point G tel que m₁·GA + m₂·GB = 0. Cette notion prolonge la proportionnalité, les vecteurs, la moyenne pondérée et la recherche d''équilibre en géométrie.',
    NULL,
    'archimedes_lever',
    '[
      {"id": "fulcrum", "label": "Point d''appui (Barycentre G)", "description": "Centre d''équilibre où la somme des moments de chaque côté s''annule : m₁ × d₁ = m₂ × d₂.", "x": 0.0, "y": -0.05, "z": 0.0},
      {"id": "heavy", "label": "Masse lourde (proche)", "description": "Plus un corps est lourd, plus le barycentre se rapproche de lui sur le segment qui relie les deux masses.", "x": -0.30, "y": 0.18, "z": 0.04},
      {"id": "light", "label": "Masse légère (éloignée)", "description": "Placée à une plus grande distance du pivot, une petite masse produit le même effet de rotation.", "x": 0.48, "y": 0.18, "z": 0.04}
    ]'::JSONB,
    'Aide-moi à comprendre le lien entre le principe du levier d''Archimède et la définition mathématique du barycentre de deux points pondérés.',
    true,
    6
)
ON CONFLICT (slug) DO NOTHING;
