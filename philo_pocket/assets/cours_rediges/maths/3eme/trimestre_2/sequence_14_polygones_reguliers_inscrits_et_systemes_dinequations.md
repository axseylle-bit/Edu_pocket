# SÉQUENCE 14 : POLYGONES RÉGULIERS INSCRITS ET SYSTÈMES D'INÉQUATIONS DANS R

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Valeurs remarquables trigonométrie, Polygones réguliers, Systèmes d'inéquations, Tronc de pyramide (Semaines 16 à 20)  
**Semaine de l'année :** Semaine 17 (Semaine 7 du 2ème Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Définir un polygone régulier** : polygone inscriptible dans un cercle dont tous les côtés ont la même longueur et tous les angles ont la même mesure.
2. **Construire les polygones réguliers usuels au compas et au rapporteur** :
   - Triangle équilatéral (3 côtés, angle au centre 120°).
   - Carré (4 côtés, angle au centre 90°).
   - Hexagone régulier (6 côtés, angle au centre 60°, côté égal au rayon du cercle circonscrit).
   - Octogone régulier (8 côtés, angle au centre 45°).
3. **Calculer l'angle au centre associé à un polygone régulier à n côtés** : **Angle au centre = 360° / n**.
4. **Calculer l'angle au sommet d'un polygone régulier** : **[(n - 2) × 180°] / n**.
5. **Résoudre un système de deux inéquations du premier degré à une inconnue** dans R :
   - Résoudre chaque inéquation séparément pour obtenir deux intervalles I1 et I2.
   - Déterminer l'ensemble des solutions communes par l'**intersection S = I1 ∩ I2**.
