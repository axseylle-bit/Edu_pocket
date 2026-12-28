# Séquence 24 : Transformations du Plan (Homothéties et Rotations)

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 29 (Séquence 48)  
**Domaines :** Géométrie plane et transformations  
**Références IPN Gabon :** Programme officiel 2026-2027 – Homothéties (centre, rapport k, agrandissement/réduction, propriétés métriques) et Rotations (centre, angle, sens, conservation des longueurs et figures géométriques).

---

## I. Situation-problème contextualisée (Gabon)

Au musée national des arts, rites et traditions du Gabon à Libreville, une artiste conceptrice et designer textile crée des motifs géométriques inspirés des célèbres masques punu et des reliquaires kota :

1. **Le motif agrandi par homothétie :**
   Pour la fresque murale extérieure du musée, un motif traditionnel triangulaire de base de sommets A, B et C doit être agrandi par une homothétie de centre O (le centre du motif) et de rapport positif k = 2,5.
   L'artiste souhaite connaître les longueurs des nouveaux côtés et l'aire de la fresque sachant que le triangle initial ABC a des côtés mesurant AB = 6 cm, AC = 8 cm, BC = 10 cm.

2. **La rosace sculptée par rotation :**
   Pour la porte d'entrée en bois d'ébène et de padouk, l'ébéniste sculpte un médaillon circulaire à 6 branches régulières.
   Il part d'une branche maîtresse sculptée [OP] et répète la forme en appliquant des rotations successives de centre O et d'angle 60° dans le sens antihoraire (sens direct).

**Défis posés aux élèves de 3ème :**
- Caractériser l'image du triangle ABC par l'homothétie de centre O et de rapport 2,5 (nature du triangle image, longueurs des côtés, périmètre et aire).
- Définir avec précision la rotation d'angle 60° et démontrer les propriétés de conservation de ces transformations géométriques.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Les Homothéties

