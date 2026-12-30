// Registre National des Contenus & Assets Didactiques EduPocket Gabon
// Centralise l'intégralité des correspondances entre notions IPN et fiches de cours Markdown.

import 'maths_course_data.dart';
import 'pc_course_data.dart';
import 'svt_course_catalog.dart';

class CourseAssetRegistry {
  static const String placeholder = 'assets/courses/placeholder.md';
  static const Set<String> _languageDisciplines = {
    'anglais',
    'espagnol',
    'allemand',
    'chinois',
    'arabe',
    'fang',
    'punu',
    'myene',
  };

    static const Map<String, String> courseAssets = {
    // --- FRANÇAIS 6E (COURS RÉDIGÉS APC) ---
    'grammaire : les types de phrases (déclarative, interrogative, exclamative, emphatique) et les formes (affirmative, négative)':
        'assets/cours_rediges/francais/6eme/trimestre_1/sequence_01_grammaire_types_et_formes_de_phrases.md',
    'les types de phrases (déclarative, interrogative, exclamative, emphatique) et les formes (affirmative, négative)':
        'assets/cours_rediges/francais/6eme/trimestre_1/sequence_01_grammaire_types_et_formes_de_phrases.md',
    'les types et les formes de phrases':
        'assets/cours_rediges/francais/6eme/trimestre_1/sequence_01_grammaire_types_et_formes_de_phrases.md',

    // --- PHILOSOPHIE OFFICIELLE DU GABON (DOCUMENTS OFFICIELS IPN) ---
    // --- NOUVEAUX REGROUPEMENTS PAR SEGMENT & NOTIONS (PREMIÈRE & TERMINALE) ---
    'introduction au segment : mythe et philosophie':
        'assets/courses/mythe_et_philosophie.md',
    'introduction au segment : du mythe à la rationalité':
        'assets/courses/genese_de_la_philosophie.md',
    'du mythe à la rationalité':
        'assets/courses/genese_de_la_philosophie.md',
    'introduction au segment : croyance et savoir':
        'assets/courses/croyance_et_savoir.md',
    'introduction au segment : philosophie':
        'assets/courses/philosophie_1ere_stmg.md',
    'introduction au segment : être et pensée':
        'assets/courses/etre_et_pensee.md',
    'introduction au segment : le monde et les valeurs':
        'assets/courses/le_monde_et_les_valeurs.md',
    'introduction au segment : science et vérité':
        'assets/courses/science_et_verite.md',
    'introduction générale : penser la condition humaine':
        'assets/courses/introduction_generale_a.md',
    'introduction générale : penser la condition humaine (séries c & d)':
        'assets/courses/introduction_generale_cd.md',
    'introduction générale : pourquoi philosopher aujourd\'hui ?':
        'assets/courses/introduction_generale.md',
    'introduction générale : pourquoi philosopher aujourd\'hui ? (séries scientifiques)':
        'assets/courses/introduction_generale_s.md',
    'introduction au segment : l\'individu et la société':
        'assets/courses/individu_et_societe.md',
    'autrui et les passions':
        'assets/courses/individu_et_societe.md',
    'introduction au segment : culture et civilisation':
        'assets/courses/culture_et_civilisation.md',
    'introduction au segment : le relatif et l\'absolu':
        'assets/courses/relatif_et_absolu.md',
    'l\'histoire et le temps':
        'assets/courses/l_histoire.md',
    'l\'existence et la mort':
        'assets/courses/existence_et_mort.md',
    'l\'histoire':
        'assets/courses/l_histoire.md',
    'le temps et la mémoire':
        'assets/courses/temps_et_memoire.md',
    'le temps et la memoire':
        'assets/courses/temps_et_memoire.md',
    'le temps':
        'assets/courses/le_temps.md',
    'la mémoire':
        'assets/courses/la_memoire.md',
    'la memoire':
        'assets/courses/la_memoire.md',
    'introduction au segment : la raison et le réel':
        'assets/courses/raison_et_reel.md',
    'la vérité et la démonstration':
        'assets/courses/introduction_generale_cd.md',
    'les sciences de la matière et du vivant':
        'assets/courses/introduction_generale_cd.md',
    'la démonstration':
        'assets/courses/la_demonstration.md',
    'la demonstration':
        'assets/courses/la_demonstration.md',
    'les sciences de la matière':
        'assets/courses/sciences_de_la_matiere.md',
    'les sciences de la matiere':
        'assets/courses/sciences_de_la_matiere.md',
    'sciences de la matière':
        'assets/courses/sciences_de_la_matiere.md',
    'les sciences du vivant':
        'assets/courses/sciences_du_vivant.md',
    'sciences du vivant':
        'assets/courses/sciences_du_vivant.md',
    'la vérité':
        'assets/courses/la_verite.md',
    'la verite':
        'assets/courses/la_verite.md',
    'introduction au segment : la politique et la morale':
        'assets/courses/politique_et_morale.md',
    'l\'état et le droit':
        'assets/courses/l_etat_et_le_droit.md',
    'l\'etat et le droit':
        'assets/courses/l_etat_et_le_droit.md',
    'l\'état et le pouvoir':
        'assets/courses/l_etat_et_le_droit.md',
    'l\'état':
        'assets/courses/l_etat.md',
    'l\'etat':
        'assets/courses/l_etat.md',
    'la justice':
        'assets/courses/la_justice.md',
    'la justice et le droit':
        'assets/courses/la_justice.md',
    'la citoyenneté':
        'assets/courses/la_citoyennete.md',
    'la citoyennete':
        'assets/courses/la_citoyennete.md',
    'la violence':
        'assets/courses/la_violence.md',
    'la liberté':
        'assets/courses/la_liberte.md',
    'la liberte':
        'assets/courses/la_liberte.md',
    'le bonheur':
        'assets/courses/le_bonheur.md',
    'genèse de la philosophie : du mythe à la rationalité':
        'assets/courses/genese_de_la_philosophie.md',
    'genese de la philosophie : du mythe a la rationalite':
        'assets/courses/genese_de_la_philosophie.md',
    'genèse de la philosophie':
        'assets/courses/genese_de_la_philosophie.md',
    'quelques grands courants philosophiques (matérialisme, idéalisme, empirisme, rationalisme)':
        'assets/courses/grands_courants.md',
    'quelques grands courants philosophiques':
        'assets/courses/grands_courants.md',
    'le matérialisme, l\'idéalisme, l\'empirisme et le rationalisme':
        'assets/courses/grands_courants.md',
    'croyance et savoir : la sorcellerie et le fétiche':
        'assets/courses/sorcellerie_fetiche.md',
    'la sorcellerie et le fétiche':
        'assets/courses/sorcellerie_fetiche.md',
    'sorcellerie et fétiche':
        'assets/courses/sorcellerie_fetiche.md',
    'la sorcellerie':
        'assets/courses/la_sorcellerie.md',
    'le rêve et la réalité':
        'assets/courses/reve_et_realite.md',
    'le reve et la realite':
        'assets/courses/reve_et_realite.md',
    'rêve et réalité':
        'assets/courses/reve_et_realite.md',
    'la foi et la raison':
        'assets/courses/foi_et_raison.md',
    'foi et raison':
        'assets/courses/foi_et_raison.md',
    'méthodologie ipn : le sujet-question (dissertation)':
        'assets/courses/le_sujet_question.md',
    'le sujet-question':
        'assets/courses/le_sujet_question.md',
    'le sujet-citation':
        'assets/courses/le_sujet_citation.md',
    'les dissertations philosophiques : du sujet-question au sujet-citation':
        'assets/courses/le_sujet_question.md',
    'le sujet-texte':
        'assets/methodologie/sujet_texte.md',
    // --- MÉTHODOLOGIE & PRÉPARATION AU BAC (fiches assets/methodologie/) ---
    'étude de l\'œuvre et contrôle de lecture':
        'assets/methodologie/etude_oeuvre_philosophique.md',
    'étude d\'une œuvre en partie':
        'assets/methodologie/etude_oeuvre_philosophique.md',
    'étude intégrale d\'une œuvre':
        'assets/methodologie/etude_oeuvre_philosophique.md',
    'étude partielle d\'une œuvre et contrôle de lecture':
        'assets/methodologie/etude_oeuvre_philosophique.md',
    'étude partielle de l\'œuvre et contrôle de lecture':
        'assets/methodologie/etude_oeuvre_philosophique.md',
    'l\'épreuve orale au baccalauréat':
        'assets/methodologie/epreuve_orale_et_question_au_choix.md',
    'la question au choix':
        'assets/methodologie/epreuve_orale_et_question_au_choix.md',
    'les récapitulatifs de la préparation à l\'oral du bac':
        'assets/methodologie/epreuve_orale_et_question_au_choix.md',
    'renforcement des acquis méthodologiques (sujet-question, sujet-citation et sujet-texte)':
        'assets/methodologie/synthese_methodologique_et_revisions_bac.md',
    'les révisions générales':
        'assets/methodologie/synthese_methodologique_et_revisions_bac.md',
    'évaluation type bac':
        'assets/methodologie/synthese_methodologique_et_revisions_bac.md',
    'le beau':
        'assets/courses/le_beau.md',
    'mathématiques et réalité':
        'assets/courses/mathematiques_et_realite.md',
    'mathematiques et realite':
        'assets/courses/mathematiques_et_realite.md',
    'être et pensée : la nature, l\'écologie, l\'homme et l\'âme':
        'assets/courses/etre_et_pensee.md',
    'la nature et l\'écologie':
        'assets/courses/la_nature_et_ecologie.md',
    'la nature. l\'écologie':
        'assets/courses/la_nature_et_ecologie.md',
    'la nature':
        'assets/courses/la_nature.md',
    'l\'écologie':
        'assets/courses/l_ecologie.md',
    'l\'ecologie':
        'assets/courses/l_ecologie.md',
    'l\'homme : l\'âme et le corps':
        'assets/courses/l_homme_corps_et_ame.md',
    'l\'homme : le corps et l\'âme':
        'assets/courses/l_homme_corps_et_ame.md',
    'l\'homme':
        'assets/courses/l_homme.md',
    'la conscience et l\'inconscient':
        'assets/courses/conscience_et_inconscient.md',
    'la conscience':
        'assets/courses/la_conscience.md',
    'l\'individu et la société : autrui et les passions':
        'assets/courses/individu_et_societe.md',
    'l\'individu et la société':
        'assets/courses/individu_et_societe.md',
    'autrui':
        'assets/courses/autrui.md',
    'les passions':
        'assets/courses/les_passions.md',
    'le désir et les passions':
        'assets/courses/les_passions.md',
    'l\'ethnie et la nation':
        'assets/courses/ethnie_et_nation.md',
    'l\'ethnie':
        'assets/courses/l_ethnie.md',
    'la nation':
        'assets/courses/la_nation.md',
    'le monde et les valeurs : la conscience, le bien et la démocratie':
        'assets/courses/le_monde_et_les_valeurs.md',
    'la conscience et la dignité':
        'assets/courses/la_conscience_et_la_dignite.md',
    'la conscience. la dignité':
        'assets/courses/la_conscience_et_la_dignite.md',
    'la dignité':
        'assets/courses/la_dignite.md',
    'la dignite':
        'assets/courses/la_dignite.md',
    'le bien':
        'assets/courses/le_bien.md',
    'la démocratie':
        'assets/courses/la_democratie.md',
    'la coutume et le sacré':
        'assets/courses/la_coutume_et_le_sacre.md',
    'la coutume. le sacré':
        'assets/courses/la_coutume_et_le_sacre.md',
    'la coutume':
        'assets/courses/la_coutume.md',
    'le sacré':
        'assets/courses/le_sacre.md',
    'le sacre':
        'assets/courses/le_sacre.md',
    'science et vérité : la théorie, l\'expérimentation et la logique':
        'assets/courses/science_et_verite.md',
    'la théorie':
        'assets/courses/la_theorie_et_l_experience.md',
    'l\'expérimentation':
        'assets/courses/la_theorie_et_l_experience.md',
    'la théorie et l\'expérience':
        'assets/courses/la_theorie_et_l_experience.md',
    'la logique':
        'assets/courses/la_logique.md',
    'la culture et la civilisation':
        'assets/courses/culture_et_civilisation.md',
    'culture et civilisation':
        'assets/courses/culture_et_civilisation.md',
    'le langage':
        'assets/courses/le_langage.md',
    'le travail et les échanges':
        'assets/courses/travail_echange.md',
    'le travail':
        'assets/courses/le_travail.md',
    'les échanges':
        'assets/courses/les_echanges.md',
    'les echanges':
        'assets/courses/les_echanges.md',
    'l\'art et la technique':
        'assets/courses/art_et_technique.md',
    'l\'art':
        'assets/courses/l_art.md',
    'la technique':
        'assets/courses/la_technique.md',
    'la religion':
        'assets/courses/la_religion.md',
    'la tradition':
        'assets/courses/la_tradition.md',
    'les médias numériques et l\'information':
        'assets/courses/les_medias.md',
    'les médias':
        'assets/courses/les_medias.md',
    'le développement et le progrès':
        'assets/courses/developpement_et_progres.md',
    'le developpement et le progres':
        'assets/courses/developpement_et_progres.md',
    'développement et progrès':
        'assets/courses/developpement_et_progres.md',
    // --- PHYSIQUE-CHIMIE (6ème - Trimestre 1) ---
    'les trois états de la matière':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/sequence_01_les_trois_etats_de_la_matiere.md',
    'les changements d\'état de l\'eau':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/sequence_02_les_changements_d_etat_de_l_eau.md',
    'palier 1 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/palier_01_integration_et_remediation.md',
    'masse et volume d\'un corps':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/sequence_03_masse_et_volume_d_un_corps.md',
    'les mélanges':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/sequence_04_les_melanges.md',
    'séparation des constituants d\'un mélange':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/sequence_05_separation_des_constituants_d_un_melange.md',
    'palier 2 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_1/palier_02_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (6ème - Trimestre 2) ---
    'le circuit électrique élémentaire':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_06_le_circuit_electrique_elementaire.md',
    'circuit électrique élémentaire':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_06_le_circuit_electrique_elementaire.md',
    'circuit électrique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_06_le_circuit_electrique_elementaire.md',
    'les conducteurs et les isolants électriques':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_07_les_conducteurs_et_les_isolants_electriques.md',
    'conducteurs et isolants électriques':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_07_les_conducteurs_et_les_isolants_electriques.md',
    'conducteurs et isolants':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_07_les_conducteurs_et_les_isolants_electriques.md',
    'le mouvement d\'un solide':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_08_le_mouvement_d_un_solide.md',
    'le mouvement d un solide':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_08_le_mouvement_d_un_solide.md',
    'le mouvement d\'un solide (6ème)':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_08_le_mouvement_d_un_solide.md',
    'le mouvement d un solide (6ème)':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_08_le_mouvement_d_un_solide.md',
    'palier 3 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 : integration et remediation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_03_integration_et_remediation.md',
    'sources et formes d\'énergie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_09_sources_et_formes_d_energie.md',
    'sources et formes d energie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_09_sources_et_formes_d_energie.md',
    'sources d\'énergie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_09_sources_et_formes_d_energie.md',
    'les conversions d\'énergie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_10_les_conversions_d_energie.md',
    'conversions d\'énergie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_10_les_conversions_d_energie.md',
    'conversions d energie':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_10_les_conversions_d_energie.md',
    'sources et récepteurs de lumière':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_11_sources_et_recepteurs_de_lumiere.md',
    'sources et recepteurs de lumiere':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_11_sources_et_recepteurs_de_lumiere.md',
    'sources et récepteurs':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/sequence_11_sources_et_recepteurs_de_lumiere.md',
    'palier 4 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 : integration et remediation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_2/palier_04_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (6ème - Trimestre 3) ---
    'l\'air et le dioxygène':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_12_l_air_et_le_dioxygene.md',
    'l air et le dioxygene':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_12_l_air_et_le_dioxygene.md',
    'l\'air et le dioxygene':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_12_l_air_et_le_dioxygene.md',
    'air et dioxygène':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_12_l_air_et_le_dioxygene.md',
    'notion de combustion':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_13_notion_de_combustion.md',
    'notion de combustion et le triangle du feu':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_13_notion_de_combustion.md',
    'le triangle du feu':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_13_notion_de_combustion.md',
    'combustion et triangle du feu':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_13_notion_de_combustion.md',
    'étude de quelques combustions':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_14_etude_de_quelques_combustions.md',
    'etude de quelques combustions':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_14_etude_de_quelques_combustions.md',
    'combustion du carbone':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_14_etude_de_quelques_combustions.md',
    'le test à l\'eau de chaux':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_14_etude_de_quelques_combustions.md',
    'palier 5 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 : integration et remediation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_05_integration_et_remediation.md',
    'les dangers du courant électrique et la sécurité domestique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_15_dangers_du_courant_electrique_et_securite.md',
    'dangers du courant électrique et la sécurité domestique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_15_dangers_du_courant_electrique_et_securite.md',
    'dangers du courant électrique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_15_dangers_du_courant_electrique_et_securite.md',
    'dangers du courant electrique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_15_dangers_du_courant_electrique_et_securite.md',
    'sécurité électrique':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_15_dangers_du_courant_electrique_et_securite.md',
    'transmission de l\'information par signaux':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_16_transmission_de_l_information_par_signaux.md',
    'transmission de l information par signaux':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_16_transmission_de_l_information_par_signaux.md',
    'signaux':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_16_transmission_de_l_information_par_signaux.md',
    'les signaux':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/sequence_16_transmission_de_l_information_par_signaux.md',
    'palier 6 : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 : integration et remediation':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6':
        'assets/cours_rediges/physique_chimie/6eme/trimestre_3/palier_06_integration_et_remediation.md',
        // --- PHYSIQUE-CHIMIE (5ème - Trimestre 1) ---
    'masse volumique d\'une substance':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_01_masse_volumique_d_une_substance.md',
    'masse volumique d une substance':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_01_masse_volumique_d_une_substance.md',
    'masse volumique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_01_masse_volumique_d_une_substance.md',
    'l\'état gazeux':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_02_l_etat_gazeux.md',
    'l etat gazeux':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_02_l_etat_gazeux.md',
    'état gazeux':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_02_l_etat_gazeux.md',
    'etat gazeux':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_02_l_etat_gazeux.md',
    'palier 1 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_01_integration_et_remediation.md',
    'la matière à l\'échelle microscopique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_03_la_matiere_a_l_echelle_microscopique.md',
    'la matiere a l echelle microscopique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_03_la_matiere_a_l_echelle_microscopique.md',
    'matière à l\'échelle microscopique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_03_la_matiere_a_l_echelle_microscopique.md',
    'matiere a l echelle microscopique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_03_la_matiere_a_l_echelle_microscopique.md',
    'étude de quelques réactions chimiques':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_04_etude_de_quelques_reactions_chimiques.md',
    'etude de quelques reactions chimiques':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_04_etude_de_quelques_reactions_chimiques.md',
    'réactions chimiques':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_04_etude_de_quelques_reactions_chimiques.md',
    'reactions chimiques':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/sequence_04_etude_de_quelques_reactions_chimiques.md',
    'palier 2 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_02_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (5ème - Trimestre 2) ---
    'le courant électrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_05_le_courant_electrique.md',
    'courant électrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_05_le_courant_electrique.md',
    'courant electrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_05_le_courant_electrique.md',
    'la tension électrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_06_la_tension_electrique.md',
    'tension électrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_06_la_tension_electrique.md',
    'tension electrique':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_06_la_tension_electrique.md',
    'aimant, bobine et électro-aimant':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_07_aimant_bobine_et_electro_aimant.md',
    'aimant bobine et electro aimant':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_07_aimant_bobine_et_electro_aimant.md',
    'aimant, bobine et electro-aimant':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_07_aimant_bobine_et_electro_aimant.md',
    'électro-aimant':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_07_aimant_bobine_et_electro_aimant.md',
    'electro-aimant':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_07_aimant_bobine_et_electro_aimant.md',
    'palier 3 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_03_integration_et_remediation.md',
    'mélanges et corps purs':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_08_melanges_et_corps_purs.md',
    'melanges et corps purs':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_08_melanges_et_corps_purs.md',
    'corps purs et mélanges':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_08_melanges_et_corps_purs.md',
    'techniques de séparation des mélanges':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_09_techniques_de_separation_des_melanges.md',
    'techniques de separation des melanges':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_09_techniques_de_separation_des_melanges.md',
    'séparation des mélanges':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_09_techniques_de_separation_des_melanges.md',
    'separation des melanges':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/sequence_09_techniques_de_separation_des_melanges.md',
    'palier 4 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 3 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 4 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 1 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 2 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_1/palier_02_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (5ème - Trimestre 3) ---
    'mouvement d\'un solide':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'mouvement d un solide':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'mouvement d\'un solide (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'mouvement d un solide (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'mouvement d\'un solide (5e)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'le mouvement d\'un solide (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'le mouvement d un solide (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_10_mouvement_d_un_solide.md',
    'propagation du son':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_11_propagation_du_son.md',
    'la propagation du son':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_11_propagation_du_son.md',
    'son':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_11_propagation_du_son.md',
    'palier 5 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_05_integration_et_remediation.md',
    'propagation rectiligne de la lumière':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_12_propagation_rectiligne_de_la_lumiere.md',
    'propagation rectiligne de la lumiere':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_12_propagation_rectiligne_de_la_lumiere.md',
    'la propagation rectiligne de la lumière':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_12_propagation_rectiligne_de_la_lumiere.md',
    'la propagation rectiligne de la lumiere':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_12_propagation_rectiligne_de_la_lumiere.md',
    'lumière rectiligne':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_12_propagation_rectiligne_de_la_lumiere.md',
    'ombre et lumière':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_13_ombre_et_lumiere.md',
    'ombre et lumiere':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_13_ombre_et_lumiere.md',
    'les ombres et la lumière':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_13_ombre_et_lumiere.md',
    'dilatation d\'un corps':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_14_dilatation_d_un_corps.md',
    'dilatation d un corps':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_14_dilatation_d_un_corps.md',
    'la dilatation d\'un corps':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_14_dilatation_d_un_corps.md',
    'dilatation des corps':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/sequence_14_dilatation_d_un_corps.md',
    'palier 6 (5ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 (5eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 (5e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 : intégration et remédiation (5ème)':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 physique 5ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/5eme/trimestre_3/palier_06_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (4ème - Trimestre 1) ---
    'les atomes':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_01_les_atomes.md',
    'atomes':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_01_les_atomes.md',
    'l\'atome':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_01_les_atomes.md',
    'le courant électrique dans les métaux et dans les solutions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_02_courant_electrique_metaux_et_solutions.md',
    'courant électrique dans les métaux et dans les solutions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_02_courant_electrique_metaux_et_solutions.md',
    'courant électrique dans les métaux et les solutions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_02_courant_electrique_metaux_et_solutions.md',
    'courant dans les métaux et les solutions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_02_courant_electrique_metaux_et_solutions.md',
    'courant electrique dans les metaux et dans les solutions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_02_courant_electrique_metaux_et_solutions.md',
    'palier 1 (4ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 (4eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 (4e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 : intégration et remédiation (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_01_integration_et_remediation.md',
    'tension et intensité du courant électrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_03_tension_et_intensite_electrique.md',
    'tension et intensité électrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_03_tension_et_intensite_electrique.md',
    'tension et intensite electrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_03_tension_et_intensite_electrique.md',
    'tension et intensité':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_03_tension_et_intensite_electrique.md',
    'la tension alternative sinusoïdale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_04_tension_alternative_sinusoidale.md',
    'tension alternative sinusoïdale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_04_tension_alternative_sinusoidale.md',
    'tension alternative sinusoidale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_04_tension_alternative_sinusoidale.md',
    'tension alternative':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_04_tension_alternative_sinusoidale.md',
    'la tension alternative':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_04_tension_alternative_sinusoidale.md',
    'le redressement d\'une tension alternative sinusoïdale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_05_redressement_d_une_tension_alternative.md',
    'redressement d\'une tension alternative sinusoïdale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_05_redressement_d_une_tension_alternative.md',
    'redressement d une tension alternative sinusoidale':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_05_redressement_d_une_tension_alternative.md',
    'redressement d\'une tension alternative':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_05_redressement_d_une_tension_alternative.md',
    'redressement de tension':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/sequence_05_redressement_d_une_tension_alternative.md',
    'palier 2 (4ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 (4eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 (4e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 : intégration et remédiation (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_1/palier_02_integration_et_remediation.md',
    // --- PHYSIQUE-CHIMIE (4ème - Trimestre 2) ---
    'les transformations chimiques':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_06_les_transformations_chimiques.md',
    'transformations chimiques':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_06_les_transformations_chimiques.md',
    'la transformation chimique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_06_les_transformations_chimiques.md',
    'les boissons gazeuses':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_07_les_boissons_gazeuses.md',
    'boissons gazeuses':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_07_les_boissons_gazeuses.md',
    'boisson gazeuse':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_07_les_boissons_gazeuses.md',
    'production et distribution de l\'énergie électrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_08_production_et_distribution_energie.md',
    'production et distribution de l énergie électrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_08_production_et_distribution_energie.md',
    'production et distribution de l\'energie electrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_08_production_et_distribution_energie.md',
    'production et distribution de l énergie electrique':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_08_production_et_distribution_energie.md',
    'énergie électrique : production et distribution':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_08_production_et_distribution_energie.md',
    'palier 3 (4ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 (4eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 (4e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 : intégration et remédiation (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_03_integration_et_remediation.md',
    'l\'univers':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_09_l_univers.md',
    'l univers':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_09_l_univers.md',
    'univers':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_09_l_univers.md',
    'astres et éclipses':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_10_astres_et_eclipses.md',
    'astres et eclipses':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_10_astres_et_eclipses.md',
    'éclipses et astres':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_10_astres_et_eclipses.md',
    'analyse et synthèse de la lumière':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_11_analyse_et_synthese_de_la_lumiere.md',
    'analyse et synthese de la lumiere':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_11_analyse_et_synthese_de_la_lumiere.md',
    'synthèse et analyse de la lumière':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/sequence_11_analyse_et_synthese_de_la_lumiere.md',
    'palier 4 (4ème) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 (4eme) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 (4e) : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 : intégration et remédiation (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_2/palier_04_integration_et_remediation.md',
    // --- 4ème Physique-Chimie Trimestre 3 (Paliers 5 et 6) ---
    'mouvements et vitesse d\'un corps':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_12_mouvements_et_vitesse_d_un_corps.md',
    'mouvements et vitesse d\'un corps (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_12_mouvements_et_vitesse_d_un_corps.md',
    'mouvements et vitesse':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_12_mouvements_et_vitesse_d_un_corps.md',
    'forces et interactions':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_13_forces_et_interactions.md',
    'forces et interaction':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_13_forces_et_interactions.md',
    'forces et interactions (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_13_forces_et_interactions.md',
    'le son':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_14_le_son.md',
    'le son (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_14_le_son.md',
    'son (4e)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_14_le_son.md',
    'palier 5 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 physique 4ème':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/palier_05_integration_et_remediation.md',
    'lentilles convergentes : construction':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_15_lentilles_convergentes_construction.md',
    'lentilles convergentes : construction (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_15_lentilles_convergentes_construction.md',
    'lentilles convergentes':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_15_lentilles_convergentes_construction.md',
    'traitement et qualité de l\'eau':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_16_traitement_et_qualite_de_l_eau.md',
    'traitement et qualité de l\'eau (4ème)':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_16_traitement_et_qualite_de_l_eau.md',
    'qualité de l\'eau':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/sequence_16_traitement_et_qualite_de_l_eau.md',
    'palier 6 physique 4ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 physique 4ème':
        'assets/cours_rediges/physique_chimie/4eme/trimestre_3/palier_06_integration_et_remediation.md',

        // --- 3ème Physique-Chimie Trimestre 1 (Paliers 1 et 2) ---
    'électrolyse et synthèse de l\'eau':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_01_electrolyse_et_synthese_de_l_eau.md',
    'électrolyse et synthèse de l\'eau (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_01_electrolyse_et_synthese_de_l_eau.md',
    'electrolyse et synthese de l\'eau':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_01_electrolyse_et_synthese_de_l_eau.md',
    'puissance d\'un appareil électrique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_02_puissance_d_un_appareil_electrique.md',
    'puissance d\'un appareil électrique (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_02_puissance_d_un_appareil_electrique.md',
    'palier 1 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/palier_01_integration_et_remediation.md',
    'palier 1 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/palier_01_integration_et_remediation.md',
    'solutions aqueuses':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_03_solutions_aqueuses.md',
    'solutions aqueuses (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_03_solutions_aqueuses.md',
    'consommation d\'énergie électrique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_04_consommation_d_energie_electrique.md',
    'consommation d\'énergie électrique (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/sequence_04_consommation_d_energie_electrique.md',
    'palier 2 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/palier_02_integration_et_remediation.md',
    'palier 2 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_1/palier_02_integration_et_remediation.md',

        // --- 3ème Physique-Chimie Trimestre 2 (Paliers 3 et 4) ---
    'les hydrocarbures':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_05_les_hydrocarbures.md',
    'les hydrocarbures (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_05_les_hydrocarbures.md',
    'hydrocarbures':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_05_les_hydrocarbures.md',
    'interaction mécanique. notion de force':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_06_interaction_mecanique_notion_de_force.md',
    'interaction mécanique. notion de force (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_06_interaction_mecanique_notion_de_force.md',
    'interaction mécanique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_06_interaction_mecanique_notion_de_force.md',
    'étude de quelques réactions chimiques (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_07_etude_de_quelques_reactions_chimiques.md',
    'étude de quelques réactions chimiques (3e)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_07_etude_de_quelques_reactions_chimiques.md',
    'réactions chimiques (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_07_etude_de_quelques_reactions_chimiques.md',
    'palier 3 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/palier_03_integration_et_remediation.md',
    'palier 3 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/palier_03_integration_et_remediation.md',
    'étude de quelques forces':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_08_etude_de_quelques_forces.md',
    'étude de quelques forces (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_08_etude_de_quelques_forces.md',
    'énergie cinétique et énergie potentielle':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_09_energie_cinetique_et_energie_potentielle.md',
    'énergie cinétique et énergie potentielle (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_09_energie_cinetique_et_energie_potentielle.md',
    'énergie cinétique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/sequence_09_energie_cinetique_et_energie_potentielle.md',
    'palier 4 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/palier_04_integration_et_remediation.md',
    'palier 4 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_2/palier_04_integration_et_remediation.md',
    // --- 3ème Physique-Chimie Trimestre 3 (Paliers 5 et 6) ---
    'étude d\'un conducteur ohmique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_10_etude_d_un_conducteur_ohmique.md',
    'etude d\'un conducteur ohmique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_10_etude_d_un_conducteur_ohmique.md',
    'conducteur ohmique':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_10_etude_d_un_conducteur_ohmique.md',
    'association des conducteurs ohmiques':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_11_association_des_conducteurs_ohmiques.md',
    'association des conducteurs':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_11_association_des_conducteurs_ohmiques.md',
    'corps flottants':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_12_corps_flottants.md',
    'les corps flottants':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_12_corps_flottants.md',
    'palier 5 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/palier_05_integration_et_remediation.md',
    'palier 5 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/palier_05_integration_et_remediation.md',
    'lentilles minces convergentes : applications':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_13_lentilles_minces_convergentes_applications.md',
    'lentilles minces convergentes':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_13_lentilles_minces_convergentes_applications.md',
    'le son (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_14_le_son_bepc.md',
    'son (3ème)':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/sequence_14_le_son_bepc.md',
    'palier 6 physique 3ème : intégration et remédiation':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/palier_06_integration_et_remediation.md',
    'palier 6 physique 3ème':
        'assets/cours_rediges/physique_chimie/3eme/trimestre_3/palier_06_integration_et_remediation.md',

    // --- MATHÉMATIQUES (6ème - Trimestre 1) ---
    'arithmétique : entiers naturels et multiples':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_01_arithmetique_entiers_naturels_multiples.md',
    'arithmetique : entiers naturels et multiples':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_01_arithmetique_entiers_naturels_multiples.md',
    'entiers naturels et multiples':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_01_arithmetique_entiers_naturels_multiples.md',
    'arithmétique':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_01_arithmetique_entiers_naturels_multiples.md',
    'droites et demi-droites':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_02_droites_demi_droites.md',
    'droites et demi droites':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_02_droites_demi_droites.md',
    'droites et demidroites':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_02_droites_demi_droites.md',
    'segments : notation et longueur':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_03_segments_notation_longueur.md',
    'segments notation et longueur':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_03_segments_notation_longueur.md',
    'segments':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_03_segments_notation_longueur.md',
    'nombres décimaux arithmétiques':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_04_nombres_decimaux_arithmetiques.md',
    'nombres decimaux arithmetiques':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_04_nombres_decimaux_arithmetiques.md',
    'décimaux arithmétiques':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_04_nombres_decimaux_arithmetiques.md',
    'droites perpendiculaires et parallèles':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_05_droites_perpendiculaires_paralleles.md',
    'droites perpendiculaires et paralleles':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_05_droites_perpendiculaires_paralleles.md',
    'perpendiculaires et parallèles':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_05_droites_perpendiculaires_paralleles.md',
    'palier 1 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'palier 1 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'palier 1 maths':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'semaine 06 maths':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'diviseurs et critères de divisibilité':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_06_diviseurs_criteres_divisibilite.md',
    'diviseurs et criteres de divisibilite':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_06_diviseurs_criteres_divisibilite.md',
    'critères de divisibilité':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_06_diviseurs_criteres_divisibilite.md',
    'le cercle : vocabulaire et périmètre':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_07_le_cercle_vocabulaire_perimetre.md',
    'le cercle : vocabulaire et perimetre':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_07_le_cercle_vocabulaire_perimetre.md',
    'le cercle':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_07_le_cercle_vocabulaire_perimetre.md',
    'les angles : vocabulaire, mesure et rapporteur':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_08_les_angles_vocabulaire_mesure_rapporteur.md',
    'les angles':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_08_les_angles_vocabulaire_mesure_rapporteur.md',
    'angles : vocabulaire, mesure et rapporteur':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_08_les_angles_vocabulaire_mesure_rapporteur.md',
    'opérations sur les décimaux : addition, soustraction, multiplication':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_09_operations_decimaux_addition_soustraction_multiplication.md',
    'operations sur les decimaux : addition, soustraction, multiplication':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_09_operations_decimaux_addition_soustraction_multiplication.md',
    'opérations sur les décimaux':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_09_operations_decimaux_addition_soustraction_multiplication.md',
    'médiatrice d\'un segment : constructions et propriétés':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_10_mediatrice_segment_constructions_proprietes.md',
    'mediatrice d\'un segment : constructions et proprietes':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_10_mediatrice_segment_constructions_proprietes.md',
    'médiatrice d\'un segment':
        'assets/cours_rediges/maths/6eme/trimestre_1/sequence_10_mediatrice_segment_constructions_proprietes.md',
    'palier 2 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'palier 2 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'palier 2 maths':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'semaine 12 maths':
        'assets/cours_rediges/maths/6eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',

    // --- MATHÉMATIQUES (6ème - Trimestre 2) ---
    'le pavé droit : vocabulaire, patron, aire et volume':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_11_pave_droit_vocabulaire_patron_aire_volume.md',
    'le pave droit : vocabulaire, patron, aire et volume':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_11_pave_droit_vocabulaire_patron_aire_volume.md',
    'le pavé droit':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_11_pave_droit_vocabulaire_patron_aire_volume.md',
    'le pave droit':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_11_pave_droit_vocabulaire_patron_aire_volume.md',
    'les fractions : vocabulaire, simplification et écriture décimale':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_12_fractions_vocabulaire_simplification_ecriture_decimale.md',
    'les fractions : vocabulaire, simplification et ecriture decimale':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_12_fractions_vocabulaire_simplification_ecriture_decimale.md',
    'les fractions':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_12_fractions_vocabulaire_simplification_ecriture_decimale.md',
    'fractions : vocabulaire, simplification et écriture décimale':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_12_fractions_vocabulaire_simplification_ecriture_decimale.md',
    'le cube : patrons, aire et volume':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_13_le_cube_patrons_aire_volume.md',
    'le cube':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_13_le_cube_patrons_aire_volume.md',
    'cube : patrons, aire et volume':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_13_le_cube_patrons_aire_volume.md',
    'cube':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_13_le_cube_patrons_aire_volume.md',
    'triangles et quadrilatères : triangles superposables':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_15_triangles_quadrilateres_triangles_superposables.md',
    'triangles et quadrilateres : triangles superposables':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_15_triangles_quadrilateres_triangles_superposables.md',
    'triangles et quadrilatères':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_15_triangles_quadrilateres_triangles_superposables.md',
    'triangles et quadrilateres':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_15_triangles_quadrilateres_triangles_superposables.md',
    'palier 3 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'palier 3 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'palier 3 maths':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'semaine 17 maths':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'parallélogrammes : propriétés, périmètre et aire':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_16_parallelogrammes_proprietes_perimetre_aire.md',
    'parallelogrammes : proprietes, perimetre et aire':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_16_parallelogrammes_proprietes_perimetre_aire.md',
    'parallélogrammes':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_16_parallelogrammes_proprietes_perimetre_aire.md',
    'les parallélogrammes':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_16_parallelogrammes_proprietes_perimetre_aire.md',
    'division de nombres entiers et décimaux':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_17_division_nombres_entiers_decimaux.md',
    'division de nombres entiers et decimaux':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_17_division_nombres_entiers_decimaux.md',
    'division de nombres entiers':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_17_division_nombres_entiers_decimaux.md',
    'la division':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_17_division_nombres_entiers_decimaux.md',
    'symétrie centrale : figures symétriques':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_18_symetrie_centrale_figures_symetriques.md',
    'symetrie centrale : figures symetriques':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_18_symetrie_centrale_figures_symetriques.md',
    'symétrie centrale':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_18_symetrie_centrale_figures_symetriques.md',
    'la symétrie centrale':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_18_symetrie_centrale_figures_symetriques.md',
    'opérations sur les fractions':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_19_operations_sur_les_fractions.md',
    'operations sur les fractions':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_19_operations_sur_les_fractions.md',
    'opérations fractions':
        'assets/cours_rediges/maths/6eme/trimestre_2/sequence_19_operations_sur_les_fractions.md',
    'palier 4 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'palier 4 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'palier 4 maths':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'semaine 22 maths':
        'assets/cours_rediges/maths/6eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',

    // --- MATHÉMATIQUES (6ème - Trimestre 3) ---
    'triangles particuliers : propriétés, hauteurs et aires':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_20_triangles_particuliers_proprietes_hauteurs_aires.md',
    'triangles particuliers : proprietes, hauteurs et aires':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_20_triangles_particuliers_proprietes_hauteurs_aires.md',
    'triangles particuliers':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_20_triangles_particuliers_proprietes_hauteurs_aires.md',
    'les triangles particuliers':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_20_triangles_particuliers_proprietes_hauteurs_aires.md',
    'proportionnalité, pourcentages et échelles':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_21_proportionnalite_pourcentages_echelles.md',
    'proportionnalite, pourcentages et echelles':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_21_proportionnalite_pourcentages_echelles.md',
    'proportionnalité':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_21_proportionnalite_pourcentages_echelles.md',
    'la proportionnalité':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_21_proportionnalite_pourcentages_echelles.md',
    'cylindre droit : patron, aire et volume':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_22_cylindre_droit_patron_aire_volume.md',
    'cylindre droit':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_22_cylindre_droit_patron_aire_volume.md',
    'le cylindre droit':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_22_cylindre_droit_patron_aire_volume.md',
    'programmes de calcul et initiation au calcul littéral':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_23_programmes_de_calcul_initiation_calcul_litteral.md',
    'programmes de calcul et initiation au calcul litteral':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_23_programmes_de_calcul_initiation_calcul_litteral.md',
    'programmes de calcul':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_23_programmes_de_calcul_initiation_calcul_litteral.md',
    'initiation au calcul littéral':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_23_programmes_de_calcul_initiation_calcul_litteral.md',
    'calcul littéral':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_23_programmes_de_calcul_initiation_calcul_litteral.md',
    'palier 5 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'palier 5 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'palier 5 maths':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'semaine 27 maths':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'bissectrice d\'un angle : constructions et propriétés':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_24_bissectrice_dun_angle_constructions_proprietes.md',
    'bissectrice d\'un angle : constructions et proprietes':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_24_bissectrice_dun_angle_constructions_proprietes.md',
    'bissectrice d\'un angle':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_24_bissectrice_dun_angle_constructions_proprietes.md',
    'la bissectrice d\'un angle':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_24_bissectrice_dun_angle_constructions_proprietes.md',
    'bissectrice':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_24_bissectrice_dun_angle_constructions_proprietes.md',
    'nombres décimaux relatifs : repérage et comparaison':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_25_nombres_decimaux_relatifs_reperage_comparaison.md',
    'nombres decimaux relatifs : reperage et comparaison':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_25_nombres_decimaux_relatifs_reperage_comparaison.md',
    'nombres décimaux relatifs':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_25_nombres_decimaux_relatifs_reperage_comparaison.md',
    'décimaux relatifs':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_25_nombres_decimaux_relatifs_reperage_comparaison.md',
    'symétrie axiale et axes de symétrie':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_26_symetrie_axiale_axes_de_symetrie.md',
    'symetrie axiale et axes de symetrie':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_26_symetrie_axiale_axes_de_symetrie.md',
    'symétrie axiale':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_26_symetrie_axiale_axes_de_symetrie.md',
    'la symétrie axiale':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_26_symetrie_axiale_axes_de_symetrie.md',
    'axes de symétrie':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_26_symetrie_axiale_axes_de_symetrie.md',
    'somme de nombres entiers relatifs':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_27_somme_de_nombres_entiers_relatifs.md',
    'somme d\'entiers relatifs':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_27_somme_de_nombres_entiers_relatifs.md',
    'somme de relatifs':
        'assets/cours_rediges/maths/6eme/trimestre_3/sequence_27_somme_de_nombres_entiers_relatifs.md',
    'palier 6 maths : intégration et remédiation (bilan annuel)':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths : integration et remediation (bilan annuel)':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths : intégration et remédiation':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths : integration et remediation':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'bilan annuel maths':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'semaine 32 maths':
        'assets/cours_rediges/maths/6eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',

    // --- MATHÉMATIQUES (5ème - Trimestre 1) ---
    'figures symétriques par rapport à un point (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_01_figures_symetriques_par_rapport_a_un_point_partie_a.md',
    'figures symetriques par rapport a un point (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_01_figures_symetriques_par_rapport_a_un_point_partie_a.md',
    'figures symétriques par rapport à un point':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_01_figures_symetriques_par_rapport_a_un_point_partie_a.md',
    'symétrie centrale (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_01_figures_symetriques_par_rapport_a_un_point_partie_a.md',
    'nombres décimaux relatifs : droites graduées':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_02_nombres_decimaux_relatifs_droites_graduees.md',
    'nombres decimaux relatifs : droites graduees':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_02_nombres_decimaux_relatifs_droites_graduees.md',
    'droites graduées':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_02_nombres_decimaux_relatifs_droites_graduees.md',
    'figures symétriques par rapport à une droite (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_03_figures_symetriques_par_rapport_a_une_droite_partie_a.md',
    'figures symetriques par rapport a une droite (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_03_figures_symetriques_par_rapport_a_une_droite_partie_a.md',
    'figures symétriques par rapport à une droite':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_03_figures_symetriques_par_rapport_a_une_droite_partie_a.md',
    'symétrie axiale (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_03_figures_symetriques_par_rapport_a_une_droite_partie_a.md',
    'puissances : notation et calcul':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_04_puissances_notation_calcul_puissances_de_dix.md',
    'puissances : notation et calcul, puissances de dix':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_04_puissances_notation_calcul_puissances_de_dix.md',
    'puissances':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_04_puissances_notation_calcul_puissances_de_dix.md',
    'médiatrice d\'un segment : propriétés et constructions':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_05_mediatrice_dun_segment_proprietes_constructions.md',
    'mediatrice d\'un segment : proprietes et constructions':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_05_mediatrice_dun_segment_proprietes_constructions.md',
    'médiatrice d\'un segment (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_05_mediatrice_dun_segment_proprietes_constructions.md',
    'palier 1 maths 5ème : intégration et remédiation':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'palier 1 maths 5eme : integration et remediation':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'palier 1 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'semaine 06 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'nombres décimaux relatifs : produits':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_06_nombres_decimaux_relatifs_produits.md',
    'nombres decimaux relatifs : produits':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_06_nombres_decimaux_relatifs_produits.md',
    'produits de relatifs':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_06_nombres_decimaux_relatifs_produits.md',
    'distance et médiatrices d\'un triangle (cercle circonscrit)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_07_distance_droite_graduee_et_mediatrices_triangle.md',
    'distance et mediatrices d\'un triangle (cercle circonscrit)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_07_distance_droite_graduee_et_mediatrices_triangle.md',
    'distance et médiatrices d\'un triangle':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_07_distance_droite_graduee_et_mediatrices_triangle.md',
    'cercle circonscrit':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_07_distance_droite_graduee_et_mediatrices_triangle.md',
    'nombres décimaux relatifs : sommes et différences':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_08_nombres_decimaux_relatifs_sommes_et_differences.md',
    'nombres decimaux relatifs : sommes et differences':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_08_nombres_decimaux_relatifs_sommes_et_differences.md',
    'sommes et différences de relatifs':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_08_nombres_decimaux_relatifs_sommes_et_differences.md',
    'angles supplémentaires et opposés par le sommet':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_09_angles_supplementaires_opposes_par_le_sommet.md',
    'angles supplementaires et opposes par le sommet':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_09_angles_supplementaires_opposes_par_le_sommet.md',
    'angles opposés par le sommet':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_09_angles_supplementaires_opposes_par_le_sommet.md',
    'figures symétriques par rapport à un point : centre de symétrie (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_10_figures_symetriques_par_rapport_a_un_point_partie_b.md',
    'figures symetriques par rapport a un point : centre de symetrie (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_10_figures_symetriques_par_rapport_a_un_point_partie_b.md',
    'centre de symétrie d\'une figure':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_10_figures_symetriques_par_rapport_a_un_point_partie_b.md',
    'centre de symétrie':
        'assets/cours_rediges/maths/5eme/trimestre_1/sequence_10_figures_symetriques_par_rapport_a_un_point_partie_b.md',
    'palier 2 maths 5ème : intégration et remédiation':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'palier 2 maths 5eme : integration et remediation':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'palier 2 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'semaine 12 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',

    // --- MATHÉMATIQUES (5ème - Trimestre 2) ---
    'figures symétriques par rapport à une droite (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_12_figures_symetriques_par_rapport_a_une_droite_partie_b.md',
    'figures symetriques par rapport a une droite (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_12_figures_symetriques_par_rapport_a_une_droite_partie_b.md',
    'symétrie axiale (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_12_figures_symetriques_par_rapport_a_une_droite_partie_b.md',
    'division dans n : nombres premiers':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_13_division_dans_n_nombres_premiers.md',
    'division dans n':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_13_division_dans_n_nombres_premiers.md',
    'nombres premiers':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_13_division_dans_n_nombres_premiers.md',
    'triangles particuliers et inégalité triangulaire':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_14_triangles_particuliers_inegalite_triangulaire.md',
    'triangles particuliers et inegalite triangulaire':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_14_triangles_particuliers_inegalite_triangulaire.md',
    'triangles particuliers (5ème)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_14_triangles_particuliers_inegalite_triangulaire.md',
    'inégalité triangulaire':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_14_triangles_particuliers_inegalite_triangulaire.md',
    'fractions : égalité, simplification et comparaison':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_15_fractions_egalite_simplification_comparaison.md',
    'fractions : egalite, simplification et comparaison':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_15_fractions_egalite_simplification_comparaison.md',
    'fractions (5ème)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_15_fractions_egalite_simplification_comparaison.md',
    'palier 3 maths 5ème : intégration et remédiation':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'palier 3 maths 5eme : integration et remediation':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'palier 3 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'semaine 17 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'distance d\'un point à une droite, tangente et puissances (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_17_distance_puissances_partie_b.md',
    'distance d\'un point a une droite, tangente et puissances (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_17_distance_puissances_partie_b.md',
    'distance d\'un point à une droite':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_17_distance_puissances_partie_b.md',
    'tangente et puissances (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_17_distance_puissances_partie_b.md',
    'nombres décimaux relatifs : somme algébrique':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_19_nombres_decimaux_relatifs_somme_algebrique.md',
    'nombres decimaux relatifs : somme algebrique':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_19_nombres_decimaux_relatifs_somme_algebrique.md',
    'somme algébrique':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_19_nombres_decimaux_relatifs_somme_algebrique.md',
    'angles alternes-internes et correspondants':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_20_angles_alternes_internes_et_correspondants.md',
    'angles alternes internes et correspondants':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_20_angles_alternes_internes_et_correspondants.md',
    'angles (partie b)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_20_angles_alternes_internes_et_correspondants.md',
    'parallélogrammes : le rectangle (propriétés et constructions)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_21_parallelogrammes_partie_a_le_rectangle.md',
    'parallelogrammes : le rectangle (proprietes et constructions)':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_21_parallelogrammes_partie_a_le_rectangle.md',
    'le rectangle : propriétés et constructions':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_21_parallelogrammes_partie_a_le_rectangle.md',
    'le rectangle':
        'assets/cours_rediges/maths/5eme/trimestre_2/sequence_21_parallelogrammes_partie_a_le_rectangle.md',
    'palier 4 maths 5ème : intégration et remédiation (bilan t2)':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'palier 4 maths 5eme : integration et remediation (bilan t2)':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'palier 4 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'semaine 22 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'bilan t2 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',

    // --- MATHÉMATIQUES (5ème - Trimestre 3) ---
    'division dans n (ppcm, pgcd) et triangles rectangles':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_22_division_dans_n_ppcm_pgcd_et_triangles_rectangles.md',
    'division dans n (ppcm, pgcd)':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_22_division_dans_n_ppcm_pgcd_et_triangles_rectangles.md',
    'triangles rectangles':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_22_division_dans_n_ppcm_pgcd_et_triangles_rectangles.md',
    'ppcm et pgcd':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_22_division_dans_n_ppcm_pgcd_et_triangles_rectangles.md',
    'pgcd et ppcm':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_22_division_dans_n_ppcm_pgcd_et_triangles_rectangles.md',
    'fractions : addition et soustraction':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_24_fractions_addition_soustraction.md',
    'addition et soustraction de fractions':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_24_fractions_addition_soustraction.md',
    'fractions (partie c)':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_24_fractions_addition_soustraction.md',
    'proportionnalité et parallélogrammes : le losange':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_25_proportionnalite_et_parallelogrammes_le_losange.md',
    'proportionnalite et parallelogrammes : le losange':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_25_proportionnalite_et_parallelogrammes_le_losange.md',
    'le losange (5ème)':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_25_proportionnalite_et_parallelogrammes_le_losange.md',
    'le losange':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_25_proportionnalite_et_parallelogrammes_le_losange.md',
    'parallélogrammes : le carré et multiplication de fractions':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_26_parallelogrammes_le_carre_et_fractions_multiplication.md',
    'parallelogrammes : le carre et multiplication de fractions':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_26_parallelogrammes_le_carre_et_fractions_multiplication.md',
    'le carré (5ème)':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_26_parallelogrammes_le_carre_et_fractions_multiplication.md',
    'le carré':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_26_parallelogrammes_le_carre_et_fractions_multiplication.md',
    'multiplication de fractions':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_26_parallelogrammes_le_carre_et_fractions_multiplication.md',
    'palier 5 maths 5ème : intégration et remédiation':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'palier 5 maths 5eme : integration et remediation':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'palier 5 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'semaine 27 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'prisme droit : description, vocabulaire et patron':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_28_prisme_droit_description_vocabulaire_patron.md',
    'prisme droit (partie a)':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_28_prisme_droit_description_vocabulaire_patron.md',
    'prisme droit':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_28_prisme_droit_description_vocabulaire_patron.md',
    'prisme droit : aires, volumes et initiation aux équations':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_29_prisme_droit_aires_volumes_et_initiation_equations.md',
    'prisme droit : aires, volumes et initiation aux equations':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_29_prisme_droit_aires_volumes_et_initiation_equations.md',
    'aires et volumes du prisme droit':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_29_prisme_droit_aires_volumes_et_initiation_equations.md',
    'initiation aux équations':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_29_prisme_droit_aires_volumes_et_initiation_equations.md',
    'prisme droit : situations complexes, échelles et vitesses':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_31_prisme_droit_situations_complexes_et_proportionnalite_echelles.md',
    'échelles et vitesses':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_31_prisme_droit_situations_complexes_et_proportionnalite_echelles.md',
    'le trapèze : vocabulaire, propriétés et aire':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_33_trapeze_vocabulaire_proprietes_aire.md',
    'le trapeze : vocabulaire, proprietes et aire':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_33_trapeze_vocabulaire_proprietes_aire.md',
    'le trapèze':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_33_trapeze_vocabulaire_proprietes_aire.md',
    'le trapeze':
        'assets/cours_rediges/maths/5eme/trimestre_3/sequence_33_trapeze_vocabulaire_proprietes_aire.md',
    'palier 6 maths 5ème : intégration et bilan annuel':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths 5eme : integration et bilan annuel':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'semaine 32 maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'bilan annuel maths 5ème':
        'assets/cours_rediges/maths/5eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',

    // --- Mathématiques 4ème Trimestre 1 ---
    'expressions littérales : programmes de calcul':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_01_expressions_litterales_programmes_de_calcul.md',
    'programmes de calcul (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_01_expressions_litterales_programmes_de_calcul.md',
    'la boule : aire d\'une sphère et volume d\'une boule':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_02_la_boule_aire_sphere_volume_boule.md',
    'la boule (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_02_la_boule_aire_sphere_volume_boule.md',
    'aire d\'une sphère et volume d\'une boule':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_02_la_boule_aire_sphere_volume_boule.md',
    'puissance d\'exposant entier naturel':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_03_puissance_dexposant_entier_naturel.md',
    'puissances d\'exposant entier naturel (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_03_puissance_dexposant_entier_naturel.md',
    'symétrie centrale et symétrie orthogonale (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_04_symetrie_centrale_et_symetrie_orthogonale.md',
    'symétrie centrale et orthogonale (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_04_symetrie_centrale_et_symetrie_orthogonale.md',
    'expressions littérales : sommes algébriques et priorités':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_05_expressions_litterales_sommes_algebriques_priorites.md',
    'sommes algébriques et priorités (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_05_expressions_litterales_sommes_algebriques_priorites.md',
    'palier 1 maths 4ème : intégration et remédiation':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'palier 1 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'semaine 6 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_06_integration_et_remediation_palier_1.md',
    'perspective cavalière':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_06_perspective_cavaliere.md',
    'la perspective cavalière':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_06_perspective_cavaliere.md',
    'nombres rationnels : définition, égalité et comparaison':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_07_nombres_rationnels_partie_1.md',
    'nombres rationnels (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_07_nombres_rationnels_partie_1.md',
    'distance d\'un point à une droite et droites parallèles':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_08_distance_point_a_droite_droites_paralleles.md',
    'distance d\'un point à une droite (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_08_distance_point_a_droite_droites_paralleles.md',
    'droites parallèles et distance (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_08_distance_point_a_droite_droites_paralleles.md',
    'nombres décimaux : écriture scientifique':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_09_nombres_decimaux_ecriture_scientifique.md',
    'écriture scientifique (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_09_nombres_decimaux_ecriture_scientifique.md',
    'puissances de 10 et écriture scientifique':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_09_nombres_decimaux_ecriture_scientifique.md',
    'droite des milieux dans un triangle':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_10_droite_des_milieux_dans_un_triangle.md',
    'droite des milieux (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_10_droite_des_milieux_dans_un_triangle.md',
    'théorème de la droite des milieux':
        'assets/cours_rediges/maths/4eme/trimestre_1/sequence_10_droite_des_milieux_dans_un_triangle.md',
    'palier 2 maths 4ème : intégration et remédiation':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'palier 2 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',
    'semaine 12 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_1/semaine_12_integration_et_remediation_palier_2.md',

    // --- Mathématiques 4ème Trimestre 2 ---
    'théorème de pythagore et calcul littéral (partie 3)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_11_triangle_rectangle_pythagore_et_calcul_litteral.md',
    'théorème de pythagore (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_11_triangle_rectangle_pythagore_et_calcul_litteral.md',
    'calcul littéral : double distributivité':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_11_triangle_rectangle_pythagore_et_calcul_litteral.md',
    'arithmétique (pgcd, ppcm) et propriété de thalès':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_12_arithmetique_pgcd_ppcm_et_propriete_de_thales.md',
    'arithmétique (pgcd, ppcm) (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_12_arithmetique_pgcd_ppcm_et_propriete_de_thales.md',
    'propriété de thalès dans le triangle':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_12_arithmetique_pgcd_ppcm_et_propriete_de_thales.md',
    'trigonométrie (cosinus) et équations du premier degré':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_13_trigonometrie_cosinus_et_equations_du_premier_degre.md',
    'trigonométrie (cosinus d\'un angle aigu)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_13_trigonometrie_cosinus_et_equations_du_premier_degre.md',
    'équations du premier degré (partie 1)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_13_trigonometrie_cosinus_et_equations_du_premier_degre.md',
    'translation et vecteurs (partie 1)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_14_translation_et_vecteurs_partie_1.md',
    'translation et vecteurs (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_14_translation_et_vecteurs_partie_1.md',
    'palier 3 maths 4ème : intégration et remédiation':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'palier 3 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'semaine 17 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_17_integration_et_remediation_palier_3.md',
    'équations (résolution de problèmes) et médianes du triangle':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_15_equations_partie_2_et_medianes_du_triangle.md',
    'équations (résolution de problèmes)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_15_equations_partie_2_et_medianes_du_triangle.md',
    'médianes et centre de gravité d\'un triangle':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_15_equations_partie_2_et_medianes_du_triangle.md',
    'statistiques et proportionnalité (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_16_statistiques_et_proportionnalite.md',
    'statistiques : effectifs, fréquences et diagrammes (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_16_statistiques_et_proportionnalite.md',
    'proportionnalité : pourcentages, échelles, vitesse (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_16_statistiques_et_proportionnalite.md',
    'thalès (agrandissement) et cylindre droit':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_17_thales_agrandissement_et_cylindre_droit.md',
    'agrandissement et réduction de figures (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_17_thales_agrandissement_et_cylindre_droit.md',
    'le cylindre droit (patron, aire, volume)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_17_thales_agrandissement_et_cylindre_droit.md',
    'repérage dans le plan (abscisse et ordonnée)':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_18_reperage_dans_le_plan.md',
    'repérage dans le plan cartésien':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_18_reperage_dans_le_plan.md',
    'coordonnées du milieu d\'un segment':
        'assets/cours_rediges/maths/4eme/trimestre_2/sequence_18_reperage_dans_le_plan.md',
    'palier 4 maths 4ème : intégration et remédiation (bilan t2)':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'palier 4 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'semaine 22 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',
    'bilan t2 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_2/semaine_22_integration_et_remediation_palier_4.md',

    // ==========================================
    // MATHÉMATIQUES 4ÈME - TRIMESTRE 3 (PALIERS 5 & 6)
    // ==========================================
    // SEMAINE 23 (T3 S1) - Séquence 19 : Équations-produits et Bissectrices (Cercle inscrit)
    'équations-produits et bissectrices d\'un triangle (cercle inscrit)':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_19_equations_produits_et_bissectrices_cercle_inscrit.md',
    'équations-produits nuls':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_19_equations_produits_et_bissectrices_cercle_inscrit.md',
    'bissectrices d\'un triangle et cercle inscrit':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_19_equations_produits_et_bissectrices_cercle_inscrit.md',
    'cercle inscrit':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_19_equations_produits_et_bissectrices_cercle_inscrit.md',

    // SEMAINE 24 (T3 S2) - Séquence 20 : Inéquations et Ordre
    'inéquations du premier degré et ordre':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_20_inequations_et_ordre.md',
    'inégalités et ordre':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_20_inequations_et_ordre.md',
    'ordre et opérations':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_20_inequations_et_ordre.md',
    'inégalités et opérations':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_20_inequations_et_ordre.md',

    // SEMAINE 25 (T3 S3) - Séquence 21 : Nombres rationnels (2) Encadrements
    'nombres rationnels : encadrements et valeurs approchées':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_21_nombres_rationnels_partie_2_encadrements.md',
    'encadrement d\'un nombre rationnel':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_21_nombres_rationnels_partie_2_encadrements.md',
    'troncature et arrondi d\'un rationnel':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_21_nombres_rationnels_partie_2_encadrements.md',
    'valeurs approchées par défaut et par excès':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_21_nombres_rationnels_partie_2_encadrements.md',

    // SEMAINE 26 (T3 S4) - Séquence 22 : Résolution inéquations et Réciproque de Pythagore
    'résolution d\'inéquations et réciproque de pythagore':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_22_inequations_resolution_et_reciproque_de_pythagore.md',
    'résolution d\'inéquations du premier degré':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_22_inequations_resolution_et_reciproque_de_pythagore.md',
    'réciproque du théorème de pythagore':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_22_inequations_resolution_et_reciproque_de_pythagore.md',
    'contraposée de pythagore':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_22_inequations_resolution_et_reciproque_de_pythagore.md',

    // SEMAINE 27 (T3 S5) - Intégration Palier 5
    'palier 5 maths 4ème : intégration et remédiation':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'palier 5 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'semaine 27 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',
    'intégration palier 5 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_27_integration_et_remediation_palier_5.md',

    // SEMAINE 28 (T3 S6) - Séquence 23 : Vecteurs (Chasles) et Statistiques (Moyennes)
    'vecteurs (relation de chasles) et statistiques (moyenne pondérée)':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_23_vecteurs_somme_chasles_et_statistiques_moyennes.md',
    'somme de vecteurs et relation de chasles':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_23_vecteurs_somme_chasles_et_statistiques_moyennes.md',
    'statistiques : moyenne pondérée':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_23_vecteurs_somme_chasles_et_statistiques_moyennes.md',
    'relation de chasles':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_23_vecteurs_somme_chasles_et_statistiques_moyennes.md',

    // SEMAINE 29 (T3 S7) - Séquence 24 : Triangles isocèle et équilatéral
    'triangles isocèle et équilatéral (propriétés et constructions)':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_24_triangles_isocele_et_equilateral.md',
    'triangle isocèle et triangle équilatéral':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_24_triangles_isocele_et_equilateral.md',
    'propriétés des triangles isocèle et équilatéral':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_24_triangles_isocele_et_equilateral.md',
    'triangle équilatéral (4ème)':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_24_triangles_isocele_et_equilateral.md',

    // SEMAINE 30 (T3 S8) - Séquence 25 : Cercles et Droites (Tangentes et Angles)
    'cercles et droites (tangentes et angles)':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_25_cercles_et_droites_tangentes_et_angles.md',
    'cercles et droites : positions relatives':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_25_cercles_et_droites_tangentes_et_angles.md',
    'tangente à un cercle':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_25_cercles_et_droites_tangentes_et_angles.md',
    'angle inscrit et angle au centre':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_25_cercles_et_droites_tangentes_et_angles.md',

    // SEMAINE 31 (T3 S9) - Séquence 26 : Prisme droit (Aires, Volumes) et Vecteurs
    'prisme droit (patron, aire, volume) et somme vectorielle':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_26_prisme_droit_aires_volumes_et_vecteurs.md',
    'prisme droit : aire et volume':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_26_prisme_droit_aires_volumes_et_vecteurs.md',
    'patron d\'un prisme droit':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_26_prisme_droit_aires_volumes_et_vecteurs.md',
    'opposé et différence de deux vecteurs':
        'assets/cours_rediges/maths/4eme/trimestre_3/sequence_26_prisme_droit_aires_volumes_et_vecteurs.md',

    // SEMAINE 32 (T3 S10) - Intégration Palier 6 & Bilan Annuel
    'palier 6 maths 4ème : bilan annuel et remédiation':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'palier 6 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'semaine 32 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'bilan annuel maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',
    'intégration palier 6 maths 4ème':
        'assets/cours_rediges/maths/4eme/trimestre_3/semaine_32_integration_et_remediation_palier_6_bilan_annuel.md',

    // ==========================================
    // MATHÉMATIQUES 3ÈME - TRIMESTRE 1 (PALIERS 1 & 2)
    // ==========================================
    // SEMAINE 1 (T1 S1) - Séquence 1 : Séries statistiques (Effectifs, Fréquences, Diagrammes)
    'séries statistiques : effectifs, fréquences et diagrammes':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',
    'séries statistiques':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',
    'séries statistiques (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',
    'effectifs et fréquences':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',
    'effectifs cumulés':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',
    'diagrammes statistiques':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_01_series_statistiques_effectifs_et_diagrammes.md',

    // SEMAINE 2 (T1 S2) - Séquences 2 & 3 : Probabilités (A) et Calcul littéral (Identités remarquables)
    'probabilités et calcul littéral : identités remarquables':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_02_probabilites_et_calcul_litteral_identites_remarquables.md',
    'probabilités (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_02_probabilites_et_calcul_litteral_identites_remarquables.md',
    'calcul littéral (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_02_probabilites_et_calcul_litteral_identites_remarquables.md',
    'identités remarquables':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_02_probabilites_et_calcul_litteral_identites_remarquables.md',
    'développement identités remarquables':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_02_probabilites_et_calcul_litteral_identites_remarquables.md',

    // SEMAINE 3 (T1 S3) - Séquences 4 & 5 : Angles inscrits / au centre et Racines carrées (A)
    'angles inscrits, angles au centre et racines carrées':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',
    'angles (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',
    'racines carrées (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',
    'angle inscrit et angle au centre (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',
    'racine carrée':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',
    'carrés parfaits':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_03_angles_inscrits_au_centre_et_racines_carrees.md',

    // SEMAINE 4 (T1 S4) - Séquences 6 & 7 : Factorisation (Identités) et Triangle rectangle (Pythagore & Trigonométrie)
    'factorisation par identités remarquables et triangle rectangle':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'calcul littéral (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'triangle rectangle (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'factorisation identités remarquables':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'théorème de pythagore (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'trigonométrie dans le triangle rectangle':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',
    'cosinus, sinus et tangente':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_04_factorisation_identites_remarquables_et_triangle_rectangle_pythagore.md',

    // SEMAINE 5 (T1 S5) - Intégration Palier 1
    'palier 1 maths 3ème : intégration et remédiation':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_05_integration_et_remediation_palier_1.md',
    'palier 1 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_05_integration_et_remediation_palier_1.md',
    'semaine 5 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_05_integration_et_remediation_palier_1.md',
    'intégration palier 1 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_05_integration_et_remediation_palier_1.md',

    // SEMAINE 6 (T1 S6) - Séquences 8 & 9 : Probabilités (B) et Réciproque de Pythagore
    'probabilités composées et réciproque de pythagore':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',
    'probabilités (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',
    'triangle rectangle (partie b - réciproque)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',
    'réciproque de pythagore (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',
    'contraposée du théorème de pythagore':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',
    'arbres de probabilités':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_05_probabilites_composees_et_reciproque_de_pythagore.md',

    // SEMAINE 7 (T1 S7) - Séquences 10 & 11 : Équations-produits, Inéquations et Translations
    'équations-produits, inéquations et translations':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',
    'calcul littéral (partie c)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',
    'symétries et translation (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',
    'équations-produits nuls (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',
    'inéquations du premier degré (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',
    'translation et parallélogramme':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_06_equations_produits_inequations_et_translations.md',

    // SEMAINE 8 (T1 S8) - Séquences 12 & 13 : Calcul numérique (B) et Propriété de Thalès (A)
    'calcul numérique, fractions, puissances et théorème de thalès':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'calcul numérique (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'propriété de thalès (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'pgcd et fractions irréductibles':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'algorithme d\'euclide':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'théorème de thalès':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',
    'thalès configuration papillon':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_07_calcul_numerique_fractions_puissances_et_theoreme_de_thales.md',

    // SEMAINE 9 (T1 S9) - Séquences 14 & 15 : Statistiques (B) et Pyramides (A)
    'statistiques : moyennes, médianes et pyramides':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'séries statistiques (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'pyramides (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'moyenne pondérée (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'médiane et étendue':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'pyramide régulière : patron et volume':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',
    'volume d\'une pyramide':
        'assets/cours_rediges/maths/3eme/trimestre_1/sequence_08_statistiques_moyennes_medianes_et_pyramides_volumes.md',

    // SEMAINE 10 (T1 S10) - Intégration Palier 2 & Bilan Trimestriel
    'palier 2 maths 3ème : intégration et remédiation':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_10_integration_et_remediation_palier_2.md',
    'palier 2 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_10_integration_et_remediation_palier_2.md',
    'semaine 10 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_10_integration_et_remediation_palier_2.md',
    'bilan t1 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_10_integration_et_remediation_palier_2.md',
    'intégration palier 2 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_1/semaine_10_integration_et_remediation_palier_2.md',

    // ==========================================
    // MATHÉMATIQUES 3ÈME - TRIMESTRE 2 (PALIERS 3 & 4)
    // ==========================================
    // SEMAINE 11 (T2 S1) - Séquences 16 & 17 : Symétrie/Translation et Ensemble des réels
    'symétries, translations et ensemble des nombres réels':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_09_symetries_translations_et_ensemble_des_nombres_reels.md',
    'symétrie et translation (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_09_symetries_translations_et_ensemble_des_nombres_reels.md',
    'ensemble des nombres réels':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_09_symetries_translations_et_ensemble_des_nombres_reels.md',
    'les ensembles de nombres':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_09_symetries_translations_et_ensemble_des_nombres_reels.md',
    'nombres réels et irrationnels':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_09_symetries_translations_et_ensemble_des_nombres_reels.md',

    // SEMAINE 12 (T2 S2) - Séquences 18 & 19 : Réciproque de Thalès et Radicaux conjugués
    'réciproque du théorème de thalès et radicaux conjugués':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',
    'propriété de thalès (partie b - réciproque)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',
    'racines carrées (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',
    'réciproque de thalès':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',
    'expression conjuguée':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',
    'rendre rationnel un dénominateur':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_10_reciproque_de_thales_et_racines_carrees_expression_conjuguee.md',

    // SEMAINE 13 (T2 S3) - Séquences 20 & 21 : Valeur absolue, Distances et Sections de pyramides
    'valeur absolue, distances et sections de pyramides':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'calcul numérique (partie c)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'pyramide (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'valeur absolue':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'distance sur une droite graduée':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'section d\'une pyramide par un plan parallèle à la base':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',
    'coefficients de réduction k k2 k3':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_11_valeurs_absolues_distances_et_sections_de_pyramides.md',

    // SEMAINE 14 (T2 S4) - Séquences 22 & 23 : Intervalles dans R, Encadrements et Ordre
    'intervalles dans r, encadrements et ordre':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',
    'calcul numérique (partie d - intervalles)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',
    'nombres réels (encadrement)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',
    'intervalles dans r':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',
    'intersection et réunion d\'intervalles':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',
    'encadrements et ordre':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_12_intervalles_dans_r_encadrements_et_ordre.md',

    // SEMAINE 15 (T2 S5) - Intégration Palier 3
    'palier 3 maths 3ème : intégration et remédiation':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_15_integration_et_remediation_palier_3.md',
    'palier 3 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_15_integration_et_remediation_palier_3.md',
    'semaine 15 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_15_integration_et_remediation_palier_3.md',
    'intégration palier 3 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_15_integration_et_remediation_palier_3.md',

    // SEMAINE 16 (T2 S6) - Séquences 24 & 25 : Thalès vectoriel et Valeurs remarquables
    'thalès vectoriel, colinéarité et trigonométrie remarquable':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',
    'propriété de thalès (partie c - vecteurs)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',
    'trigonométrie (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',
    'colinéarité de deux vecteurs':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',
    'valeurs trigonométriques remarquables':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',
    'cosinus et sinus 30 45 60':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_13_theoreme_de_thales_vectoriel_et_valeurs_remarquables_trigonometrie.md',

    // SEMAINE 17 (T2 S7) - Séquences 26 & 27 : Polygones réguliers et Systèmes d'inéquations
    'polygones réguliers inscrits et systèmes d\'inéquations':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',
    'angles (partie b) (3ème)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',
    'équations, inéquations dans r (partie a)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',
    'polygones réguliers inscrits':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',
    'hexagone et octogone réguliers':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',
    'systèmes d\'inéquations dans r':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_14_polygones_reguliers_inscrits_et_systemes_dinequations.md',

    // SEMAINE 18 (T2 S8) - Séquences 28 & 29 : Trigonométrie appliquée et Coordonnées de vecteurs
    'trigonométrie appliquée, distances inaccessibles et coordonnées':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',
    'trigonométrie (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',
    'vecteurs (colinéarité, thalès)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',
    'distances inaccessibles par visées':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',
    'coordonnées d\'un vecteur':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',
    'distance dans un repère orthonormé':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_15_trigonometrie_distances_inaccessibles_et_colinearite_vectorielle.md',

    // SEMAINE 19 (T2 S9) - Séquences 30 & 31 : Problèmes du premier degré et Troncs de pyramides
    'problèmes du premier degré et troncs de pyramides':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',
    'équations, inéquations (partie b)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',
    'pyramide (partie c)':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',
    'résolution de problèmes en 4 étapes':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',
    'tronc de pyramide':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',
    'volume d\'un tronc de pyramide':
        'assets/cours_rediges/maths/3eme/trimestre_2/sequence_16_problemes_equations_inequations_et_tronc_de_pyramide.md',

    // SEMAINE 20 (T2 S10) - Intégration Palier 4 & Bilan Trimestriel
    'palier 4 maths 3ème : intégration et remédiation':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_20_integration_et_remediation_palier_4.md',
    'palier 4 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_20_integration_et_remediation_palier_4.md',
    'semaine 20 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_20_integration_et_remediation_palier_4.md',
    'bilan t2 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_20_integration_et_remediation_palier_4.md',
    'intégration palier 4 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_2/semaine_20_integration_et_remediation_palier_4.md',

    // =========================================================================
    // MATHÉMATIQUES 3ÈME - TRIMESTRE 3 (PALIERS 5 & 6) - IPN GABON 2026-2027
    // =========================================================================

    // SEMAINE 21 (T3 S1) - Séquences 32 & 33 : Coordonnées de vecteurs et fonctions affines
    'coordonnées de vecteurs et fonctions linéaires et affines':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_17_coordonnees_de_vecteurs_et_fonctions_affines.md',
    'coordonnées de vecteurs et fonctions affines':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_17_coordonnees_de_vecteurs_et_fonctions_affines.md',
    'vecteurs et fonctions affines':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_17_coordonnees_de_vecteurs_et_fonctions_affines.md',
    'fonctions linéaires et affines':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_17_coordonnees_de_vecteurs_et_fonctions_affines.md',

    // SEMAINE 22 (T3 S2) - Séquences 34 & 35 : Équations réduites de droites et parallélisme
    'équations réduites de droites et droites parallèles':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_18_equations_de_droites_et_droites_paralleles.md',
    'équations de droites et droites parallèles':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_18_equations_de_droites_et_droites_paralleles.md',
    'équations de droites':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_18_equations_de_droites_et_droites_paralleles.md',
    'droites parallèles et sécantes':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_18_equations_de_droites_et_droites_paralleles.md',

    // SEMAINE 23 (T3 S3) - Séquences 36 & 37 & 38 : Systèmes d'équations et Trigonométrie (tangente)
    'systèmes d\'équations linéaires et trigonométrie : tangente':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_19_systemes_dequations_et_trigonometrie_tangente.md',
    'systèmes d\'équations et trigonométrie tangente':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_19_systemes_dequations_et_trigonometrie_tangente.md',
    'systèmes d\'équations et trigonométrie':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_19_systemes_dequations_et_trigonometrie_tangente.md',
    'tangente et systèmes d\'équations':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_19_systemes_dequations_et_trigonometrie_tangente.md',
    'tangente dans le triangle rectangle':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_19_systemes_dequations_et_trigonometrie_tangente.md',

    // SEMAINE 24 (T3 S4) - Séquences 39 & 40 & 41 : Cônes de révolution, patrons et résolution graphique
    'cônes de révolution, patrons et résolution graphique':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_20_cones_de_revolution_patrons_et_resolution_graphique.md',
    'cônes de révolution et résolution graphique':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_20_cones_de_revolution_patrons_et_resolution_graphique.md',
    'patron d\'un cône de révolution':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_20_cones_de_revolution_patrons_et_resolution_graphique.md',
    'résolution graphique de systèmes':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_20_cones_de_revolution_patrons_et_resolution_graphique.md',

    // SEMAINE 25 (T3 S5) - Palier 5 Intégration et Remédiation
    'palier 5 maths 3ème : intégration et remédiation':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_25_integration_et_remediation_palier_5.md',
    'palier 5 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_25_integration_et_remediation_palier_5.md',
    'intégration et remédiation palier 5':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_25_integration_et_remediation_palier_5.md',
    'intégration palier 5 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_25_integration_et_remediation_palier_5.md',

    // SEMAINE 26 (T3 S6) - Séquences 42 & 43 : Volumes de cônes, troncs et facteurs premiers
    'volumes de cônes, troncs de cônes et décomposition en facteurs premiers':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_21_cones_volumes_et_decomposition_en_facteurs_premiers.md',
    'volumes de cônes et décomposition en facteurs premiers':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_21_cones_volumes_et_decomposition_en_facteurs_premiers.md',
    'volume du cône et décomposition en facteurs premiers':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_21_cones_volumes_et_decomposition_en_facteurs_premiers.md',
    'troncs de cônes et facteurs premiers':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_21_cones_volumes_et_decomposition_en_facteurs_premiers.md',

    // SEMAINE 27 (T3 S7) - Séquences 44 & 45 : Arithmétique (PPCM) et bilan de statistiques
    'arithmétique : ppcm et bilan de statistiques':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_22_statistiques_bilan_et_arithmetique_ppcm.md',
    'arithmétique ppcm et bilan de statistiques':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_22_statistiques_bilan_et_arithmetique_ppcm.md',
    'ppcm et statistiques bilan':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_22_statistiques_bilan_et_arithmetique_ppcm.md',
    'statistiques bilan et ppcm':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_22_statistiques_bilan_et_arithmetique_ppcm.md',

    // SEMAINE 28 (T3 S8) - Séquences 46 & 47 : Problèmes de systèmes et fonctions affines appliquées
    'problèmes concrets de systèmes et fonctions affines appliquées':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_23_problemes_de_systemes_et_fonctions_affines_appliquees.md',
    'problèmes de systèmes et fonctions affines appliquées':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_23_problemes_de_systemes_et_fonctions_affines_appliquees.md',
    'problèmes de systèmes et fonctions affines':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_23_problemes_de_systemes_et_fonctions_affines_appliquees.md',
    'fonctions affines appliquées':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_23_problemes_de_systemes_et_fonctions_affines_appliquees.md',

    // SEMAINE 29 (T3 S9) - Séquence 48 : Transformations du plan (homothéties et rotations)
    'transformations du plan : homothéties et rotations':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_24_homotheties_et_rotations_du_plan.md',
    'transformations du plan homothéties et rotations':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_24_homotheties_et_rotations_du_plan.md',
    'homothéties et rotations du plan':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_24_homotheties_et_rotations_du_plan.md',
    'homothéties et rotations':
        'assets/cours_rediges/maths/3eme/trimestre_3/sequence_24_homotheties_et_rotations_du_plan.md',

    // SEMAINE 30 (T3 S10) - Palier 6 & Bilan Annuel BEPC
    'palier 6 maths 3ème : intégration et bilan annuel bepc':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_30_integration_et_remediation_palier_6_bilan_annuel_bepc.md',
    'palier 6 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_30_integration_et_remediation_palier_6_bilan_annuel_bepc.md',
    'intégration palier 6 maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_30_integration_et_remediation_palier_6_bilan_annuel_bepc.md',
    'bilan annuel bepc maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_30_integration_et_remediation_palier_6_bilan_annuel_bepc.md',
    'épreuve type bepc maths 3ème':
        'assets/cours_rediges/maths/3eme/trimestre_3/semaine_30_integration_et_remediation_palier_6_bilan_annuel_bepc.md',
  };

  static bool _assetMatchesDiscipline(String assetPath, String normalizedDisc) {
    if (normalizedDisc.isEmpty) return true;
    if (normalizedDisc.contains('philo')) {
      return assetPath.startsWith('assets/courses/') ||
          assetPath.startsWith('assets/methodologie/');
    }
    if (normalizedDisc == 'maths' || normalizedDisc.contains('math')) {
      return assetPath.startsWith('assets/cours_rediges/maths/');
    }
    if (normalizedDisc == 'pc' ||
        normalizedDisc.contains('physique') ||
        normalizedDisc.contains('chimie')) {
      return assetPath.startsWith('assets/cours_rediges/physique_chimie/');
    }
    if (normalizedDisc == 'svt' ||
        normalizedDisc.contains('bio') ||
        normalizedDisc.contains('terre')) {
      return assetPath.startsWith('assets/cours_rediges/svt/');
    }
    if (normalizedDisc == 'francais' || normalizedDisc == 'français') {
      return assetPath.startsWith('assets/cours_rediges/francais/') ||
          assetPath.startsWith('assets/ipn/francais/');
    }
    // Toute autre discipline explicite (Histoire-Géo, SES, Éco familiale,
    // Arts & Sport, filières techniques...) ne doit jamais résoudre vers
    // un cours de Philosophie ou d'une autre matière.
    return false;
  }

  /// Notions autonomes restant à rédiger (`to_draft`).
  /// Vide depuis la rédaction complète des 14 notions autonomes IPN.
  static const Set<String> philoToDraftStandaloneNotions = {};

  static String _normalizePhiloSerieKey(String? serie) {
    final s = (serie ?? '').trim().toUpperCase();
    if (s.isEmpty || s.startsWith('A')) return 'A';
    if (s == 'B' || s.startsWith('B ') || s == 'SES') return 'B';
    if (s.contains('STMG') ||
        s.contains('CFE') ||
        s.contains('CGRH') ||
        s.contains('GSI') ||
        s.contains('MERCATIQUE') ||
        RegExp(r'^G[1-3]\b').hasMatch(s)) {
      return 'STMG';
    }
    if (s.contains('PRO') ||
        s.contains('TCG') ||
        s.contains('TGA') ||
        s.contains('STG') ||
        s.contains('CET')) {
      return 'PRO';
    }
    if (s.contains('SI') ||
        s.contains('STI') ||
        s.contains('STL') ||
        s.contains('BIOTECH') ||
        s.contains('SPCL') ||
        s == 'TI' ||
        RegExp(r'^F[1-4]\b').hasMatch(s)) {
      return 'SI';
    }
    if (s.startsWith('C') || s.startsWith('D') || s.startsWith('S')) {
      return 'CD';
    }
    return 'A';
  }

  /// Résout l'introduction de segment ou générale strictement conforme au
  /// programme officiel IPN de la paire `(niveau, serie)`.
  static String? resolvePhiloIntroAssetPath({
    required String notion,
    required String niveau,
    required String? serie,
  }) {
    final n = notion.trim().toLowerCase();
    final isIntro = n.startsWith('introduction au segment') ||
        n.startsWith('introduction générale') ||
        n.startsWith('introduction generale');
    if (!isIntro) return null;

    final lvl = niveau.trim().toLowerCase();
    final isPremiere = lvl.contains('1') || lvl.contains('prem');
    final s = _normalizePhiloSerieKey(serie);

    if (isPremiere) {
      if (n.startsWith('introduction générale') ||
          n.startsWith('introduction generale')) {
        switch (s) {
          case 'B':
            return 'assets/courses/intro_generale_1ere_b.md';
          case 'CD':
          case 'SI':
            return 'assets/courses/introduction_generale_s.md';
          case 'STMG':
            return 'assets/courses/intro_generale_1ere_stmg.md';
          case 'PRO':
            return 'assets/courses/intro_generale_1ere_pro.md';
          default:
            return 'assets/courses/introduction_generale.md';
        }
      }
      if (n.contains('philosophie') && !n.contains('mythe')) {
        return 'assets/courses/philosophie_1ere_stmg.md';
      }
      if (n.contains('mythe et philosophie')) {
        return s == 'STMG'
            ? 'assets/courses/philosophie_1ere_stmg.md'
            : 'assets/courses/mythe_et_philosophie.md';
      }
      if (n.contains('croyance et savoir')) {
        switch (s) {
          case 'B':
            return 'assets/courses/croyance_et_savoir_1ere_b.md';
          case 'CD':
          case 'SI':
            return 'assets/courses/croyance_et_savoir_1ere_s.md';
          case 'STMG':
            return 'assets/courses/croyance_et_savoir_1ere_stmg.md';
          case 'PRO':
            return 'assets/courses/croyance_et_savoir_1ere_pro.md';
          default:
            return 'assets/courses/croyance_et_savoir.md';
        }
      }
      if (n.contains('être et pensée') || n.contains('etre et pensee')) {
        switch (s) {
          case 'STMG':
            return 'assets/courses/etre_et_pensee_1ere_stmg.md';
          case 'PRO':
            return 'assets/courses/etre_et_pensee_1ere_pro.md';
          default:
            return 'assets/courses/etre_et_pensee.md';
        }
      }
      if (n.contains('le monde et les valeurs')) {
        switch (s) {
          case 'B':
            return 'assets/courses/le_monde_et_les_valeurs_1ere_b.md';
          case 'CD':
          case 'SI':
          case 'PRO':
            return 'assets/courses/le_monde_et_les_valeurs_1ere_s_pro.md';
          case 'STMG':
            return 'assets/courses/le_monde_et_les_valeurs_1ere_stmg.md';
          default:
            return 'assets/courses/le_monde_et_les_valeurs.md';
        }
      }
      if (n.contains('science et vérité') || n.contains('science et verite')) {
        return s == 'PRO'
            ? 'assets/courses/science_et_verite_1ere_pro.md'
            : 'assets/courses/science_et_verite.md';
      }
      return null;
    }

    // Terminale
    if (n.startsWith('introduction générale') ||
        n.startsWith('introduction generale')) {
      switch (s) {
        case 'B':
          return 'assets/courses/intro_generale_tle_b.md';
        case 'CD':
          return 'assets/courses/introduction_generale_cd.md';
        case 'SI':
          return 'assets/courses/intro_generale_tle_si.md';
        case 'STMG':
          return 'assets/courses/intro_generale_tle_stmg.md';
        case 'PRO':
          return 'assets/courses/intro_generale_tle_pro.md';
        default:
          return 'assets/courses/introduction_generale_a.md';
      }
    }
    if (n.contains('individu et la société') ||
        n.contains('individu et la societe')) {
      switch (s) {
        case 'STMG':
          return 'assets/courses/individu_et_societe_tle_stmg.md';
        case 'PRO':
          return 'assets/courses/individu_et_societe_tle_pro.md';
        default:
          return 'assets/courses/individu_et_societe.md';
      }
    }
    if (n.contains('culture et civilisation')) {
      switch (s) {
        case 'B':
          return 'assets/courses/culture_et_civilisation_tle_b.md';
        case 'CD':
        case 'SI':
          return 'assets/courses/culture_et_civilisation_tle_cd_si.md';
        case 'STMG':
          return 'assets/courses/culture_et_civilisation_tle_stmg.md';
        case 'PRO':
          return 'assets/courses/culture_et_civilisation_tle_pro.md';
        default:
          return 'assets/courses/culture_et_civilisation.md';
      }
    }
    if (n.contains('relatif et l\'absolu') ||
        n.contains('relatif et l absolu')) {
      switch (s) {
        case 'B':
          return 'assets/courses/relatif_et_absolu_tle_b.md';
        case 'CD':
        case 'SI':
          return 'assets/courses/relatif_et_absolu_tle_cd_si.md';
        case 'STMG':
          return 'assets/courses/relatif_et_absolu_tle_stmg.md';
        case 'PRO':
          return 'assets/courses/relatif_et_absolu_tle_pro.md';
        default:
          return 'assets/courses/relatif_et_absolu.md';
      }
    }
    if (n.contains('raison et le réel') || n.contains('raison et le reel')) {
      switch (s) {
        case 'B':
          return 'assets/courses/raison_et_reel_tle_b.md';
        case 'CD':
        case 'SI':
          return 'assets/courses/raison_et_reel_tle_cd_si.md';
        case 'STMG':
        case 'PRO':
          return 'assets/courses/raison_et_reel_tle_stmg_pro.md';
        default:
          return 'assets/courses/raison_et_reel.md';
      }
    }
    if (n.contains('politique et la morale')) {
      switch (s) {
        case 'B':
          return 'assets/courses/politique_et_morale_tle_b.md';
        case 'CD':
        case 'SI':
          return 'assets/courses/politique_et_morale_tle_cd_si.md';
        case 'STMG':
        case 'PRO':
          return 'assets/courses/politique_et_morale_tle_stmg_pro.md';
        default:
          return 'assets/courses/politique_et_morale.md';
      }
    }
    return null;
  }

  /// Toutes les introductions de segment/générales disposent désormais d'un
  /// texte strictement aligné sur le programme officiel IPN de chaque série.
  static bool isPhiloIntroConformingForSerie({
    required String notion,
    required String niveau,
    required String serie,
  }) =>
      true;

  /// Indique si une notion/introduction de philosophie est marquée `to_draft`
  /// (contenu à rédiger ultérieurement, sans héritage d'une autre série).
  static bool isPhiloToDraft(
    String notion, {
    String niveau = '',
    String? serie,
  }) {
    final normalized = notion.trim().toLowerCase();
    return philoToDraftStandaloneNotions.contains(normalized);
  }

  /// Résolution intelligente et tolérante du chemin d'accès au cours
  static String resolveAssetPath(
    String notion, {
    String niveau = '',
    String? discipline,
    String? serie,
  }) {
    final normalized = notion.trim().toLowerCase();
    final lvl = niveau.trim().toLowerCase();
    final normalizedDisc = discipline?.trim().toLowerCase() ?? '';

    if (normalizedDisc == 'francais' || normalizedDisc == 'français') {
      // 1. Vérification prioritaire si un cours rédigé spécifique existe
      final exactFr = courseAssets[normalized];
      if (exactFr != null && _assetMatchesDiscipline(exactFr, 'francais')) {
        return exactFr;
      }
      for (final entry in courseAssets.entries) {
        if (!_assetMatchesDiscipline(entry.value, 'francais')) continue;
        if (entry.key.toLowerCase() == normalized ||
            (normalized.contains('types de phrases') && entry.key.contains('types de phrases'))) {
          return entry.value;
        }
      }

      final progression = lvl.contains('6') ? '6eme'
          : lvl.contains('5') ? '5eme'
          : lvl.contains('4') ? '4eme'
          : lvl.contains('3') ? '3eme'
          : (lvl.contains('2') || lvl.contains('sec')) ? '2nde'
          : (lvl.contains('1') || lvl.contains('prem')) ? '1ere'
          : (lvl.contains('tle') || lvl.contains('term')) ? 'tle'
          : null;
      if (progression != null) {
        return 'assets/ipn/francais/progression_$progression.md';
      }
      return placeholder;
    }

    // Garde hermétique pour les langues vivantes & nationales :
    // correspondance exacte uniquement, sinon repli immédiat vers placeholder.md
    // pour éviter toute collision avec la Philosophie ou les Sciences.
    if (_languageDisciplines.contains(normalizedDisc)) {
      final exactLang = courseAssets[normalized];
      if (exactLang != null &&
          !exactLang.startsWith('assets/courses/') &&
          !exactLang.startsWith('assets/methodologie/')) {
        return exactLang;
      }
      return placeholder;
    }

    final isPhiloRequest = normalizedDisc.contains('philo') ||
        (normalizedDisc.isEmpty &&
            (lvl == '1ère' ||
                lvl == '1ere' ||
                lvl == 'tle' ||
                lvl.contains('terminale') ||
                lvl.contains('première') ||
                lvl.contains('premiere')));

    // Résolution prioritaire des introductions de segment / générales par (niveau, série)
    if (isPhiloRequest) {
      final introAsset = resolvePhiloIntroAssetPath(
        notion: notion,
        niveau: niveau,
        serie: serie,
      );
      if (introAsset != null) {
        return introAsset;
      }
    }

    // Garde stricte de conformité IPN par série (Zéro héritage trompeur de la série A)
    if (isPhiloRequest &&
        isPhiloToDraft(notion, niveau: niveau, serie: serie)) {
      return placeholder;
    }

    // Résolution dédiée et isolée par filière pour la Physique-Chimie Lycée (2nde S -> Terminale C/SI et D)
    if (normalizedDisc == 'pc' &&
        (lvl.contains('2') ||
            lvl.contains('sec') ||
            lvl.contains('1') ||
            lvl.contains('prem') ||
            lvl.contains('tle') ||
            lvl.contains('term'))) {
      final track = resolvePcTrack(niveau, serie: serie);
      final trackAssets = pcLyceeAssetsByTrack[track];
      if (trackAssets != null) {
        final exact = trackAssets[normalized];
        if (exact != null) return exact;
        final partial = trackAssets.entries.firstWhere(
          (e) =>
              e.key == normalized ||
              (e.key.length >= 6 &&
                  (normalized.contains(e.key) || e.key.contains(normalized))),
          orElse: () => const MapEntry('', ''),
        );
        if (partial.value.isNotEmpty) return partial.value;
      }
    }

    // Résolution dédiée et isolée par filière pour les Mathématiques (6ème -> Terminale C/SI)
    if (normalizedDisc == 'maths') {
      final track = resolveMathsTrack(niveau, serie: serie);
      final trackAssets = mathsAssetsByTrack[track];
      if (trackAssets != null) {
        final exact = trackAssets[normalized];
        if (exact != null) return exact;
        final partial = trackAssets.entries.firstWhere(
          (e) =>
              e.key == normalized ||
              (e.key.length >= 6 &&
                  (normalized.contains(e.key) || e.key.contains(normalized))),
          orElse: () => const MapEntry('', ''),
        );
        if (partial.value.isNotEmpty) return partial.value;
      }
    }

    // Résolution dédiée et isolée par filière pour la SVT (6ème -> Terminale C & D)
    if (normalizedDisc == 'svt' ||
        normalizedDisc.contains('bio') ||
        normalizedDisc.contains('terre')) {
      final svtPath = SvtCourseCatalog.resolveAssetPath(
        notion,
        niveau: niveau,
        serie: serie,
      );
      if (svtPath != null) return svtPath;
    }

    // Désambiguïsations prioritaires de niveau (ex: Collège 3ème vs 4ème vs 5ème)
    if (normalizedDisc.isEmpty || normalizedDisc == 'maths') {
      if (normalized == "angles (partie b)") {
        if (lvl.contains('3')) return courseAssets["angles (partie b) (3ème)"] ?? placeholder;
        return courseAssets["angles (partie b) (4ème)"] ?? placeholder;
      }
      if (normalized == "symétries et translations (partie a)" || normalized == "symetries et translations (partie a)") {
        if (lvl.contains('3')) return courseAssets["symétries et translations (partie a) (3ème)"] ?? placeholder;
        return courseAssets["symétries et translations (partie a) (4ème)"] ?? placeholder;
      }
    }
    if (normalizedDisc.isEmpty || normalizedDisc == 'pc') {
      if (normalized == "mouvement d'un solide" ||
          normalized == "mouvement d un solide" ||
          normalized == "le mouvement d'un solide" ||
          normalized == "le mouvement d un solide") {
        if (lvl.contains('5')) return courseAssets["mouvement d'un solide (5ème)"] ?? placeholder;
        return courseAssets["le mouvement d'un solide"] ?? placeholder;
      }
      if (normalized.contains("réactions chimiques") || normalized.contains("reactions chimiques")) {
        if (lvl.contains('3')) return courseAssets["étude de quelques réactions chimiques (3ème)"] ?? placeholder;
        return courseAssets["étude de quelques réactions chimiques"] ?? placeholder;
      }
      if (normalized == "le son" || normalized == "son") {
        if (lvl.contains('3')) return courseAssets["le son (3ème)"] ?? placeholder;
        if (lvl.contains('4')) return courseAssets["le son (4ème)"] ?? placeholder;
        return courseAssets["son"] ?? placeholder;
      }
    }

    // 1. Correspondance exacte respectant strictement la discipline demandée
    String matchingKey = courseAssets.keys.firstWhere(
      (key) =>
          key.toLowerCase() == normalized &&
          _assetMatchesDiscipline(courseAssets[key] ?? '', normalizedDisc),
      orElse: () => '',
    );

    // 2. Correspondance tolérante (inclusion mutuelle sécurisée sans collision inter-disciplinaire)
    if (matchingKey.isEmpty) {
      matchingKey = courseAssets.keys.firstWhere(
        (key) {
          final kLower = key.toLowerCase();
          // Interdire l'inclusion partielle sur des clés trop courtes (ex: 'son' dans 'la foi et la raison')
          if (kLower.length < 6) return false;
          final assetPath = courseAssets[key] ?? '';
          if (!_assetMatchesDiscipline(assetPath, normalizedDisc)) {
            return false;
          }
          if (isPhiloRequest &&
              !assetPath.startsWith('assets/courses/') &&
              !assetPath.startsWith('assets/methodologie/')) {
            return false;
          }
          return normalized.contains(kLower) || kLower.contains(normalized);
        },
        orElse: () => '',
      );
    }

    return matchingKey.isNotEmpty ? courseAssets[matchingKey]! : placeholder;
  }
}