6. **Représenter graphiquement l'ensemble des solutions d'un système** sur une droite graduée.
7. **Résoudre des problèmes d'optimisation sous contraintes multiples** au Gabon (créneau horaire et budget pour l'expédition de bois à Booué, rosaces de pavage d'un édifice public à Franceville).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le tracé d'un rond-point hexagonal à Franceville et une double contrainte de transport (budget et charge maximale). | Trace un cercle et reporte le rayon 6 fois au compas. Traduit les deux contraintes par deux inéquations simultanées. | Compas, règle, ardoise. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre que pour l'hexagone régulier le côté vaut exactement le rayon R (6 triangles équilatéraux). Formalise la résolution d'un système d'inéquations par l'intersection S = I1 ∩ I2. | Note les propriétés des polygones réguliers (angle au centre 360°/n). Résout les systèmes en coloriant les zones communes sur l'axe. | Cahier de cours : constructions géométriques soignées, axe gradué. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose le tracé d'octogones (médiatrices) et la résolution de systèmes avec coefficients négatifs (ex: 2x - 3 ≤ 5 et -3x + 1 < 10). | Construit les polygones au compas. Écrit l'ensemble solution sous forme d'intervalle [a ; b[. | Fiche de TD niveaux 1 et 2, compas, rapporteur. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet la conception d'un kiosque octogonal d'exposition à Booué et le mini-quiz PhiloPocket. | Mobilise polygones réguliers et systèmes d'inéquations pour valider le projet architectural. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : GÉOMÉTRIE DU CERCLE : LES POLYGONES RÉGULIERS INSCRITS

### 1. Situation-problème introductive (Contexte gabonais)
À **Franceville**, la mairie aménage un grand carrefour giratoire fleuri en forme d'**hexagone régulier** inscrit dans un cercle de rayon R = 15 mètres :
1. En combien de secteurs angulaires identiques le cercle est-il divisé par les 6 sommets ? Quelle est la mesure de chaque angle au centre ?
2. Quelle est la nature de chacun des 6 triangles reliant le centre aux côtés de l'hexagone ?
3. Pourquoi l'artisan paysagiste peut-il tracer le contour de l'hexagone uniquement avec un cordeau de 15 m sans rapporteur d'angle ?

---

### 2. Cours magistral : Polygones réguliers inscrits

#### A. Définition générale
Un **polygone régulier** est un polygone dont :
1. Tous les **côtés ont la même longueur**.
2. Tous les **angles ont la même mesure**.
3. Il est toujours **inscriptible dans un cercle**, dont le centre est appelé le **centre du polygone**.

#### B. Angles caractéristiques d'un polygone régulier à n côtés
1. **Angle au centre :** Chaque côté intercepte un arc de même longueur. L'angle au centre vaut :
   **α = 360° / n**.
2. **Angle au sommet (angle intérieur) :**  
   Chaque angle intérieur mesure :
   **β = 180° - (360° / n) = [(n - 2) × 180°] / n**.

#### C. Les quatre polygones réguliers de référence au collège
1. **Le triangle équilatéral (n = 3) :**
   - Angle au centre : 360° / 3 = **120°**.
   - Angle au sommet : **60°**.
2. **Le carré (n = 4) :**
   - Angle au centre : 360° / 4 = **90°**.
   - Angle au sommet : **90°**. Ses diagonales sont perpendiculaires et de même longueur.
3. **L'hexagone régulier (n = 6) :**
   - Angle au centre : 360° / 6 = **60°**.
   - Angle au sommet : **120°**.
   - *Propriété remarquable :* Chaque triangle reliant le centre à un côté est **équilatéral**.  
     Le côté de l'hexagone régulier est donc **strictement égal au rayon R** du cercle circonscrit (**c = R**).  
     On le construit très facilement en reportant le rayon 6 fois sur le cercle avec le compas.
4. **L'octogone régulier (n = 8) :**
   - Angle au centre : 360° / 8 = **45°**.
   - Angle au sommet : (6 × 180°) / 8 = **135°**.
   - On le construit en traçant les deux diamètres perpendiculaires d'un carré, puis les bissectrices des 4 angles droits (médiatrices des côtés).

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : ALGÈBRE : SYSTÈMES DE DEUX INÉQUATIONS DU PREMIER DEGRÉ DANS R

### 1. Situation-problème introductive (Contexte gabonais)
À **Booué**, une scierie expédie des billes de bois par wagon plat :
Le nombre de tonnes de bois chargé x doit respecter deux conditions techniques simultanées :
- Condition 1 (Rentabilité minimale) : 3x - 15 ≥ 45 (il faut rentabiliser le trajet).
- Condition 2 (Sécurité de charge du wagon) : 2x + 10 ≤ 90 (ne pas dépasser la charge maximale).
1. Résoudre séparément la première inéquation et exprimer la solution sous forme d'intervalle I1.
2. Résoudre séparément la seconde inéquation et exprimer la solution sous forme d'intervalle I2.
3. Quelles sont les charges de bois permises qui satisfont **simultanément** les deux conditions ?

---

### 2. Cours magistral : Résolution des systèmes d'inéquations

#### A. Définition d'un système d'inéquations à une inconnue
Un système d'inéquations est un ensemble de deux (ou plusieurs) inéquations portant sur la même inconnue x, reliées par une accolade :
{ ax + b ≤ c  
{ a'x + b' ≥ c'  
**Résoudre ce système**, c'est trouver l'ensemble des réels x qui vérifient **à la fois** la première et la deuxième inéquation.

#### B. Méthode générale de résolution en 3 étapes
1. **Étape 1 :** Résoudre la première inéquation et noter son ensemble de solutions sous forme d'un intervalle **I1**.
2. **Étape 2 :** Résoudre la deuxième inéquation et noter son ensemble de solutions sous forme d'un intervalle **I2**.
3. **Étape 3 :** L'ensemble des solutions du système **S** est l'**intersection** des deux intervalles :
   **S = I1 ∩ I2**.
   On trace les deux intervalles sur un axe gradué avec deux couleurs : la solution est la zone où les deux couleurs se superposent.

*Exemple type :*
Résoudre dans R le système :
{ 2x - 3 ≤ 5  (Inéquation 1)
{ -3x + 4 < 13 (Inéquation 2)

- Inéquation 1 : 2x ≤ 8 => x ≤ 4.  
  Donc I1 = **]-∞ ; 4]**.
- Inéquation 2 : -3x < 9 => division par -3 (attention le sens s'inverse !) => x > -3.  
  Donc I2 = **]-3 ; +∞[**.
- Intersection S = I1 ∩ I2 :  
  Les réels qui sont strictement supérieurs à -3 **ET** inférieurs ou égaux à 4 forment l'intervalle :  
  **S = ]-3 ; 4]**.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs d'angles et systèmes simples
1. Calculer l'angle au centre et l'angle au sommet d'un décagone régulier (10 côtés).
2. Construire un cercle de rayon 4 cm et y inscrire un hexagone régulier au compas. Quelle est la longueur de chaque côté ?
3. Résoudre dans R les systèmes d'inéquations suivants et représenter les solutions sur une droite graduée :
   a. { x ≥ -2  
      { x < 5  
   b. { 3x - 1 > 8  
      { 2x + 4 ≤ 18  
   c. { -2x ≤ 6  
      { 4x - 5 < 7

### Niveau 2 : Systèmes avec ensembles vides et constructions
1. Résoudre dans R les systèmes suivants :
   a. { 5x - 7 > 8  
      { 2x + 1 < -3  
   b. { 4x - 3 ≤ 2x + 7  
      { 3(x - 2) ≥ x - 8
2. Soit un cercle (C) de centre O et de rayon R = 5 cm.
   a. Tracer deux diamètres perpendiculaires [AC] et [BD].
   b. Quelle est la nature exacte du quadrilatère ABCD ? Justifier.
   c. Calculer l'aire exacte du carré ABCD.

### Niveau 3 : Problème d'aménagement d'un pavillon d'exposition
À **Booué**, on construit un pavillon artisanal dont la base au sol est un **octogone régulier** inscrit dans un cercle de rayon R = 6 m :
1. Calculer la mesure de l'angle au centre $\widehat{AOB}$ interceptant un côté de l'octogone.
2. En considérant le triangle isocèle OAB et en traçant la hauteur [OH], exprimer la demi-longueur AH en fonction de sin(22,5°).
3. Le budget total B (en milliers de FCFA) pour l'éclairage et la menuiserie dépend d'un paramètre technique x et doit respecter le cahier des charges :
   { 4x + 20 ≥ 80 (norme d'intensité lumineuse minimale)  
   { -3x + 150 > 45 (enveloppe budgétaire maximale)  
   a. Résoudre ce système d'inéquations.  
   b. Quelles sont les valeurs entières de x possibles pour valider le chantier ?

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. Décagone régulier (n = 10) :
   - Angle au centre : 360° / 10 = **36°**.
   - Angle au sommet : [(10 - 2) × 180°] / 10 = (8 × 180°) / 10 = **144°**.
2. Dans un hexagone régulier, chaque côté est égal au rayon du cercle circonscrit. Donc chaque côté mesure exactement **4 cm**.
3. 
   a. S = **[-2 ; 5[**.  
   b. 3x > 9 => x > 3 (I1 = ]3 ; +∞[) et 2x ≤ 14 => x ≤ 7 (I2 = ]-∞ ; 7]).  
      S = I1 ∩ I2 = **]3 ; 7]**.  
   c. -2x ≤ 6 => division par -2 => x ≥ -3 (I1 = [-3 ; +∞[).  
      4x < 12 => x < 3 (I2 = ]-∞ ; 3[).  
      S = **[-3 ; 3[**.

### Niveau 2
1. 
   a. 5x > 15 => x > 3 (I1 = ]3 ; +∞[).  
      2x < -4 => x < -2 (I2 = ]-∞ ; -2[).  
      Il n'y a aucun réel commun qui soit à la fois strictement inférieur à -2 et strictement supérieur à 3.  
      L'intersection est vide : **S = ∅**.  
   b. 4x - 2x ≤ 7 + 3 => 2x ≤ 10 => x ≤ 5 (I1 = ]-∞ ; 5]).  
      3x - 6 ≥ x - 8 => 2x ≥ -2 => x ≥ -1 (I2 = [-1 ; +∞[).  
      S = **[-1 ; 5]**.
2. 
   a et b. Les diagonales [AC] et [BD] sont des diamètres, donc elles ont la même longueur (2R = 10 cm) et se coupent en leur milieu O. Un quadrilatère dont les diagonales se coupent en leur milieu avec la même longueur et sont perpendiculaires est un **carré**.  
   c. Le carré est constitué de 4 triangles rectangles isocèles d'aire (R × R) / 2 = $\dfrac{25}{2}$ = 12,5 cm².  
      Aire(ABCD) = 4 × 12,5 = **50 cm²** (ou côté c = $\sqrt{5^{2} + 5^{2}}$ = $\sqrt{50}$, $c^{2}$ = 50 cm²).

### Niveau 3
1. Octogone (n = 8) : Angle au centre $\widehat{AOB}$ = 360° / 8 = **45°**.
2. [OH] est la hauteur du triangle isocèle OAB, donc c'est aussi la bissectrice de l'angle au centre. L'angle $\widehat{AOH}$ mesure 45° / 2 = 22,5°.  
   Dans le triangle OAH rectangle en H : sin(22,5°) = $\dfrac{AH}{OA}$ = $\dfrac{AH}{6}$.  
   Donc **AH = 6 sin(22,5°) m**. Le côté complet de l'octogone est AB = 2 × AH = **12 sin(22,5°) m** ≈ 4,59 m.
3. 
   a. Résolution du système :  
      - Inéquation 1 : 4x ≥ 60 => x ≥ 15 (I1 = [15 ; +∞[).  
      - Inéquation 2 : -3x > 45 - 150 => -3x > -105 => division par -3 => x < 35 (I2 = ]-∞ ; 35[).  
      Intersection : **S = [15 ; 35[**.  
   b. Les valeurs entières permises sont tous les entiers de 15 à 34 inclus : **{15 ; 16 ; 17 ; ... ; 34}**.

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est la mesure de l'angle au centre d'un hexagone régulier ?  
A. 90°  
B. 60°  
C. 120°  
D. 45°  
*Réponse correcte :* B  
*Explication :* L'angle au centre d'un polygone régulier à n côtés vaut 360° / n. Pour n = 6, 360° / 6 = 60°.

**Question 2 :** Si un hexagone régulier est inscrit dans un cercle de rayon 7 cm, quelle est la longueur de chaque côté ?  
A. 14 cm  
B. 3,5 cm  
C. 7 cm  
D. 7$\sqrt{3}$ cm  
*Réponse correcte :* C  
*Explication :* Les 6 triangles formés par le centre et les côtés sont équilatéraux, donc le côté est égal au rayon : c = R = 7 cm.

**Question 3 :** Quel est l'ensemble des solutions du système { x ≥ 1 et x ≤ 6 } ?  
A. ]1 ; 6[  
B. [1 ; 6]  
C. [1 ; 6[  
D. ]-∞ ; 6]  
*Réponse correcte :* B  
*Explication :* Les réels vérifiant à la fois x ≥ 1 et x ≤ 6 forment le segment fermé [1 ; 6].

**Question 4 :** Quelle est la mesure de l'angle au centre d'un octogone régulier ?  
A. 30°  
B. 45°  
C. 60°  
D. 90°  
*Réponse correcte :* B  
*Explication :* 360° / 8 = 45°.

**Question 5 :** Quel est l'ensemble des solutions du système { x > 4 et x < 2 } ?  
A. ]2 ; 4[  
B. [2 ; 4]  
C. L'ensemble vide ∅  
D. R  
*Réponse correcte :* C  
*Explication :* Un nombre ne peut pas être simultanément strictement inférieur à 2 et strictement supérieur à 4. L'intersection est vide.

**Question 6 :** Quel est l'angle au sommet (intérieur) d'un triangle équilatéral ?  
A. 120°  
B. 90°  
C. 60°  
D. 45°  
*Réponse correcte :* C  
*Explication :* La somme des angles vaut 180°, divisée par 3 sommets identiques : 180° / 3 = 60°.

**Question 7 :** Si on résout le système { 2x ≤ 10 et -x < -2 }, quel est l'intervalle solution ?  
A. ]2 ; 5]  
B. [2 ; 5]  
C. ]-∞ ; 5]  
D. ]2 ; +∞[  
*Réponse correcte :* A  
*Explication :* 2x ≤ 10 => x ≤ 5. -x < -2 => x > 2. L'intersection est ]2 ; 5].

**Question 8 :** Comment appelle-t-on un polygone régulier à 4 côtés ?  
A. Un losange  
B. Un rectangle  
C. Un carré  
D. Un trapèze  
*Réponse correcte :* C  
*Explication :* Un polygone régulier a tous ses côtés et tous ses angles égaux : à 4 côtés, c'est le carré.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.