#### 1. Définition géométrique et vectorielle
Soit O un point du plan et k un nombre réel non nul (k ∈ ℝ*).
L'**homothétie de centre O et de rapport k**, notée h(O, k), est la transformation qui, à tout point M du plan, associe le point M' tel que :
**$\overrightarrow{OM'}$ = k × $\overrightarrow{OM}$**

Conséquences directes :
- Les points O, M et M' sont **alignés**.
- Si **k > 0** : le point M' est sur la demi-droite [OM), du même côté que M par rapport à O.
- Si **k < 0** : le point M' est sur la demi-droite opposée à [OM), de l'autre côté de O (inversion/retournement).
- La distance OM' est égale à : **OM' = |k| × OM**.

#### 2. Propriétés métriques de l'homothétie
Soient A et B deux points quelconques d'images A' et B' par l'homothétie de rapport k :
1. **Relation vectorielle :** **vecteur(A'B') = k × $\overrightarrow{AB}$**.
   En particulier, les droites (AB) et (A'B') sont **parallèles** (si O n'est pas sur (AB)).
2. **Effet sur les distances :** **A'B' = |k| × AB**.
   - Si |k| > 1, c'est un **agrandissement** de rapport |k|.
   - Si |k| < 1, c'est une **réduction** de rapport |k|.
3. **Effet sur les aires :** **Aire(figure image) = $k^{2}$ × Aire(figure initiale)**.
4. **Conservations :** L'homothétie conserve :
   - L'alignement des points.
   - Le parallélisme et l'orthogonalité.
   - Les mesures des angles géométriques et orientés.
   - Les rapports de longueurs.

*Exemple de la fresque du musée :*
k = 2,5. Le triangle initial a pour côtés 6 cm, 8 cm et 10 cm.
- Nouveaux côtés : A'B' = 2,5 × 6 = 15 cm ; A'C' = 2,5 × 8 = 20 cm ; B'C' = 2,5 × 10 = 25 cm.
- Comme $6^{2}$ + $8^{2}$ = 36 + 64 = 100 = $10^{2}$, le triangle ABC est rectangle et son aire est (6 × 8) / 2 = 24 cm².
- Aire du triangle image : Aire' = $k^{2}$ × Aire = (2,5)² × 24 = 6,25 × 24 = 150 cm².

---

### B. Les Rotations

#### 1. Définition d'une rotation
Soit O un point du plan et θ un angle en degrés.
La **rotation de centre O et d'angle θ**, notée R(O, θ), est la transformation qui :
- Laisse le centre O invariant : R(O) = O.
- À tout point M distinct de O, associe le point M' tel que :
  1. **OM' = OM** (conservation de la distance au centre).
  2. L'angle géométrique **MOM' = θ**.
  3. L'orientation de l'angle va de M vers M' dans le sens spécifié :
     - **Sens direct (ou trigonométrique, antihoraire) :** sens inverse des aiguilles d'une montre.
     - **Sens indirect (ou horaire) :** sens des aiguilles d'une montre.

#### 2. Propriétés fondamentales de la rotation
La rotation conserve toutes les grandeurs géométriques :
- **Conservation des distances :** Si A' et B' sont les images de A et B, alors **A'B' = AB**.
- **Conservation des angles :** Si A'B'C' est l'image de ABC, alors l'angle $\widehat{A}$'B'C' a la même mesure que ABC.
- **Conservation de l'alignement :** L'image d'une droite est une droite.
- **Conservation du parallélisme et de l'orthogonalité :** L'image de deux droites parallèles est un couple de droites parallèles.
- **Conservation des aires et des périmètres :** Une figure et son image par rotation ont exactement la même aire et le même périmètre.

#### 3. Cas particuliers remarquables
- Une rotation d'angle 180° est une **symétrie centrale** de centre O (équivalente aussi à une homothétie de rapport k = -1).
- Une rotation d'angle 360° est l'application identique (tout point reste invariant).

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
Soit un segment [AB] de longueur 7 cm.
1. Quelle est la longueur du segment [A'B'], image de [AB] par une homothétie de rapport k = 3 ?
2. Quelle est la longueur du segment [A''B''], image de [AB] par une homothétie de rapport k = -0,5 ?

#### Exercice 1.2
Soit un carré ABCD de centre O et de côté 5 cm.
1. Quelle est l'image du point A par la rotation de centre O et d'angle 90° dans le sens horaire ?
2. Quelle est l'aire du carré image par cette rotation ?

---

### Niveau 2 : Entraînement et constructions géométriques (6 points)

#### Exercice 2.1 : Effet d'une homothétie sur un cercle
Soit un cercle (C) de centre I et de rayon R = 4 cm, ayant pour aire A.
On lui applique une homothétie de rapport k = -1,5.
1. Quel est le rayon R' du cercle image (C') ?
2. Calculer l'aire exacte de (C) et celle de (C') en fonction de π.
3. Vérifier que Aire(C') = $k^{2}$ × Aire(C).

#### Exercice 2.2 : Triangle équilatéral et rotation
Soit ABC un triangle équilatéral direct de côté 6 cm.
Soit R la rotation de centre A et d'angle 60° dans le sens horaire.
1. Quelle est l'image du point C par cette rotation ?
2. En déduire la position du point B' image de B.

---

### Niveau 3 : Approfondissement et modélisation complexe (10 points)

#### Exercice 3.1 : Conception du motif décoratif du palais présidentiel
Pour concevoir un pavage décoratif en marbre dans un salon d'honneur, un architecte gabonais utilise une cellule de base formée par un polygone régulier et ses transformations :
- La cellule initiale est un hexagone régulier ABCDEF de centre O, inscrit dans un cercle de rayon R = 12 cm.
- On applique à cet hexagone :
  - Une première transformation $T_1$ : Homothétie de centre O et de rapport $k_1$ = 0,75.
  - Une seconde transformation $T_2$ : Rotation de centre O, d'angle 30° dans le sens antihoraire.

1. Déterminer la longueur du côté de l'hexagone initial ABCDEF.
2. Déterminer la longueur du côté et le rayon du cercle circonscrit à l'hexagone obtenu après la transformation $T_1$.
3. Calculer le rapport entre l'aire de l'hexagone réduit par $T_1$ et l'aire de l'hexagone de départ.
4. Expliquer pourquoi la rotation $T_2$ ne modifie ni les longueurs ni les aires de l'hexagone.
5. Si l'aire de l'hexagone initial est de 374,12 cm², calculer au centième de cm² près l'aire du pavage intérieur réduit.

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
1. A'B' = |k| × AB = 3 × 7 = **21 cm**.
2. A''B'' = |-0,5| × AB = 0,5 × 7 = **3,5 cm**.

### Solution 1.2
1. Dans un carré ABCD de centre O, les diagonales sont perpendiculaires et se coupent en O avec OA = OB = OC = OD.
   Dans le sens horaire (sens des aiguilles d'une montre en partant du haut-gauche), l'ordre des sommets est A -> B -> C -> D.
   L'image de A par la rotation de centre O et d'angle 90° dans le sens horaire est le **point B**.
2. La rotation conserve les aires. L'aire du carré image est identique à celle du carré initial :
   Aire = $5^{2}$ = **25 cm²**.

### Solution 2.1
1. Le rayon du cercle image est R' = |k| × R = |-1,5| × 4 = 1,5 × 4 = **6 cm**.
2. Aire(C) = π × $R^{2}$ = π × $4^{2}$ = **16π cm²**.
   Aire(C') = π × R'² = π × $6^{2}$ = **36π cm²**.
3. $k^{2}$ × Aire(C) = (-1,5)² × 16π = 2,25 × 16π = 36π cm².
   La propriété est parfaitement vérifiée.

### Solution 2.2
1. Dans le triangle équilatéral ABC, les côtés mesurent 6 cm et tous les angles mesurent 60°.
   AC = AB et l'angle $\widehat{CAB}$ = 60°.
   Dans le sens horaire, aller de C vers B correspond à une rotation de 60° autour de A.
   L'image de C par la rotation de centre A et d'angle 60° dans le sens horaire est donc le **point B**.
2. L'image de B est un point B' tel que AB' = AB = 6 cm et l'angle $\widehat{BAB}$' = 60° dans le sens horaire. Le triangle ABB' est également un triangle équilatéral de côté 6 cm.

### Solution 3.1
1. Dans un hexagone régulier inscrit dans un cercle de rayon R, les 6 triangles formés avec le centre O sont des triangles équilatéraux.
   Le côté de l'hexagone est donc exactement égal au rayon du cercle circonscrit :
   **Côté = R = 12 cm**.
2. Par l'homothétie de rapport $k_1$ = 0,75 :
   - Nouveau côté : c' = 0,75 × 12 = **9 cm**.
   - Nouveau rayon du cercle circonscrit : R' = 0,75 × 12 = **9 cm**.
3. L'homothétie multiplie les aires par $k_1$² :
   Rapport des aires = (0,75)² = **0,5625** (soit $\dfrac{9}{16}$).
4. La rotation conserve rigoureusement les distances, les mesures d'angles et par conséquent les aires de toutes les figures géométriques.
5. Aire réduite :
   Aire' = 0,5625 × 374,12 = **210,44 cm²**.

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
Par une homothétie de centre O et de rapport k = -3, quelle est la relation vectorielle entre un point M et son image M' ?  
- A) OM' = 3 OM  
- B) $\overrightarrow{OM'}$ = -3 × $\overrightarrow{OM}$  
- C) $\overrightarrow{OM'}$ = ($\dfrac{1}{3}$) × $\overrightarrow{OM}$  
- D) OM' = OM - 3  
*Réponse correcte :* B  
*Explication :* Par définition vectorielle de l'homothétie de centre O et de rapport k, $\overrightarrow{OM'}$ = k × $\overrightarrow{OM}$. Ici k = -3, donc $\overrightarrow{OM'}$ = -3 × $\overrightarrow{OM}$.

**Question 2 :**  
Si une figure F d'aire 16 cm² subit une homothétie de rapport k = 2, quelle est l'aire de la figure image F' ?  
- A) 32 cm²  
- B) 48 cm²  
- C) 64 cm²  
- D) 128 cm²  
*Réponse correcte :* C  
*Explication :* Une homothétie de rapport k multiplie les aires par $k^{2}$. Ici $k^{2}$ = $2^{2}$ = 4, donc Aire(F') = 4 × 16 = 64 cm².

**Question 3 :**  
Une homothétie de rapport k = -1 est exactement équivalente à :  
- A) Une translation.  
- B) Une symétrie axiale.  
- C) Une symétrie centrale de même centre.  
- D) Une rotation d'angle 90°.  
*Réponse correcte :* C  
*Explication :* Pour k = -1, $\overrightarrow{OM'}$ = -$\overrightarrow{OM}$, ce qui signifie que O est le milieu du segment [MM']. C'est la définition exacte de la symétrie centrale de centre O.

