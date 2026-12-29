# Séquence 20 : Cônes de révolution, Patrons et Résolution graphique

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 24 (Séquences 39, 40 et 41)  
**Domaines :** Géométrie dans l'espace / Algèbre & Fonctions  
**Références IPN Gabon :** Programme officiel 2026-2027 – Cône de révolution (éléments, génératrice, patron, angle du secteur circulaire) et résolution graphique d'un système de deux équations à deux inconnues.

---

## I. Situation-problème contextualisée (Gabon)

Un artisan sculpteur et vannier du marché de Mont-Bouët à Libreville fabrique des abat-jour coniques traditionnels tressés en raphia et rotin pour décorer un complexe écotouristique situé dans le parc national de Loango.

1. L'abat-jour conique a la forme d'un cône de révolution dont la base circulaire a un rayon r = 12 cm et dont la hauteur verticale [SO] mesure h = 16 cm (où S est le sommet du cône et O le centre du cercle de base).
2. Pour découper la pièce de raphia nécessaire au patron de la surface latérale du cône, l'artisan doit connaître :
   - La longueur de la génératrice g = SA du cône.
   - L'angle d'ouverture α (en degrés) du secteur circulaire formant le développement latéral.
3. Par ailleurs, pour rentabiliser la fabrication, l'artisan compare deux fournisseurs de raphia :
   - Fournisseur A : forfait de transport fixe de $3\,000$ FCFA plus 500 FCFA par mètre de ruban de raphia (y = 500x + 3000).
   - Fournisseur B : aucun forfait fixe, mais 800 FCFA par mètre de raphia (y = 800x).

**Défis posés aux élèves de 3ème :**
- Calculer la génératrice g et l'angle α du patron du cône pour permettre la découpe exacte du tissu de raphia sans gaspillage.
- Représenter graphiquement les deux tarifs dans un repère et déterminer par lecture graphique le point d'intersection correspondant au métrage pour lequel les deux fournisseurs coûtent exactement le même prix.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Le Cône de révolution : Éléments et Propriétés

#### 1. Définition
Un **cône de révolution** est un solide engendré par la rotation d'un triangle SOA rectangle en O autour de l'axe vertical (SO).
- Le point **S** est le **sommet** du cône.
- Le segment **[SO]** est la **hauteur** du cône (notée h) ; sa droite support (SO) est **l'axe de révolution**.
- La base est un **disque** de centre O et de rayon r = OA.
- Tout segment [SA] reliant le sommet S à un point A du cercle de base est une **génératrice** du cône (notée g).

#### 2. Relation fondamentale de la génératrice (Théorème de Pythagore)
Dans le cône de révolution, le triangle SOA est rectangle en O. D'après le théorème de Pythagore :
**$SA^{2}$ = $SO^{2}$ + $OA^{2}$**  c'est-à-dire :
**$g^{2}$ = $h^{2}$ + $r^{2}$**  d'où  **g = $\sqrt{h^{2} + r^{2}}$**

*Exemple de l'artisan de Mont-Bouët :*
r = 12 cm et h = 16 cm.
$g^{2}$ = $16^{2}$ + $12^{2}$ = 256 + 144 = 400.
g = $\sqrt{400}$ = 20 cm.
La génératrice mesure exactement 20 cm.

---

### B. Patron d'un cône de révolution

Le patron d'un cône de révolution est composé de deux pièces distinctes :
1. **La base :** un disque plein de rayon r. Son périmètre est **P = 2 × π × r**.
2. **La surface latérale :** un secteur circulaire d'un disque de rayon égal à la génératrice g, ayant pour angle au sommet α (en degrés).

#### Formule de l'angle du secteur circulaire α
La longueur de l'arc de cercle du secteur latéral doit être exactement égale au périmètre du cercle de base pour que le patron se referme parfaitement sans pli ni manque :
Longueur de l'arc = (α / 360°) × (2 × π × g).
Comme cette longueur vaut 2 × π × r :
(α / 360°) × (2 × π × g) = 2 × π × r.
En simplifiant par 2 × π :
(α / 360°) × g = r.
D'où la formule fondamentale :
**α = ($\dfrac{r}{g}$) × 360°**

