## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

Cette séquence s'inscrit dans les programmes officiels de l'Institut Pédagogique National (IPN) du Gabon. Elle mobilise des situations concrètes issues de l'environnement économique, scientifique et socioculturel gabonais pour donner du sens aux apprentissages.


---

## II. Cours structuré et Savoirs fondamentaux

# PALIER 02 : INTÉGRATION ET REMÉDIATION (4ème)
### Discipline : Physique-Chimie — Trimestre 1
### Programme Officiel IPN Gabon — Approche Par les Compétences (APC)
**Niveau :** Classe de 4ème  
**Volume horaire :** 2 heures (Semaine 13 - Bilan du 1er Trimestre)  
**Notions intégrées :**
- Séquence 03 : Tension et intensité électriques (lois en série et en dérivation)
- Séquence 04 : La tension alternative sinusoïdale (T, f, Umax, Ueff, secteur SEEG)
- Séquence 05 : Le redressement d'une tension alternative (diode, pont de diodes, lissage)

---

# I. FICHE DE GESTION DU PALIER D'INTÉGRATION

| CADRE PÉDAGOGIQUE DU PALIER 2 |
| :--- |
| **Objectif d'Intégration du Palier :** L'apprenant doit être capable de mobiliser de façon articulée les lois des circuits électriques (série et dérivation), les caractéristiques d'une tension alternative (T, f, Umax, Ueff) et les principes du redressement pour analyser un dispositif d'alimentation électrique, résoudre un dysfonctionnement et concevoir un circuit adapté à des besoins réels. |
| **Durée globale :** 2 heures (120 minutes) |
| **Organisation didactique :**<br>• Phase 1 : Réactivation transversale des lois et formules clés du trimestre (20 min).<br>• Phase 2 : Épreuve d'intégration sommative individuelle (50 min).<br>• Phase 3 : Bilan diagnostique, correction collective critériée et activités de remédiation ciblée (50 min). |

---

# II. SYNTHÈSE INTÉGRATIVE DU TRIMESTRE 1

### 1. Formulaire récapitulatif des grandeurs et lois

| Domaine | Grandeur ou Loi | Formule fondamentale | Unités et remarques |
| :--- | :--- | :---: | :--- |
| **Circuits Série** | Loi d'unicité de I<br>Loi d'additivité de U | **I = I1 = I2 = ...**<br>**U = U1 + U2 + ...** | I en Ampères (A)<br>U en Volts (V) |
| **Circuits Dérivation** | Loi d'unicité de U<br>Loi des nœuds (additivité de I) | **U = U1 = U2 = ...**<br>**I = I1 + I2 + ...** | U identique sur toutes les branches<br>I_totale = somme des courants dérivés |
| **Oscilloscope** | Période T<br>Tension maximale Umax | **T = X × Sh**<br>**Umax = Y × Sv** | X en div, Sh en s/div ou ms/div (1 ms = 0,001 s)<br>Y en div, Sv en V/div |
| **Fréquence** | Fréquence f | **f = 1 / T** | f en Hertz (Hz), T impérativement en secondes (s) |
| **Tension efficace** | Relation Umax / Ueff | **Umax = Ueff × 1,414**<br>**Ueff = Umax / 1,414** | Ueff mesurée au voltmètre en position AC |
| **Redressement** | Simple alternance<br>Double alternance<br>Lissage | 1 diode<br>Pont de 4 diodes<br>Condensateur en parallèle | Supprime l'alternance négative<br>Redresse les deux alternances (f_ondulation = 2 × f)<br>Fournit une tension quasi continue |

---

# III. ÉPREUVE SOMMATIVE DU 1ER TRIMESTRE (SITUATION COMPLEXE)

### Contexte
Dans la réserve naturelle de la Lopé, une station météorologique et de surveillance de la faune est alimentée par une petite turbine hydroélectrique installée sur une cascade.  
Cette turbine entraîne un alternateur qui produit une tension alternative sinusoïdale.

Les équipements de la station comprennent :
1. Un éclairage extérieur composé de deux projecteurs identiques P1 et P2 de tension nominale 12 V alternatif chacun, branchés en série sur la sortie directe de l'alternateur.
2. Un système informatique et des balises radio qui exigent impérativement une alimentation en **tension continue de 12 V**, consommant une intensité de **1,5 A**.

