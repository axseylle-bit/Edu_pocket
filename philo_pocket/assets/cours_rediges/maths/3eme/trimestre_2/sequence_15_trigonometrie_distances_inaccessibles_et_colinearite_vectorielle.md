# SÉQUENCE 15 : TRIGONOMÉTRIE APPLIQUÉE, DISTANCES INACCESSIBLES ET COORDONNÉES DE VECTEURS

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Valeurs remarquables trigonométrie, Polygones réguliers, Systèmes d'inéquations, Tronc de pyramide (Semaines 16 à 20)  
**Semaine de l'année :** Semaine 18 (Semaine 8 du 2ème Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Calculer des hauteurs et des distances inaccessibles** en combinant deux visées trigonométriques angulaires ou en exploitant les ombres portées.
2. **Utiliser avec aisance les relations trigonométriques fondamentales** :
   - cos²(α) + sin²(α) = 1 (calcul de sin à partir de cos, et réciproquement).
   - tan(α) = sin(α) / cos(α).
3. **Lire et déterminer les coordonnées d'un vecteur** dans un repère orthonormé (O, I, J) : si A(xA ; yA) et B(xB ; yB), alors le vecteur **AB a pour coordonnées (xB - xA ; yB - yA)**.
4. **Calculer les coordonnées de la somme de deux vecteurs et du produit d'un vecteur par un réel k** :
   - Si u(x ; y) et v(x' ; y'), alors (u + v) a pour coordonnées (x + x' ; y + y').
   - Le vecteur (k × u) a pour coordonnées (k×x ; k×y).
