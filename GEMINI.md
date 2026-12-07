# Charte éditoriale des cours de philosophie PhiloPocket

Ces règles s'appliquent impérativement à toute rédaction, refonte ou révision des cours de philosophie dans `philo_pocket/assets/courses/*.md` :

1. **Longueur maximale (2,5 pages A4)** : De l'Introduction à la Conclusion incluses (hors Fiche pédagogique, Textes antithétiques et Bibliographie), chaque cours doit tenir sur **2,5 pages A4 maximum en Times New Roman, police 12**, soit environ **950 à 1 100 mots maximum**.
2. **Force illustrative sans redondance** : Dans chaque bloc d'argumentation, `**[Exemple]**` et `**[Citation]**` ne sont **pas obligatoires en même temps** ; choisir l'un ou l'autre selon sa force illustrative et éviter toute répétition entre `**[Explication]**`, `**[Approfondissement]**` et la glose.
3. **Prose fluide sans parenthèses** : Zéro parenthèse superflue dans `## 2. Trame du Cours` et dans les `Objectifs Spécifiques` ; refondre naturellement étymologies, dates et titres d'œuvres dans les phrases.
4. **Ordre chronologique strict** : Respecter rigoureusement la chronologie des auteurs et traditions ; intégrer les philosophes africains (Théophile Obenga, Paulin Hountondji, Cheikh Anta Diop, etc.) à leur juste place historique, sans jamais les intercaler dans le désordre avant des penseurs antérieurs.
5. **Sources vérifiées et bibliographie synchronisée** : Vérifier les citations et extraits canoniques dans la bibliothèque mémoire centralisée (`C:\Users\NVT\Documents\Memoire_Centralise\Corpus_Numerique\`, y compris `Oeuvres_Acces_Libre\`, en lecture seule sauf demande explicite) et `philo_pocket\assets\books\`, s'assurer que chaque citation prouve directement son sous-argument, conserver les deux *Textes Antithétiques* intégraux, et n'inscrire dans `## 4. Bibliographie` que les auteurs effectivement mobilisés dans le cours.
6. **Explication systématique des citations** : Toujours faire suivre immédiatement chaque `**[Citation]**` d'une phrase claire, limpide et sans redondance qui en éclaire le sens philosophique pour l'élève.
7. **Rôle strict de `**[Explication]**` et `**[Approfondissement]**`** : Ne jamais confondre `**[Explication]**` ni `**[Approfondissement]**` avec une citation ou un catalogue de références d'auteurs. `**[Explication]**` clarifie l'idée de l'argument, et `**[Approfondissement]**` est **le lieu de la justification rationnelle** où l'on montre explicitement **en quoi l'argument convoqué justifie la thèse de la partie**. Les citations et références d'auteurs relèvent du moment d'illustration (`**[Citation]**` ou `**[Exemple]**`).
8. **Clarté conceptuelle et périmètre notionnel** : Définir brièvement et sans parenthèse tout terme scientifique ou technique dès sa première apparition pour un élève de Terminale, et ne jamais déborder sur une autre notion autonome du programme.

# Architecture des expériences interactives PhiloPocket (Mythes 3D & Labo Philo-Sciences)

Ces règles s'appliquent à toute évolution des écrans, services ou modèles liés aux expériences immersives et projets scientifiques de `philo_pocket` :

1. **Séparation stricte des 3 catalogues** :
   - **Mythes 3D** (`PhiloMyth` / `PhiloMythService`) : immersion narrative et décryptage symbolique étape par étape.
   - **Labo Philo-Sciences** (`PhiloScienceProject` / `PhiloScienceProjectService`) : matérialisation scientifique interactive + protocole de maquette réelle.
   - **Simulations PC/SVT** (`SimulationService`) : réservé exclusivement aux sciences physiques et SVT (ne jamais y remettre de mythes philosophiques).
2. **Contrôle de palier unifié** : Toujours vérifier l'accès aux ateliers, mythes 3D et projets via `SubscriptionTier.fromDbValue(...).canAccessTP` (palier Aristote / Confort), jamais par comparaison de chaîne brute (`_tier == 'gratuit'`).
3. **Zéro bouton mort & résolution dynamique** : Ne jamais ajouter de liste de mots-clés codés en dur dans `CourseViewerScreen` (résoudre dynamiquement via `PhiloMythService`, `PhiloScienceProjectService` et `SimulationService`), et ne jamais laisser de `SnackBar` *« en cours de construction »* dans `TpScreen`.
4. **Rendu Anime 2.5D hors-ligne prioritaire pour les Mythes** : Pour le Théâtre des Mythes, privilégier un rendu **Cinéma Anime / Manga 2.5D** hors-ligne (`InteractiveMythAnimeStage` : planches 16:9 compressées dans `assets/myths/` ≤ 120 Ko/scène + parallaxe 2.5D et particules Flutter), en gardant le schéma 3D `InteractiveMyth3DCanvas` comme vue secondaire / repli. Conserver les mini-labos `CustomPainter` (`PhiloScienceLabWidget`) pour le Labo Philo-Sciences et `model3dUrl` (`.glb`) en complément optionnel.
5. **Sources canoniques vérifiées** : Appuyer chaque mythe ou expérience philosophique sur les textes vérifiés de `C:\Users\NVT\Documents\Memoire_Centralise\Corpus_Numerique\`, `philo_pocket\assets\books\` et `C:\Users\NVT\Documents\mytho-sophia\`.
6. **Validation visuelle sur pièces** : Pour toute évolution esthétique ou graphique majeure (nouveau style de scène, refonte visuelle d'écran), présenter un aperçu concret (captures Avant/Après ou planche pilote dans un artefact) avant de demander validation ou de généraliser à tout le catalogue.