*Application numérique :*
r = 12 cm et g = 20 cm.
α = ($\dfrac{12}{20}$) × 360° = 0,6 × 360° = 216°.
Le patron de la surface latérale est un secteur angulaire de 216° découpé dans un disque de rayon 20 cm.

---

### C. Résolution graphique d'un système de deux équations linéaires

Un système de deux équations à deux inconnues :
{ a1 x + b1 y = c1   (D1)
{ a2 x + b2 y = c2   (D2)

Chaque équation peut être transformée en une équation réduite de droite du type y = mx + p (si le coefficient de y n'est pas nul).
- La première équation définit une droite (D1).
- La seconde équation définit une droite (D2).

#### Règle de résolution graphique
1. On trace les deux droites (D1) et (D2) dans un même repère orthonormé en déterminant au moins deux points distincts pour chaque droite.
2. Si les droites (D1) et (D2) ont des pentes (coefficients directeurs) différentes, elles sont sécantes en un unique point I($x_0$ ; $y_0$).
3. Les coordonnées ($x_0$ ; $y_0$) du point d'intersection sont la solution graphique du système : **S = {($x_0$ ; $y_0$)}**.
4. Si les droites sont strictement parallèles, il n'y a pas d'intersection : S = ∅.
5. Si les droites sont confondues, il y a une infinité de solutions.

*Exemple de l'artisan :*
- (D1) : y = 500x + 3000
- (D2) : y = 800x
Pour trouver le point d'intersection :
800x = 500x + 3000  =>  300x = 3000  =>  x = 10 mètres.
y = 800 × 10 = $8\,000$ FCFA.
Les deux droites se coupent au point I(10 ; 8000). Pour 10 mètres de raphia, les deux fournisseurs coûtent exactement $8\,000$ FCFA.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
Un cône de révolution a pour rayon de base r = 3 cm et pour hauteur h = 4 cm.
1. Calculer la longueur de sa génératrice g.
2. Calculer l'angle α du secteur de disque formant sa surface latérale.

#### Exercice 1.2
Soit le système suivant :
{ y = 2x - 1
{ y = -x + 5
Déterminer par le calcul les coordonnées du point d'intersection des deux droites, puis vérifier graphiquement.

---

### Niveau 2 : Entraînement et manipulation spatiale (6 points)

#### Exercice 2.1
Un cône de révolution a une génératrice de 15 cm et son patron latéral est un demi-disque (angle α = 180°).
1. Déterminer le rayon r de sa base.
2. Calculer la hauteur exacte h de ce cône (sous la forme a$\sqrt{b}$ avec a et b entiers).
3. Donner la valeur arrondie de h au millimètre près.

#### Exercice 2.2 : Résolution graphique
Dans un repère orthonormé (O, I, J) d'unité 1 cm :
1. Tracer la droite (D1) d'équation 2x - y = 3.
2. Tracer la droite (D2) d'équation x + 2y = 4.
3. Lire sur le graphique les coordonnées du point d'intersection I.
4. Confirmer ce résultat par le calcul algébrique.

---

### Niveau 3 : Approfondissement et modélisation complexe (10 points)

#### Exercice 3.1 : Toiture conique d'un pavillon de l'arboretum de Raponda Walker
Pour abriter les visiteurs du parc de la Mondah (nord de Libreville), l'Agence Nationale des Parcs Nationaux (ANPN) fait construire une paillote circulaire couverte d'un toit conique en tuiles de bardeaux de bois.
- Le diamètre de la paillote au sol est D = 6 mètres (donc rayon r = 3 m).
- La hauteur du cône de toiture est h = 2,25 m.

1. Calculer la longueur de la génératrice g du toit au centimètre près.
2. Calculer l'angle α du patron du toit au degré près.
3. Calculer l'aire latérale du toit en utilisant la formule $A_{lat}$ = π × r × g (prendre π ≈ 3,1416).
4. Chaque mètre carré de toiture nécessite 45 bardeaux de bois vendus par paquets de 50 unités à $18\,500$ FCFA le paquet.
   a) Combien de bardeaux faut-il commander au total en prévoyant 10% de marge de découpe ?
   b) Combien de paquets complets faut-il acheter et quel est le coût total de la toiture ?

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
1. Dans le triangle rectangle formé par la hauteur, le rayon et la génératrice :
   $g^{2}$ = $r^{2}$ + $h^{2}$ = $3^{2}$ + $4^{2}$ = 9 + 16 = 25.
   **g = $\sqrt{25}$ = 5 cm**.
2. α = ($\dfrac{r}{g}$) × 360° = ($\dfrac{3}{5}$) × 360° = 0,6 × 360° = **216°**.

### Solution 1.2
À l'intersection des deux droites :
2x - 1 = -x + 5
2x + x = 5 + 1
3x = 6  =>  x = 2.
Puis y = 2(2) - 1 = 4 - 1 = 3.
Le point d'intersection est **I(2 ; 3)**.

### Solution 2.1
1. On sait que α = ($\dfrac{r}{g}$) × 360°.
   180° = ($\dfrac{r}{15}$) × 360°
   $\dfrac{180}{360}$ = $\dfrac{r}{15}$  =>  $\dfrac{1}{2}$ = $\dfrac{r}{15}$  =>  **r = $\dfrac{15}{2}$ = 7,5 cm**.
2. D'après le théorème de Pythagore dans le cône :
   $g^{2}$ = $h^{2}$ + $r^{2}$  =>  $h^{2}$ = $g^{2}$ - $r^{2}$
   $h^{2}$ = $15^{2}$ - (7,5)² = 225 - 56,25 = 168,75 = $\dfrac{675}{4}$.
   h = $\sqrt{675}$ / 2 = $\sqrt{225 × 3}$ / 2 = **(15$\sqrt{3}$) / 2 cm**.
3. Comme $\sqrt{3}$ ≈ 1,732 :
   h ≈ (15 × 1,732) / 2 ≈ 12,99 cm ≈ **13,0 cm** (soit 130 mm).

### Solution 2.2
1. Droite (D1) : 2x - y = 3  =>  y = 2x - 3.
   Si x = 0, y = -3  =>  Point A(0 ; -3).
   Si x = 2, y = 2(2) - 3 = 1  =>  Point B(2 ; 1).
2. Droite (D2) : x + 2y = 4  =>  2y = -x + 4  =>  y = -0,5x + 2.
   Si x = 0, y = 2  =>  Point C(0 ; 2).
   Si x = 4, y = 0  =>  Point D(4 ; 0).
3. Graphiquement, les deux droites se croisent au point I de coordonnées **(2 ; 1)**.
4. Calcul de vérification :
   2x - 3 = -0,5x + 2
   2,5x = 5  =>  x = $\dfrac{5}{2}$,5 = 2.
   y = 2(2) - 3 = 1.
   Le couple solution est bien **S = {(2 ; 1)}**.

### Solution 3.1
1. r = 3 m et h = 2,25 m.
   $g^{2}$ = $r^{2}$ + $h^{2}$ = $3^{2}$ + (2,25)² = 9 + 5,0625 = 14,0625.
   **g = $\sqrt{14{,}0625}$ = 3,75 mètres** (exactement 3 m et 75 cm).
2. α = ($\dfrac{r}{g}$) × 360° = ($\dfrac{3}{3}$,75) × 360° = 0,8 × 360° = **288°**.
3. Aire latérale :
   $A_{lat}$ = π × r × g = 3,1416 × 3 × 3,75 = **35,343 m²** (environ 35,34 m²).
4. a) Nombre de bardeaux de base :
      35,343 × 45 ≈ 1 590,4 bardeaux.
      Avec 10% de marge de découpe supplémentaire :
      1 590,4 × 1,10 = 1 749,4 bardeaux, soit **$1\,750$ bardeaux**.
   b) Nombre de paquets de 50 :
      $1\,750$ ÷ 50 = **35 paquets**.
      Coût total de la toiture :
      35 × $18\,500$ FCFA = **$647\,500$ FCFA**.

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
Dans un cône de révolution de rayon r, de hauteur h et de génératrice g, quelle relation métrique lie toujours ces trois longueurs ?  
- A) g = r + h  
- B) $g^{2}$ = $r^{2}$ + $h^{2}$  
- C) $h^{2}$ = $g^{2}$ + $r^{2}$  
- D) $g^{2}$ = $r^{2}$ - $h^{2}$  
*Réponse correcte :* B  
*Explication :* La hauteur [SO] est perpendiculaire au plan de la base en son centre O. Le triangle SOA est donc rectangle en O, ce qui donne par le théorème de Pythagore $SA^{2}$ = $SO^{2}$ + $OA^{2}$, soit $g^{2}$ = $h^{2}$ + $r^{2}$.