Pour alimenter les balises radio, le technicien utilise un bloc convertisseur comportant un transformateur, un pont de 4 diodes de Graetz et un condensateur de lissage de forte capacité.

L'éco-garde stagiaire effectue des contrôles de routine :
- Sur l'oscilloscope branché aux bornes de l'alternateur (sortie brute) :
  - Sensibilité verticale : Sv = 10 V/div. La hauteur de la crête est Y = 2,4 divisions.
  - Sensibilité horizontale : Sh = 10 ms/div. Une période complète occupe X = 2 divisions.
- Aux bornes des projecteurs en série P1 et P2 : le voltmètre AC mesure 12 V aux bornes de P1 et 12 V aux bornes de P2.
- À la sortie du bloc convertisseur : les balises radio cessent brutalement de fonctionner. Le voltmètre en mode continu indique une tension nulle (0 V). En inspectant le pont de Graetz, l'éco-garde constate qu'une des diodes est noircie et coupée (brûlée).

Le responsable de la station demande à l'éco-garde de rédiger le rapport technique complet d'expertise.

### Tâches demandées
1. **Caractérisation de la tension de l'alternateur :**
   - Calculer la période T (en ms puis en s) et la fréquence f (en Hz) de la tension produite par la turbine.
   - Calculer la tension maximale Umax de l'alternateur.
   - En déduire la tension efficace Ueff délivrée par l'alternateur. Vérifier si cette tension est cohérente avec le bon fonctionnement des deux projecteurs P1 et P2 branchés en série.
2. **Diagnostic du bloc convertisseur continu :**
   - Décrire les étapes successives de transformation de la tension à l'intérieur du convertisseur (rôle du pont de diodes et du condensateur).
   - Expliquer pourquoi la panne d'une seule diode dans le pont de Graetz a pu interrompre l'alimentation continue des balises radio.
3. **Plan de réparation et sécurité :**
   - Proposer une solution immédiate pour réparer le convertisseur et garantir la continuité de l'enregistrement des données scientifiques de la Lopé.
   - Rappeler deux règles essentielles de sécurité lors de travaux de maintenance sur un circuit sous tension.

---

### Barème critérié de notation (20 points)

| Critères d'évaluation | Indicateurs observables | Points |
| :--- | :--- | :---: |
| **C1. Pertinence** | • Bonne extraction des données techniques de l'oscillogramme.<br>• Application rigoureuse des lois des circuits et de l'alternatif.<br>• Diagnostic pertinent de la panne électronique. | **6 pts**<br>(2 pts / ind) |
| **C2. Utilisation des outils** | • Calcul de T = 2 × 10 = 20 ms = 0,02 s ; f = 1 / 0,02 = 50 Hz.<br>• Calcul de Umax = 2,4 × 10 = 24 V ; Ueff = 24 / 1,414 ≈ 17 V (ou vérification avec 12 V + 12 V = 24 V en crête).<br>• Justification de l'additivité des tensions sur P1 et P2.<br>• Explication du rôle de la diode et du condensateur. | **8 pts**<br>(2 pts par volet) |
| **C3. Cohérence** | • Déduction logique : si une diode est détruite (ouverte), la boucle de conduction est rompue sur une alternance et le condensateur ne peut plus maintenir la charge de 1,5 A.<br>• Solution technique réaliste et sécurisée. | **4 pts**<br>(2 pts logique, 2 pts solution) |
| **C4. Perfectionnement** | • Maîtrise parfaite des unités (V, Hz, s, ms, A), clarté de la rédaction et schématisation soignée. | **2 pts** |

---

### Corrigé détaillé et modèle de réponse attendue

1. **Caractéristiques de la tension alternative :**
   - **Période :**  
     T = X × Sh = 2 div × 10 ms/div = **20 ms = 0,020 s**.
   - **Fréquence :**  
     f = 1 / T = 1 / 0,020 = **50 Hz** *(fréquence identique à celle du réseau national).*
   - **Tension maximale :**  
     Umax = Y × Sv = 2,4 div × 10 V/div = **24 V**.
   - **Tension efficace :**  
     Ueff = Umax / 1,414 = 24 / 1,414 ≈ **17,0 V**.
   - **Vérification pour les projecteurs P1 et P2 :**  
     Les deux projecteurs sont en série. D'après la loi d'additivité des tensions : U_totale = U1 + U2 = 12 V + 12 V = 24 V en valeur nominale de crête. L'alternateur délivrant exactement Umax = 24 V, les projecteurs sont alimentés dans des conditions idéales et sans risque de surtension.