**Question 4 :**  
Dans le plan, le sens "direct" (ou trigonométrique) d'une rotation est :  
- A) Le sens des aiguilles d'une montre.  
- B) Le sens inverse des aiguilles d'une montre.  
- C) De gauche à droite en ligne droite.  
- D) Du haut vers le bas.  
*Réponse correcte :* B  
*Explication :* Par convention mathématique internationale, le sens direct est le sens antihoraire (inverse des aiguilles d'une montre).

**Question 5 :**  
Quelle propriété géométrique n'est PAS conservée par une homothétie de rapport k ≠ 1 et k ≠ -1 ?  
- A) L'alignement des points.  
- B) La mesure des angles.  
- C) Le parallélisme des droites.  
- D) La longueur exacte des segments.  
*Réponse correcte :* D  
*Explication :* L'homothétie modifie les longueurs en les multipliant par |k|. Elle conserve en revanche l'alignement, les angles et le parallélisme.

**Question 6 :**  
Soit un triangle rectangle dont l'hypoténuse mesure 10 cm. Quelle est la longueur de l'hypoténuse de son image par une rotation d'angle 45° ?  
- A) 5 cm  
- B) 10 cm  
- C) 10$\sqrt{2}$ cm  
- D) 14,14 cm  
*Réponse correcte :* B  
*Explication :* La rotation conserve parfaitement les distances. L'hypoténuse image mesure donc exactement 10 cm.

**Question 7 :**  
Si le point M' est l'image du point M par l'homothétie de centre O et de rapport k = 0,4, où se situe le point M' ?  
- A) Sur la demi-droite [OM), entre O et M.  
- B) Sur la demi-droite opposée à [OM).  
- C) Au-delà de M sur la demi-droite [OM).  
- D) Sur la perpendiculaire à (OM) passant par O.  
*Réponse correcte :* A  
*Explication :* Comme k = 0,4 > 0, M' est sur la demi-droite [OM). De plus, comme 0 < k < 1, OM' = 0,4 × OM < OM, donc M' est situé entre O et M.

**Question 8 :**  
L'image d'un cercle de rayon 5 cm par une rotation de centre quelconque est :  
- A) Une ellipse.  
- B) Un cercle de rayon 5 cm.  
- C) Un cercle de rayon 10 cm.  
- D) Un arc de parabole.  
*Réponse correcte :* B  
*Explication :* La rotation conserve les longueurs et transforme un cercle en un cercle de même rayon.
