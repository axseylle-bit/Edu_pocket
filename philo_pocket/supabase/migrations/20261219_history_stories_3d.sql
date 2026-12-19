-- ==============================================================================
-- 20261219 — Module « Voyages dans l'Histoire » (Histoire uniquement)
-- ------------------------------------------------------------------------------
-- Table dédiée aux récits courts, repères chronologiques et dioramas/artefacts 3D
-- alignés sur les programmes officiels d'Histoire IPN Gabon (6ème à Terminale).
-- Géographie formellement exclue (aucune carte ni fiche géographique).
-- Script 100 % idempotent : peut être exécuté plusieurs fois sans erreur.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.history_stories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    civilization TEXT NOT NULL,
    key_figure TEXT NOT NULL,
    date_label TEXT NOT NULL,
    sort_year INTEGER NOT NULL,
    period TEXT NOT NULL CHECK (
        period IN (
            'prehistoire',
            'antiquite',
            'moyen_age',
            'epoque_moderne',
            'epoque_contemporaine'
        )
    ),
    ipn_levels TEXT[] NOT NULL DEFAULT ARRAY['6ème', '3ème', 'Tle']::TEXT[],
    scene_type TEXT NOT NULL CHECK (
        scene_type IN (
            'prehistoire_tool_cave',
            'egypte_pyramide',
            'grece_parthenon',
            'rome_aqueduc',
            'mali_tombouctou',
            'kongo_royal_stele',
            'machine_vapeur',
            'gabon_independance',
            'mur_berlin'
        )
    ),
    anecdote TEXT NOT NULL,
    curriculum_link TEXT NOT NULL,
    model_url TEXT,
    thumbnail_key TEXT NOT NULL,
    hotspots JSONB NOT NULL DEFAULT '[]'::JSONB,
    aleckse_prompt TEXT NOT NULL,
    xp_reward INTEGER NOT NULL DEFAULT 15 CHECK (xp_reward >= 0 AND xp_reward <= 100),
    is_published BOOLEAN NOT NULL DEFAULT true,
    sort_order INTEGER NOT NULL DEFAULT 0 CHECK (sort_order >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

COMMENT ON TABLE public.history_stories IS
    'Fiches narratives et dioramas/artefacts 3D pour le module Voyages dans l''Histoire (Géographie exclue).';

COMMENT ON COLUMN public.history_stories.hotspots IS
    'Tableau JSON de repères cliquables : [{id, label, description, date_tag, x, y, z}].';

CREATE INDEX IF NOT EXISTS idx_history_stories_published_period_year
    ON public.history_stories (period, sort_year)
    WHERE is_published = true;

CREATE INDEX IF NOT EXISTS idx_history_stories_ipn_levels_gin
    ON public.history_stories USING GIN (ipn_levels)
    WHERE is_published = true;

-- Trigger updated_at
CREATE OR REPLACE FUNCTION public.set_history_stories_updated_at()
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

DROP TRIGGER IF EXISTS trg_history_stories_updated_at ON public.history_stories;
CREATE TRIGGER trg_history_stories_updated_at
    BEFORE UPDATE ON public.history_stories
    FOR EACH ROW
    EXECUTE FUNCTION public.set_history_stories_updated_at();

-- Row Level Security (RLS)
ALTER TABLE public.history_stories ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "history_stories_select_policy" ON public.history_stories;
CREATE POLICY "history_stories_select_policy"
    ON public.history_stories
    FOR SELECT
    TO anon, authenticated
    USING (
        is_published = true
        OR (SELECT public.is_edupocket_admin())
    );

DROP POLICY IF EXISTS "history_stories_admin_insert" ON public.history_stories;
CREATE POLICY "history_stories_admin_insert"
    ON public.history_stories
    FOR INSERT
    TO authenticated
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "history_stories_admin_update" ON public.history_stories;
CREATE POLICY "history_stories_admin_update"
    ON public.history_stories
    FOR UPDATE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()))
    WITH CHECK ((SELECT public.is_edupocket_admin()));