2. **Diagnostic du bloc convertisseur :**
   - **Chaîne de conversion :**  
     1. Le pont de Graetz (4 diodes) redresse la tension alternative en inversant les alternances négatives pour obtenir 100 arches positives par seconde.  
     2. Le condensateur de forte capacité lisse ces arches en fournissant du courant lors des creux, générant une tension continue stable de 12 V.
   - **Cause de la panne :**  
     Dans un pont de Graetz, les diodes fonctionnent par paires (D1-D2 pour l'alternance positive, D3-D4 pour l'alternance négative). Si une diode grille et se coupe en circuit ouvert, le pont ne peut plus assurer la circulation normale du courant. Le condensateur ne peut plus se recharger sous la forte intensité demandée (1,5 A), ce qui fait chuter la tension de sortie à 0 V et coupe les balises.

3. **Plan de réparation et sécurité :**
   - **Réparation :** Déconnecter le bloc d'alimentation, dessouder la diode brûlée et la remplacer par une diode neuve de caractéristiques équivalentes (supportant au moins 2 A et 50 V, comme une diode 1N5408 ou 1N4007), puis vérifier la tension au voltmètre DC avant de rebrancher les balises.
   - **Consignes de sécurité :**  
     1. Toujours couper l'interrupteur général ou débrancher l'alternateur avant toute intervention mécanique ou électronique.  
     2. Ne jamais toucher les bornes d'un condensateur de forte capacité sans l'avoir préalablement déchargé à l'aide d'une résistance, pour éviter un choc électrique violent.

---

# IV. GRILLE DE REMÉDIATION CIBLÉE DU TRIMESTRE 1

| Faiblesse constatée | Origine de la difficulté | Activité corrective immédiate |
| :--- | :--- | :--- |
| **Oubli de convertir les millisecondes (ms) en secondes (s)** | Erreur d'unités dans le calcul de la fréquence f = 1 / T. | *Règle :* Toujours diviser par 1 000 avant de calculer l'inverse.<br>*Exemple :* T = 5 ms → T = 0,005 s → f = 1 / 0,005 = 200 Hz (et non pas f = 1 / 5 = 0,2 Hz !). |
| **Confusion entre Umax et Ueff** | Méconnaissance du fonctionnement du voltmètre en mode AC. | *Rappel :* L'oscilloscope mesure **Umax** (au sommet de la crête). Le voltmètre en alternatif mesure **Ueff**. Umax est toujours plus grand que Ueff : **Umax = 1,414 × Ueff**. |
| **Confusion entre lois série et lois dérivation** | Inversion des règles de U et de I. | *Mémo visuel :*  
• Série = 1 seul fil → I est le même partout ! (U s'ajoute).  
• Dérivation = plusieurs branches → U est la même partout ! (I s'ajoute). |



---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### Niveau 1 : Socle et Automatismes (gammes méthodologiques)
Exercices d'application directe des formules et règles de calcul fondamentales pour ancrer les mécanismes de base.

### Niveau 2 : Entraînement et Consolidation (synthèse)
Exercices d'approfondissement mobilisant plusieurs étapes de raisonnement et de calcul dans des contextes variés.

### Niveau 3 : Approfondissement et Modélisation (contexte gabonais)
Problèmes de synthèse complexes contextualisés au Gabon (analyse de données, calculs de dimensionnement, études de cas réels).

## Solutions détaillées des Travaux Dirigés

Corrigés exhaustifs pas-à-pas rédigés selon les exigences académiques de l'IPN avec barème indicatif.


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### Situation d'intégration complexe (Épreuve type examen officiel)
Dans le cadre du développement territorial et des défis économiques au Gabon, l'élève mobilise l'ensemble des compétences acquises pour structurer une réponse argumentée, modéliser la situation et proposer des solutions rigoureusement justifiées.

### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la consigne et identification correcte des données utiles.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des formules appliquées, rigueur du calcul et respect des unités.
- **Critère C3 (Cohérence globale - 6 points) :** Enchaînement logique des étapes et concordance des déductions.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Clarté de la langue française, qualité des schémas et rigueur de présentation.