**Question 2 :**  
Quelle est la formule donnant l'angle α (en degrés) du secteur de disque formant le patron de la surface latérale d'un cône ?  
- A) α = ($\dfrac{g}{r}$) × 360°  
- B) α = ($\dfrac{r}{h}$) × 180°  
- C) α = ($\dfrac{r}{g}$) × 360°  
- D) α = ($\dfrac{h}{g}$) × 360°  
*Réponse correcte :* C  
*Explication :* La longueur de l'arc du secteur latéral (α/360°) × 2πg doit égaler le périmètre de la base circulaire 2πr. En simplifiant, on obtient α = ($\dfrac{r}{g}$) × 360°.

**Question 3 :**  
Si le rayon d'un cône est r = 5 cm et sa génératrice g = 10 cm, quel est l'angle du secteur de son patron latéral ?  
- A) 90°  
- B) 120°  
- C) 180°  
- D) 240°  
*Réponse correcte :* C  
*Explication :* α = ($\dfrac{5}{10}$) × 360° = 0,5 × 360° = 180°. La surface latérale se déploie exactement en un demi-disque.

**Question 4 :**  
Graphiquement, la solution d'un système de deux équations du premier degré à deux inconnues correspond à :  
- A) L'ordonnée à l'origine de la première droite.  
- B) Les coordonnées du point d'intersection des deux droites.  
- C) L'aire du triangle formé par les deux droites et l'axe des abscisses.  
- D) La moyenne des deux coefficients directeurs.  
*Réponse correcte :* B  
*Explication :* Chaque équation linéaire correspond à une droite. Un point appartient aux deux droites si et seulement si ses coordonnées (x ; y) vérifient les deux équations. C'est le point d'intersection des droites.