5. **Appliquer la condition analytique de colinéarité** de deux vecteurs : u(x ; y) et v(x' ; y') sont colinéaires si et seulement si **x × y' - x' × y = 0**.
6. **Calculer la distance entre deux points dans un repère orthonormé** : **AB = √[(xB - xA)² + (yB - yA)²]**.
7. **Résoudre des problèmes de topographie forestière et de géolocalisation** au Gabon (hauteur des chutes de Djidji dans le Parc de l'Ivindo, navigation maritime au large du Cap Lopez).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le calcul de la hauteur d'une falaise abrupte aux chutes de Djidji par double visée théodolite et le repérage de pirogues sur une carte côtière. | Fait un schéma avec deux triangles rectangles emboîtés. Repère les déplacements horizontaux et verticaux sur quadrillage. | Carte côtière, théodolite schématisé, ardoise. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre la formule des coordonnées du vecteur AB(xB - xA ; yB - yA) et la condition de colinéarité x y' - x' y = 0. Formalise la méthode des deux visées trigonométriques. | Calcule les coordonnées de vecteurs sur cahier. Applique la formule de distance euclidienne et résout le système trigonométrique. | Cahier de cours : repère orthonormé (O, I, J), formules encadrées. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose une série d'exercices : calcul de coordonnées, colinéarité de vecteurs, nature de quadrilatères (parallélogramme via égalité de vecteurs). | Teste la colinéarité via le déterminant x y' - x' y. Calcule les longueurs de segments et vérifie Pythagore dans le repère. | Fiche de TD niveaux 1 et 2, papier millimétré. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet la validation du balisage d'un chenal navigable à Port-Gentil et le mini-quiz PhiloPocket. | Mobilise trigonométrie et coordonnées vectorielles pour valider la trajectoire de la vedette. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : TRIGONOMÉTRIE : VISÉES INDIRECTES ET CALCULS DE DISTANCES INACCESSIBLES

### 1. Situation-problème introductive (Contexte gabonais)
Aux **chutes de Djidji** dans le Parc National de l'Ivindo, une équipe d'éco-gardes souhaite mesurer la hauteur H d'une falaise verticale [SH] inaccessible à cause d'un canyon infranchissable :
- Depuis un premier point d'observation A au sol, le garde mesure un angle d'élévation α = 30°.
- En avançant de **d = 50 mètres** en ligne droite vers la falaise jusqu'au point B, il mesure un angle d'élévation β = 60°.
Le pied de la falaise H est aligné avec A et B (H, B, A sont alignés sur le sol horizontal).
1. Exprimer la distance BH en fonction de la hauteur H et de tan(60°).
2. Exprimer la distance AH en fonction de la hauteur H et de tan(30°).
3. Sachant que AH - BH = 50 m, calculer la hauteur exacte de la falaise H.

---

### 2. Cours magistral et méthode de résolution

#### A. Les relations trigonométriques dans le triangle rectangle
Soit un angle aigu α :
1. **cos²(α) + sin²(α) = 1**
   *Application :* Si sin(α) = 0,6, alors cos²(α) = 1 - 0,6² = 1 - 0,36 = 0,64, donc **cos(α) = √0,64 = 0,8**.
2. **tan(α) = sin(α) / cos(α)**
   *Application :* tan(α) = 0,6 / 0,8 = **0,75**.

#### B. Méthode des deux visées pour hauteur inaccessible
Dans le problème de Djidji :
- Dans le triangle SHB rectangle en H : tan(60°) = SH / BH = H / BH => **BH = H / tan(60°) = H / √3**.
- Dans le triangle SHA rectangle en H : tan(30°) = SH / AH = H / AH => **AH = H / tan(30°) = H / (√3/3) = H√3**.
Comme AH - BH = d = 50 m :
H√3 - H / √3 = 50
On multiplie toute l'égalité par √3 :
3H - H = 50√3 => 2H = 50√3 => **H = 25√3 mètres ≈ 43,3 mètres**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : GÉOMÉTRIE ANALYTIQUE : COORDONNÉES DE VECTEURS ET DISTANCES

### 1. Situation-problème introductive (Contexte gabonais)
Sur la carte de navigation maritime du port de **Port-Gentil** munie d'un repère orthonormé (O, I, J) d'unité 1 mille marin (1 852 m) :
- Le phare du Cap Lopez est situé au point A(2 ; 3).
- Une plate-forme pétrolière est ancrée au point B(8 ; 11).
- Un remorqueur part de C(-1 ; 4) et se dirige vers D(5 ; 12).
1. Quel est le déplacement horizontal et vertical du phare vers la plate-forme ?
2. Quelle est la distance en ligne droite AB entre le phare et la plate-forme ?
3. Le remorqueur suit-il une trajectoire strictement parallèle à la direction [AB] ?

---

### 2. Cours magistral : Coordonnées de vecteurs dans un repère orthonormé

#### A. Coordonnées d'un vecteur
Soit un repère orthonormé (O, I, J).
Pour deux points A(xA ; yA) et B(xB ; yB) :
Le vecteur **AB** a pour coordonnées le couple :
**AB(xB - xA ; yB - yA)**.
*Exemple avec A(2 ; 3) et B(8 ; 11) :*
AB(8 - 2 ; 11 - 3) = **AB(6 ; 8)**.

#### B. Coordonnées du milieu d'un segment
Le milieu M du segment [AB] a pour coordonnées la moyenne des coordonnées :
**xM = (xA + xB) / 2**  et  **yM = (yA + yB) / 2**.
*Exemple :* xM = (2 + 8) / 2 = 5 et yM = (3 + 11) / 2 = 7. M(5 ; 7).

#### C. Distance entre deux points dans un repère orthonormé
D'après le théorème de Pythagore :
**AB = √[(xB - xA)² + (yB - yA)²]**.
*Exemple :* AB = √(6² + 8²) = √(36 + 64) = √100 = **10 milles marins**.

#### D. Condition analytique de colinéarité de deux vecteurs
Soient deux vecteurs **u(x ; y)** et **v(x' ; y')**.
u et v sont **colinéaires** si et seulement si leurs coordonnées sont proportionnelles :
**x × y' - x' × y = 0**  (produit en croix nul).
*Vérification avec le remorqueur CD :*
C(-1 ; 4) et D(5 ; 12) => CD(5 - (-1) ; 12 - 4) = **CD(6 ; 8)**.
On a AB(6 ; 8) et CD(6 ; 8) : 6 × 8 - 6 × 8 = 48 - 48 = 0.
Les vecteurs AB et CD sont égaux et colinéaires, les trajectoires sont donc strictement parallèles !

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs directs de coordonnées et distances
1. Dans un repère orthonormé (O, I, J), on donne les points : A(1 ; 4), B(5 ; 1) et C(-2 ; -3).
   a. Déterminer les coordonnées des vecteurs AB, AC et BC.
   b. Calculer la distance exacte AB.
   c. Calculer les coordonnées du milieu K du segment [AC].
2. Soit un angle aigu α tel que cos(α) = 5/13.
   Calculer la valeur exacte de sin(α) puis de tan(α).

### Niveau 2 : Colinéarité et nature de quadrilatère
1. On donne les vecteurs u(4 ; -6) et v(-6 ; 9).
   a. Calculer le déterminant (4 × 9 - (-6) × (-6)).
   b. Les vecteurs u et v sont-ils colinéaires ? Quel est le coefficient k tel que v = k u ?
2. On donne quatre points : P(2 ; 1), Q(7 ; 3), R(8 ; 8) et S(3 ; 6).
   a. Calculer les coordonnées des vecteurs PQ et SR.
   b. En déduire la nature du quadrilatère PQRS.
   c. Calculer les longueurs PQ et PS. PQRS est-il un losange ?

### Niveau 3 : Problème d'alignement de balises côtières
Au large du **Cap Lopez** (Port-Gentil), trois balises de navigation sont positionnées dans le repère de la capitainerie :
- Balise 1 : B1(2 ; -1)
- Balise 2 : B2(6 ; 5)
- Balise 3 : B3(10 ; 11)
1. Calculer les coordonnées des vecteurs B1B2 et B1B3.
2. Démontrer que les trois balises sont parfaitement alignées en utilisant la condition de colinéarité.
3. Un navire situé au point N(6 ; -1) observe la balise B2(6 ; 5) :
   a. Calculer la distance NB2.
   b. Si un projecteur éclaire B2 sous un angle α tel que tan(α) = 4/3, calculer la portée oblique du faisceau lumineux.

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. 
   a. 
      - AB(5 - 1 ; 1 - 4) = **AB(4 ; -3)**.
      - AC(-2 - 1 ; -3 - 4) = **AC(-3 ; -7)**.
      - BC(-2 - 5 ; -3 - 1) = **BC(-7 ; -4)**.
   b. AB = √[4² + (-3)²] = √(16 + 9) = √25 = **5 unités**.
   c. xK = (1 + (-2)) / 2 = -1/2 = -0,5 ; yK = (4 + (-3)) / 2 = 1/2 = 0,5. **K(-0,5 ; 0,5)**.
2. cos²(α) + sin²(α) = 1  
   sin²(α) = 1 - (5/13)² = 1 - 25/169 = 144/169.  
   Comme α est aigu, sin(α) > 0, donc **sin(α) = √(144/169) = 12/13**.  
   tan(α) = sin(α) / cos(α) = (12/13) / (5/13) = **12/5 = 2,4**.

### Niveau 2
1. 
   a. 4 × 9 - (-6) × (-6) = 36 - 36 = 0.  
   b. Le déterminant étant nul, les vecteurs u et v sont **colinéaires**.  
      k = -6 / 4 = **-1,5 = -3/2** (on vérifie que -1,5 × (-6) = 9).
2. 
   a. 
      - PQ(7 - 2 ; 3 - 1) = **PQ(5 ; 2)**.
      - SR(8 - 3 ; 8 - 6) = **SR(5 ; 2)**.
   b. Comme PQ = SR, les vecteurs sont égaux. Par conséquent, le quadrilatère PQRS est un **parallélogramme**.
   c. PQ = √(5² + 2²) = √(25 + 4) = √29.  
      PS(3 - 2 ; 6 - 1) = PS(1 ; 5) => PS = √(1² + 5²) = √(1 + 25) = √26.  
      Comme PQ ≠ PS (√29 ≠ √26), deux côtés consécutifs ne sont pas de même longueur : PQRS n'est **pas un losange**.

### Niveau 3
1. 
   - B1B2(6 - 2 ; 5 - (-1)) = **B1B2(4 ; 6)**.
   - B1B3(10 - 2 ; 11 - (-1)) = **B1B3(8 ; 12)**.
2. Calcul de la colinéarité : 4 × 12 - 8 × 6 = 48 - 48 = 0.  
   Les vecteurs B1B2 et B1B3 sont colinéaires et partagent le point B1. Les trois balises B1, B2 et B3 sont donc **parfaitement alignées**.
3. 
   a. N(6 ; -1) et B2(6 ; 5) ont la même abscisse x = 6.  
      Distance NB2 = |yB2 - yN| = |5 - (-1)| = **6 milles**.
   b. Dans le triangle rectangle au sol, tan(α) = Côté opposé / Côté adjacent = 4/3.  
      Portée oblique = √(côté_adj² + côté_opp²). Avec côté adjacent = 6 milles :  
      Côté opposé = 6 × (4/3) = 8 milles.  
      Portée = √(6² + 8²) = √100 = **10 milles marins**.

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelles sont les coordonnées du vecteur AB si A(3 ; -2) et B(-1 ; 5) ?  
A. AB(2 ; 3)  
B. AB(-4 ; 7)  
C. AB(4 ; -7)  
D. AB(-3 ; -10)  
*Réponse correcte :* B  
*Explication :* xB - xA = -1 - 3 = -4 et yB - yA = 5 - (-2) = 7, donc AB(-4 ; 7).

**Question 2 :** Quelle est la distance entre les points M(1 ; 2) et N(4 ; 6) ?  
A. 7  
B. 5  
C. √7  
D. 25  
*Réponse correcte :* B  
*Explication :* MN = √[(4 - 1)² + (6 - 2)²] = √(3² + 4²) = √(9 + 16) = √25 = 5.

**Question 3 :** Si cos(α) = 0,8, quelle est la valeur de sin(α) pour un angle aigu ?  
A. 0,2  
B. 0,6  
C. 1  
D. 0,64  
*Réponse correcte :* B  
*Explication :* sin²(α) = 1 - 0,8² = 1 - 0,64 = 0,36, donc sin(α) = √0,36 = 0,6.

**Question 4 :** Quelle est la condition de colinéarité pour les vecteurs u(x ; y) et v(x' ; y') ?  
A. x × x' + y × y' = 0  
B. x × y' - x' × y = 0  
C. x + x' = y + y'  
D. x / y = x' / y'  
*Réponse correcte :* B  
*Explication :* Deux vecteurs sont colinéaires si et seulement si leur déterminant x y' - x' y est nul.

**Question 5 :** Quelles sont les coordonnées du milieu du segment [AB] avec A(4 ; -2) et B(2 ; 6) ?  
A. (6 ; 4)  
B. (3 ; 2)  
C. (1 ; 4)  
D. (-1 ; -4)  
*Réponse correcte :* B  
*Explication :* x = (4 + 2)/2 = 3 et y = (-2 + 6)/2 = 2, donc le milieu est (3 ; 2).

**Question 6 :** Si le vecteur AB est égal au vecteur DC, quelle est la nature du quadrilatère ABCD ?  
A. Un trapèze  
B. Un parallélogramme  
C. Un cerf-volant  
D. Un losange  
*Réponse correcte :* B  
*Explication :* L'égalité vectorielle AB = DC caractérise le parallélogramme ABCD.

**Question 7 :** Les vecteurs u(2 ; -3) et v(6 ; -9) sont-ils colinéaires ?  
A. Non  
B. Oui, car 2 × (-9) - 6 × (-3) = -18 + 18 = 0  
C. Seulement si le repère est orthonormé  
D. Oui, car ils ont la même longueur  
*Réponse correcte :* B  
*Explication :* Le produit en croix est nul (-18 - (-18) = 0), donc les vecteurs sont colinéaires (v = 3 u).

**Question 8 :** Si pour un angle aigu α on sait que sin(α) = 3/5 et cos(α) = 4/5, que vaut tan(α) ?  
A. 7/5  
B. 3/4  
C. 4/3  
D. 12/25  
*Réponse correcte :* B  
*Explication :* tan(α) = sin(α) / cos(α) = (3/5) / (4/5) = 3/4.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.