DROP POLICY IF EXISTS "history_stories_admin_delete" ON public.history_stories;
CREATE POLICY "history_stories_admin_delete"
    ON public.history_stories
    FOR DELETE
    TO authenticated
    USING ((SELECT public.is_edupocket_admin()));

-- ==============================================================================
-- Données initiales (9 dioramas / artefacts couvrant les 5 grandes périodes)
-- ==============================================================================
INSERT INTO public.history_stories (
    slug,
    title,
    civilization,
    key_figure,
    date_label,
    sort_year,
    period,
    ipn_levels,
    scene_type,
    anecdote,
    curriculum_link,
    model_url,
    thumbnail_key,
    hotspots,
    aleckse_prompt,
    xp_reward,
    is_published,
    sort_order
)
VALUES
(
    'prehistoire-biface-et-premiers-outils',
    'Le biface taillé : premiers gestes humains',
    'Premiers foyers humains d’Afrique',
    'Homo erectus & premiers artisans',
    'Vers -1,7 million d’années',
    -1700000,
    'prehistoire',
    ARRAY['6ème'],
    'prehistoire_tool_cave',
    'Bien avant l’invention de l’écriture, des artisans façonnent patiemment des blocs de pierre pour obtenir deux faces symétriques et un tranchant efficace : le biface. En observant les éclats retirés autour d’un foyer éteint, les archéologues comprennent que cet outil exigeait déjà de prévoir sa forme à l’avance et de transmettre ce savoir-faire aux plus jeunes. En Afrique, berceau de l’humanité, ces objets marquent le passage de la survie instinctive à la technique réfléchie.',
    'En Histoire (6ème IPN), ce récit illustre l’Afrique comme berceau de l’humanité, la vie des sociétés préhistoriques, l’apparition de la maîtrise des outils et l’importance des sources archéologiques avant l’écriture.',
    NULL,
    'prehistoire_tool_cave',
    '[
      {"id": "biface", "label": "Biface symétrique", "description": "Pierre taillée sur deux faces pour couper, gratter ou défendre le groupe.", "date_tag": "-1,7 Ma", "x": -0.20, "y": 0.24, "z": 0.14},
      {"id": "hearth", "label": "Foyer domestiqué", "description": "La maîtrise du feu apporte chaleur, protection, cuisson des aliments et vie collective.", "date_tag": "Paléolithique", "x": 0.28, "y": 0.02, "z": 0.18},
      {"id": "cave_wall", "label": "Paroi ornée", "description": "Les premières gravures et peintures témoignent d’une pensée symbolique naissante.", "date_tag": "Art rupestre", "x": 0.16, "y": 0.36, "z": -0.30}
    ]'::JSONB,
    'Explique-moi pourquoi on dit que l’Afrique est le berceau de l’humanité et ce que le biface révèle sur l’intelligence des premiers hommes.',
    15,
    true,
    1
),
(
    'egypte-pyramide-et-scribes',
    'La Grande Pyramide et la règle des scribes',
    'Égypte ancienne',
    'Khéops & Imhotep',
    'Vers -2560 av. J.-C.',
    -2560,
    'antiquite',
    ARRAY['6ème', '2nde'],
    'egypte_pyramide',
    'Pendant plus de vingt ans, des milliers d’ouvriers organisés en équipes déplacent près de deux millions de blocs de calcaire pour bâtir la pyramide de Khéops. Contrairement à une légende tenace, un papyrus retrouvé près de la mer Rouge montre que des équipes spécialisées étaient nourries, logées et recensées avec une rigueur incroyable par les scribes. Ce monument ne célèbre pas seulement un pharaon : il raconte la naissance d’une administration écrite capable de coordonner tout un royaume.',
    'En Histoire (Antiquité, programme IPN), l’Égypte pharaonique permet de comprendre l’émergence de l’État centralisé, le rôle fondamental de l’écriture hiéroglyphique et la puissance des premières civilisations africaines du Nil.',
    NULL,
    'egypte_pyramide',
    '[
      {"id": "apex", "label": "Pyramidion sommital", "description": "Coiffé de calcaire fin ou d’or, le sommet captait les premiers rayons du soleil.", "date_tag": "-2560", "x": 0.0, "y": 0.62, "z": 0.0},
      {"id": "blocks", "label": "Assises de calcaire", "description": "Des blocs ajustés avec précision par des équipes d’ouvriers encadrées par l’administration royale.", "date_tag": "Ancien Empire", "x": -0.34, "y": 0.14, "z": 0.24},
      {"id": "stele", "label": "Tablette du scribe", "description": "L’écriture hiéroglyphique permettait de compter les vivres, les matériaux et de conserver la mémoire royale.", "date_tag": "Hiéroglyphes", "x": 0.50, "y": 0.06, "z": 0.28}
    ]'::JSONB,
    'Comment la civilisation de l’Égypte ancienne s’organisait-elle autour du pharaon et pourquoi les scribes étaient-ils indispensables ?',
    15,
    true,
    2
),
(
    'grece-parthenon-democratie',
    'Le Parthénon et le tesson du citoyen',
    'Grèce antique',
    'Périclès',
    '-447 à -432 av. J.-C.',
    -447,
    'antiquite',
    ARRAY['6ème', '2nde'],
    'grece_parthenon',
    'À Athènes, chaque année, les citoyens peuvent voter en inscrivant un nom sur un simple fragment de poterie brisée appelé ostrakon : si un dirigeant devient trop puissant, il est écarté de la cité pour dix ans. Au même moment, sous l’impulsion de Périclès, la cité érige le Parthénon en marbre blanc sur l’Acropole. Un petit morceau d’argile et un temple monumental racontent ainsi les deux visages d’une invention politique majeure : la démocratie antique.',
    'En Histoire (Antiquité, programme IPN), la cité d’Athènes explique les origines de la citoyenneté, la démocratie directe à l’Ecclésia et ses limites historiques (exclusion des femmes, des métèques et des esclaves).',
    NULL,
    'grece_parthenon',
    '[
      {"id": "pediment", "label": "Fronton sculpté", "description": "Triangle supérieur du temple décoré de scènes civiques et religieuses de la cité d’Athènes.", "date_tag": "-438", "x": 0.0, "y": 0.56, "z": 0.22},
      {"id": "columns", "label": "Colonnes doriques", "description": "Proportions harmonieuses donnant au temple son équilibre monumental sur l’Acropole.", "date_tag": "-447", "x": -0.36, "y": 0.16, "z": 0.22},
      {"id": "ostrakon", "label": "Ostrakon de vote", "description": "Tesson d’argile gravé utilisé par les citoyens pour prévenir toute tyrannie personnelle.", "date_tag": "Ve s. av. J.-C.", "x": 0.52, "y": 0.00, "z": 0.28}
    ]'::JSONB,
    'Comment fonctionnait la démocratie à Athènes sous Périclès, et en quoi diffère-t-elle d’une démocratie moderne ?',
    15,
    true,
    3
),
(
    'rome-aqueduc-et-droit',
    'L’aqueduc romain et la force de l’arche',
    'Rome antique',
    'Ingénieurs & juristes romains',
    'Ier siècle ap. J.-C.',
    50,
    'antiquite',
    ARRAY['6ème', '2nde'],
    'rome_aqueduc',
    'Sans aucune pompe électrique, les ingénieurs romains acheminent l’eau potable sur des dizaines de kilomètres grâce à une pente douce parfois inférieure à quelques centimètres par kilomètre. Leur secret ? L’arche en pierre assemblée sans mortier qui répartit le poids vers les piliers. Dans les cités desservies, des fontaines publiques et des règles écrites garantissent l’accès commun à l’eau : le génie technique sert directement la vie civique et le droit romain.',
    'En Histoire (Antiquité, programme IPN), Rome illustre la romanisation, la puissance des infrastructures publiques, la citoyenneté impériale et l’héritage durable du droit écrit.',
    NULL,
    'rome_aqueduc',
    '[
      {"id": "channel", "label": "Canal d’eau supérieur", "description": "Couloir maçonné en légère pente acheminant l’eau par simple gravité jusqu’aux cités.", "date_tag": "Ier siècle", "x": 0.0, "y": 0.52, "z": 0.0},
      {"id": "arches", "label": "Arches en plein cintre", "description": "Chaque pierre en coin transmet la pression latérale vers les piliers, rendant le pont extrêmement solide.", "date_tag": "Génie civil", "x": -0.32, "y": 0.14, "z": 0.16},
      {"id": "tablet", "label": "Table de loi romaine", "description": "L’eau publique était protégée par des lois écrites interdisant le détournement des conduits.", "date_tag": "Droit romain", "x": 0.48, "y": -0.02, "z": 0.28}
    ]'::JSONB,
    'Explique-moi le rôle des aqueducs dans l’Empire romain et pourquoi le droit écrit reste un héritage majeur de Rome.',
    15,
    true,
    4
),
(
    'empire-mali-manuscrits-tombouctou',
    'L’Empire du Mali et les manuscrits de Tombouctou',
    'Grands royaumes et empires africains',
    'Kanka Moussa',
    '1324 – XIVe siècle',
    1324,
    'moyen_age',
    ARRAY['5ème', '2nde'],
    'mali_tombouctou',
    'En 1324, l’empereur Kanka Moussa traverse le désert lors de son pèlerinage avec une suite spectaculaire et tant d’or distribué que les marchés du Caire en gardent mémoire pendant des années. De retour, il fait appel à des architectes et savants pour transformer Tombouctou en carrefour intellectuel. Des milliers de manuscrits y circulent alors sur l’astronomie, la médecine, le droit et la philosophie : le Moyen Âge africain est aussi une époque brillante de bibliothèques et d’universités.',
    'En Histoire (2nde IPN — « Les grands empires africains médiévaux : Ghana, Mali, Songhaï »), cet artefact met en lumière la puissance économique, diplomatique et savante de l’Empire du Mali avant la période coloniale.',
    NULL,
    'mali_tombouctou',
    '[
      {"id": "minaret", "label": "Tour en banco & toron", "description": "Les poutres de bois dépassant des murs servent à la fois d’armature et d’échafaudage pour l’entretien annuel.", "date_tag": "1327", "x": 0.0, "y": 0.56, "z": 0.0},
      {"id": "manuscript", "label": "Manuscrit de Sankoré", "description": "Recueils scientifiques, juridiques et littéraires copiés à la main et préservés dans les familles savantes.", "date_tag": "XIVe s.", "x": -0.44, "y": 0.05, "z": 0.28},
      {"id": "gold", "label": "Poids d’or du commerce", "description": "L’or des mines de l’Empire finançait les échanges transsahariens, les écoles et la diplomatie impériale.", "date_tag": "1324", "x": 0.44, "y": 0.04, "z": 0.24}
    ]'::JSONB,
    'Qui était Kanka Moussa et pourquoi l’Empire du Mali et Tombouctou étaient-ils célèbres au XIVe siècle ?',
    15,
    true,
    5
),
(
    'royaume-kongo-stèle-royale',
    'Le Royaume Kongo : diplomatie et mémoire d’Afrique centrale',
    'Royaumes d’Afrique centrale',
    'Nzinga a Nkuwu & Afonso Ier',
    '1483 – XVIe siècle',
    1483,
    'epoque_moderne',
    ARRAY['4ème', '2nde'],
    'kongo_royal_stele',
    'Lorsque les navigateurs portugais abordent la côte d’Afrique centrale en 1483, ils découvrent non pas des villages isolés mais un État structuré : le Royaume Kongo, doté d’une capitale royale, de provinces gouvernées et d’échanges diplomatiques. Très vite, le souverain Afonso Ier rédige des lettres officielles adressées au roi du Portugal pour dénoncer les abus de la traite naissante. Ce dialogue écrit rappelle que les royaumes africains étaient des acteurs politiques conscients et actifs dès le début de l’Époque moderne.',
    'En Histoire (Collège et 2nde IPN), ce récit éclaire les civilisations d’Afrique centrale, les premiers contacts avec les Européens et la naissance de la traite atlantique et de ses conséquences profondes.',
    NULL,
    'kongo_royal_stele',
    '[
      {"id": "stele_crest", "label": "Stèle commémorative", "description": "Repère gravé rappelant les premiers contacts diplomatiques établis à la fin du XVe siècle.", "date_tag": "1483", "x": 0.0, "y": 0.44, "z": 0.0},
      {"id": "scroll", "label": "Lettres d’Afonso Ier", "description": "Correspondance royale écrite dès 1526 pour protéger les sujets libres du royaume face à la traite.", "date_tag": "1526", "x": -0.44, "y": 0.04, "z": 0.24},
      {"id": "staff", "label": "Emblème du Manikongo", "description": "Symbole de l’autorité politique et judiciaire du souverain sur les provinces fédérées.", "date_tag": "XVIe s.", "x": 0.44, "y": 0.14, "z": 0.18}
    ]'::JSONB,
    'Quelle était l’organisation du Royaume Kongo lors des premiers contacts avec l’Europe en 1483, et que dénonçait Afonso Ier dans ses lettres ?',
    15,
    true,
    6
),
(
    'revolution-industrielle-machine-vapeur',
    'La machine à vapeur de James Watt',
    'Révolution scientifique & industrielle',
    'James Watt',
    '1769',
    1769,
    'epoque_moderne',
    ARRAY['4ème', '1ère'],
    'machine_vapeur',
    'En 1764, un jeune réparateur d’instruments nommé James Watt se voit confier une petite machine à vapeur en panne à l’université de Glasgow. Il comprend aussitôt pourquoi l’appareil gaspille presque toute son énergie : il refroidit à chaque coup de piston le même cylindre brûlant ! En ajoutant un condenseur séparé en 1769, il décuple son efficacité. Ce simple perfectionnement d’atelier accélère la naissance des usines, des trains et des navires à vapeur.',
    'En Histoire (1ère IPN — « La révolution industrielle et l’impérialisme »), la machine à vapeur explique la mécanisation de la production, l’essor du charbon, les mutations sociales et les causes économiques de l’expansion européenne.',
    NULL,
    'machine_vapeur',
    '[
      {"id": "cylinder", "label": "Cylindre à vapeur", "description": "La pression de la vapeur d’eau pousse le piston verticalement pour produire un travail mécanique continu.", "date_tag": "1769", "x": -0.34, "y": 0.20, "z": 0.08},
      {"id": "beam", "label": "Balancier articulé", "description": "Transmet la force du piston vers la bielle et régule le mouvement alternatif de la machine.", "date_tag": "Brevet 1769", "x": 0.0, "y": 0.50, "z": 0.08},
      {"id": "flywheel", "label": "Volant d’inertie", "description": "Grande roue métallique transformant le mouvement vertical en rotation régulière pour les ateliers.", "date_tag": "XVIIIe s.", "x": 0.42, "y": 0.20, "z": 0.06}
    ]'::JSONB,
    'En quoi la machine à vapeur de James Watt a-t-elle transformé la production industrielle et les sociétés du XIXe siècle ?',
    15,
    true,
    7
),
(
    'independance-gabon-17-aout-1960',
    'Le 17 août 1960 : la naissance du Gabon indépendant',
    'Histoire contemporaine du Gabon',
    'Léon Mba',
    '17 août 1960',
    1960,
    'epoque_contemporaine',
    ARRAY['3ème', '1ère', 'Tle'],
    'gabon_independance',
    'Peu après minuit, dans la nuit du 16 au 17 août 1960, la proclamation solennelle de l’Indépendance retentit à Libreville. Le drapeau vert, jaune et bleu est hissé officiellement devant une foule émue, marquant la fin de la tutelle coloniale et la naissance de la Première République gabonaise. Cet acte politique est l’aboutissement d’un long cheminement commencé bien avant 1960, mêlant revendications politiques, conscience nationale et contexte mondial de décolonisation.',
    'En Histoire (3ème, 1ère et Terminale IPN), cet événement clôt l’étude de la décolonisation en Afrique et ouvre la construction de l’État moderne gabonais et de ses institutions de 1960 à nos jours.',
    NULL,
    'gabon_independance',
    '[
      {"id": "flag", "label": "Pavillon vert, jaune, bleu", "description": "Symbole officiel de la souveraineté nationale adopté en 1960 pour représenter le pays.", "date_tag": "17 août 1960", "x": 0.24, "y": 0.56, "z": 0.04},
      {"id": "stele_1960", "label": "Stèle commémorative", "description": "Monument rappelant l’accession pacifique à la souveraineté internationale de la République gabonaise.", "date_tag": "1960", "x": -0.18, "y": 0.26, "z": 0.06},
      {"id": "charter", "label": "Acte de proclamation", "description": "Texte solennel marquant l’entrée du Gabon à l’ONU et le début de la Première République.", "date_tag": "Sept. 1960", "x": 0.36, "y": 0.02, "z": 0.26}
    ]'::JSONB,
    'Quelles ont été les étapes clés de la marche vers l’Indépendance du Gabon proclamée le 17 août 1960 ?',
    15,
    true,
    8
),
(
    'chute-mur-berlin-1989',
    'La chute du Mur de Berlin',
    'Relations internationales du XXe siècle',
    'Citoyens de Berlin-Est et de l’Ouest',
    '9 novembre 1989',
    1989,
    'epoque_contemporaine',
    ARRAY['3ème', 'Tle'],
    'mur_berlin',
    'Le soir du 9 novembre 1989, lors d’une conférence de presse confuse, un porte-parole annonce que les citoyens d’Allemagne de l’Est peuvent désormais voyager librement « immédiatement ». En quelques minutes, des milliers d’habitants affluent vers le mur qui divisait la ville depuis 1961. Au milieu de la nuit, les marteaux et les embrassades remplacent les barbelés : ce bloc de béton fissuré devient le symbole mondial de la fin de la Guerre froide.',
    'En Histoire (Terminale IPN — « Les relations internationales depuis 1945 »), la chute du Mur de Berlin illustre la fin du monde bipolaire, l’effondrement du bloc soviétique et le passage vers un monde multipolaire.',
    NULL,
    'mur_berlin',
    '[
      {"id": "breach", "label": "Brèche historique", "description": "Ouverture percée pacifiquement dans la nuit du 9 novembre 1989 par la foule berlinoise.", "date_tag": "9 nov. 1989", "x": 0.0, "y": 0.26, "z": 0.08},
      {"id": "wall_left", "label": "Mur édifié en 1961", "description": "Érigé pour stopper l’exode de l’Est vers l’Ouest, il symbolisa la division idéologique du monde.", "date_tag": "1961", "x": -0.44, "y": 0.24, "z": 0.06},
      {"id": "fragment", "label": "Fragment de mémoire", "description": "Conservé aujourd’hui dans les musées comme témoignage de la fin du monde bipolaire en 1991.", "date_tag": "1991", "x": 0.42, "y": 0.02, "z": 0.28}
    ]'::JSONB,
    'Pourquoi la chute du Mur de Berlin le 9 novembre 1989 marque-t-elle un tournant décisif vers la fin de la Guerre froide ?',
    15,
    true,
    9
)
ON CONFLICT (slug) DO NOTHING;