**Question 5 :**  
Que peut-on affirmer si les deux droites associées à un système d'équations ont le même coefficient directeur mais des ordonnées à l'origine différentes ?  
- A) Le système a une unique solution.  
- B) Les droites sont confondues et le système a une infinité de solutions.  
- C) Les droites sont strictement parallèles et le système n'admet aucune solution.  
- D) Les droites sont perpendiculaires.  
*Réponse correcte :* C  
*Explication :* Des droites ayant le même coefficient directeur et des ordonnées à l'origine distinctes sont strictement parallèles. Elles ne se croisent jamais, donc le système n'a aucune solution (ensemble vide ∅).

**Question 6 :**  
Un cône de révolution a pour rayon r = 8 cm et pour génératrice g = 17 cm. Quelle est sa hauteur h ?  
- A) 9 cm  
- B) 15 cm  
- C) 25 cm  
- D) $\sqrt{353}$ cm  
*Réponse correcte :* B  
*Explication :* $h^{2}$ = $g^{2}$ - $r^{2}$ = $17^{2}$ - $8^{2}$ = 289 - 64 = 225. Donc h = $\sqrt{225}$ = 15 cm.

**Question 7 :**  
L'aire latérale d'un cône de révolution de rayon de base r et de génératrice g est donnée par la formule :  
- A) A = 2 × π × r × h  
- B) A = π × $r^{2}$ × h  
- C) A = π × r × g  
- D) A = ($\dfrac{1}{3}$) × π × $r^{2}$  
*Réponse correcte :* C  
*Explication :* L'aire latérale d'un cône vaut l'aire du secteur circulaire de rayon g et d'angle α, soit (α/360°) × π × $g^{2}$. Comme α/360° = $\dfrac{r}{g}$, on a A = ($\dfrac{r}{g}$) × π × $g^{2}$ = π × r × g.

**Question 8 :**  
Les droites (D1) : y = 3x - 4 et (D2) : y = -2x + 6 se coupent au point de coordonnées :  
- A) (2 ; 2)  
- B) (1 ; -1)  
- C) (0 ; -4)  
- D) (3 ; 5)  
*Réponse correcte :* A  
*Explication :* On résout 3x - 4 = -2x + 6 => 5x = 10 => x = 2. Puis y = 3(2) - 4 = 2. Le point d'intersection est (2 ; 2).
