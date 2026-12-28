# Séquence 19 : Systèmes de deux équations à deux inconnues et Trigonométrie (Tangente)

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 23 (Séquences 36, 37 et 38)  
**Domaines :** Algèbre & Organisation de donné$\dfrac{es}{G}$éométrie du triangle  
**Références IPN Gabon :** Programme officiel 2026-2027 – Résolution algébrique des systèmes linéaires (substitution et combinaison) et rapport trigonométrique tangente d'un angle aigu.

---

## I. Situation-problème contextualisée (Gabon)

À la gare ferroviaire de la SETRAG à Owendo (province de l'Estuaire), une coopérative agricole de Lambaréné expédie deux types de colis par train Transgabonais vers Franceville : des sacs d'arachides de masse x (en kg) et des cartons de pâte de manioc de masse y (en kg).

1. Lors du premier convoi du mardi matin, un groupe expédie 3 sacs d'arachides et 2 cartons de manioc, pour une masse totale enregistrée sur la balance électronique de 115 kg.
2. Lors du second convoi du jeudi, un autre groupement expédie 2 sacs d'arachides et 5 cartons de manioc, totalisant une masse de 150 kg.
3. De plus, pour surveiller le quai de chargement des conteneurs, un technicien de la SETRAG a placé une caméra de vidéosurveillance au sommet d'un pylône vertical [SH] de hauteur inconnue. Le technicien se place au sol en un point M situé à 24 mètres du pied H du pylône. À l'aide d'un théodolite laser, il mesure l'angle d'élévation SMH = 31°.

**Défis posés aux élèves de 3ème :**
- Déterminer la masse unitaire exacte d'un sac d'arachides et d'un carton de manioc à l'aide d'un système d'équations linéaires.
- Calculer la hauteur SH du pylône de surveillance au décimètre près en utilisant la tangente trigonométrique.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Systèmes de deux équations du premier degré à deux inconnues

Un système de deux équations linéaires à deux inconnues x et y s'écrit sous la forme générale :
{ ax + by = c  
{ a'x + b'y = c'
où a, b, c, a', b', c' sont des nombres réels donnés avec (a, b) ≠ (0, 0) et (a', b') ≠ (0, 0).

Une solution du système est un couple de réels noté (x ; y) qui vérifie simultanément les deux équations.

#### 1. Méthode par substitution
Cette méthode consiste à exprimer l'une des inconnues en fonction de l'autre à partir de l'une des équations (généralement celle où le coefficient vaut 1 ou -1), puis à remplacer (substituer) cette expression dans la seconde équation.

*Exemple didactique :*
Soit le système :
{ x - 2y = 1   (E1)
{ 3x + 4y = 23 (E2)

- D'après (E1), on isole x : x = 1 + 2y.
- On substitue cette expression de x dans (E2) :
  3(1 + 2y) + 4y = 23
  3 + 6y + 4y = 23
  10y = 23 - 3
  10y = 20  =>  y = $\dfrac{20}{10}$ = 2.
- On calcule x en remplaçant y par 2 :
  x = 1 + 2(2) = 1 + 4 = 5.
- Conclusion : L'unique solution du système est le couple S = {(5 ; 2)}.

#### 2. Méthode par combinaison linéaire (ou élimination)
Cette méthode consiste à multiplier chaque équation par des nombres judicieusement choisis pour rendre opposés les coefficients de l'une des inconnues, puis à additionner membre à membre les deux équations obtenues pour éliminer cette inconnue.

*Exemple didactique (le problème de la SETRAG) :*
{ 3x + 2y = 115   (E1)
{ 2x + 5y = 150   (E2)

Pour éliminer x, on multiplie (E1) par 2 et (E2) par -3 :
{ 2 × (3x + 2y) = 2 × 115  =>   6x + 4y = 230
{ -3 × (2x + 5y) = -3 × 150 =>  -6x - 15y = -450

En additionnant membre à membre :
(6x - 6x) + (4y - 15y) = 230 - 450
-11y = -220
y = -220 / (-11) = 20.

On reporte la valeur y = 20 dans (E1) :
3x + 2(20) = 115
3x + 40 = 115
3x = 115 - 40 = 75
x = $\dfrac{75}{3}$ = 25.

Vérification dans (E2) : 2(25) + 5(20) = 50 + 100 = 150 (correct !).
Un sac d'arachides pèse 25 kg et un carton de manioc pèse 20 kg.

---

### B. Trigonométrie dans le triangle rectangle : La Tangente

#### 1. Définition du rapport tangente
Dans un triangle ABC rectangle en A :
Pour l'un quelconque des deux angles aigus (par exemple l'angle $\widehat{B}$) :
- Le côté adjacent à l'angle $\widehat{B}$ est [AB].
- Le côté opposé à l'angle $\widehat{B}$ est [AC].
- L'hypoténuse est [BC].

Par définition :
**tan(B) = (longueur du côté opposé à l'angle $\widehat{B}$) / (longueur du côté adjacent à l'angle $\widehat{B}$) = $\dfrac{AC}{AB}$**

*Remarque essentielle :*
Contrairement au cosinus et au sinus qui sont toujours strictement compris entre 0 et 1 pour un angle aigu, la tangente peut être supérieure à 1 (lorsque le côté opposé est plus long que le côté adjacent, c'est-à-dire quand l'angle est supérieur à 45°).

#### 2. Relations trigonométriques fondamentales
Pour tout angle aigu de mesure α :
1. **tan(α) = sin(α) / cos(α)**
2. **$\cos^{2}$(α) + $\sin^{2}$(α) = 1**
3. **1 + $\tan^{2}$(α) = 1 / $\cos^{2}$(α)**

*Démonstration de tan(α) = sin(α) / cos(α) :*
sin(B) = $\dfrac{AC}{BC}$ et cos(B) = $\dfrac{AB}{BC}$.
Donc sin(B) / cos(B) = ($\dfrac{AC}{BC}$) ÷ ($\dfrac{AB}{BC}$) = ($\dfrac{AC}{BC}$) × ($\dfrac{BC}{AB}$) = $\dfrac{AC}{AB}$ = tan(B).

#### 3. Valeurs remarquables de la tangente
- tan(30°) = sin(30°) / cos(30°) = ($\dfrac{1}{2}$) / ($\sqrt{3}$/2) = 1 / $\sqrt{3}$ = $\sqrt{3}$ / 3 ≈ 0,577
- tan(45°) = sin(45°) / cos(45°) = ($\sqrt{2}$/2) / ($\sqrt{2}$/2) = 1
- tan(60°) = sin(60°) / cos(60°) = ($\sqrt{3}$/2) / ($\dfrac{1}{2}$) = $\sqrt{3}$ ≈ 1,732

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
Résoudre dans ℝ² par substitution :
{ y = 3x - 5
{ 2x + y = 15

#### Exercice 1.2
Soit EFG un triangle rectangle en E tel que EF = 8 cm et EG = 6 cm.
1. Calculer tan(EFG).
2. En déduire la mesure arrondie au degré de l'angle $\widehat{EFG}$.

---

### Niveau 2 : Entraînement et maîtrise technique (6 points)

#### Exercice 2.1 : Résolution par combinaison
Résoudre dans ℝ² le système suivant :
{ 4x - 3y = 11
{ 5x + 2y = 8

#### Exercice 2.2 : Propriété algébrique de la tangente
Un angle aigu β a pour cosinus cos(β) = $\dfrac{4}{5}$.
1. Sans utiliser la calculatrice, calculer la valeur exacte de sin(β).
2. En déduire la valeur exacte de tan(β).

---

### Niveau 3 : Approfondissement et modélisation type BEPC (10 points)

#### Exercice 3.1 : Problème complet de la caméra de surveillance SETRAG
Un technicien de la SETRAG à Owendo observe le pylône [SH] de hauteur h, perpendiculaire au sol horizontal en H.
D'un point A du sol, il mesure l'angle d'élévation SAH = 28°.
Il avance ensuite de 15 mètres en ligne droite vers le pied du pylône jusqu'à un point B (les points A, B, H sont alignés dans cet ordre). Depuis B, il mesure un nouvel angle d'élévation SBH = 42°.

1. Exprimer la distance AH en fonction de h et de tan(28°).
2. Exprimer la distance BH en fonction de h et de tan(42°).
3. Sachant que AH - BH = AB = 15 m, en déduire une équation d'inconnue h.
4. Calculer la hauteur h du pylône arrondie au centimètre près.

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
Système :
{ y = 3x - 5
{ 2x + y = 15
On remplace y dans la 2ème équation :
2x + (3x - 5) = 15
5x - 5 = 15
5x = 20  =>  x = 4.
Puis y = 3(4) - 5 = 12 - 5 = 7.
Le couple solution est **S = {(4 ; 7)}**.

### Solution 1.2
1. Dans le triangle EFG rectangle en E, le côté opposé à l'angle $\widehat{EFG}$ est [EG] et le côté adjacent est [EF].
   tan(EFG) = $\dfrac{EG}{EF}$ = $\dfrac{6}{8}$ = $\dfrac{3}{4}$ = **0,75**.
2. À la calculatrice, arctan(0,75) ≈ 36,87°.
   L'angle $\widehat{EFG}$ mesure environ **37°**.

### Solution 2.1
Système :
{ 4x - 3y = 11  (E1)
{ 5x + 2y = 8   (E2)
Multiplions (E1) par 2 et (E2) par 3 pour éliminer y :
{ 8x - 6y = 22
{ 15x + 6y = 24
Somme membre à membre :
(8x + 15x) + (-6y + 6y) = 22 + 24
23x = 46  =>  x = 2.
Remplaçons x = 2 dans (E2) :
5(2) + 2y = 8
10 + 2y = 8
2y = 8 - 10 = -2  =>  y = -1.
Vérification dans (E1) : 4(2) - 3(-1) = 8 + 3 = 11 (vrai).
Solution : **S = {(2 ; -1)}**.

### Solution 2.2
1. On sait que $\cos^{2}$(β) + $\sin^{2}$(β) = 1.
   ($\dfrac{4}{5}$)² + $\sin^{2}$(β) = 1
   $\dfrac{16}{25}$ + $\sin^{2}$(β) = 1
   $\sin^{2}$(β) = 1 - $\dfrac{16}{25}$ = $\dfrac{9}{25}$.
   Comme β est un angle aigu, sin(β) > 0, donc **sin(β) = $\sqrt{\dfrac{9}{25}}$ = $\dfrac{3}{5}$**.
2. tan(β) = sin(β) / cos(β) = ($\dfrac{3}{5}$) / ($\dfrac{4}{5}$) = ($\dfrac{3}{5}$) × ($\dfrac{5}{4}$) = **$\dfrac{3}{4}$ = 0,75**.

### Solution 3.1
1. Dans le triangle SAH rectangle en H :
   tan(28°) = $\dfrac{SH}{AH}$ = $\dfrac{h}{AH}$  =>  **AH = h / tan(28°)**.
2. Dans le triangle SBH rectangle en H :
   tan(42°) = $\dfrac{SH}{BH}$ = $\dfrac{h}{BH}$  =>  **BH = h / tan(42°)**.
3. On a AH - BH = 15, soit :
   (h / tan(28°)) - (h / tan(42°)) = 15
   h × [(1 / tan(28°)) - (1 / tan(42°))] = 15.
4. Calcul des valeurs approchées :
   tan(28°) ≈ 0,5317  =>  1 / tan(28°) ≈ 1,8807.
   tan(42°) ≈ 0,9004  =>  1 / tan(42°) ≈ 1,1106.
   Différence : 1,8807 - 1,1106 = 0,7701.
   Donc h = $\dfrac{15}{0}$,7701 ≈ 19,477 m.
   La hauteur du pylône de surveillance est d'environ **19,48 mètres** (soit 19 m et 48 cm).

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
Dans un système d'équations linéaires à deux inconnues, que représente géométriquement la solution unique du système ?  
- A) La somme des pentes des deux droites.  
- B) Le point d'intersection des deux droites représentatives dans un repère.  
- C) La distance minimale entre les deux droites.  
- D) Le milieu du segment formé par les ordonnées à l'origine.  
*Réponse correcte :* B  
*Explication :* Chaque équation du premier degré ax + by = c représente une droite dans le plan. Un couple (x ; y) solution simultanée des deux équations est le point commun, c'est-à-dire le point d'intersection des deux droites sécantes.

**Question 2 :**  
Quel est le couple solution du système { 2x + y = 7 ; x - y = 2 } ?  
- A) (3 ; 1)  
- B) (1 ; 5)  
- C) (4 ; -1)  
- D) (2 ; 3)  
*Réponse correcte :* A  
*Explication :* En additionnant membre à membre les deux équations : (2x + x) + (y - y) = 7 + 2 => 3x = 9 => x = 3. Puis y = x - 2 = 3 - 2 = 1. Le couple solution est (3 ; 1).

**Question 3 :**  
Dans un triangle RST rectangle en R, la tangente de l'angle $\widehat{RST}$ est égale à :  
- A) $\dfrac{RS}{ST}$  
- B) $\dfrac{RT}{ST}$  
- C) $\dfrac{RT}{RS}$  
- D) $\dfrac{RS}{RT}$  
*Réponse correcte :* C  
*Explication :* Par définition, la tangente est le rapport du côté opposé sur le côté adjacent. Le côté opposé à l'angle $\widehat{S}$ est [RT] et le côté adjacent est [RS]. Donc tan(RST) = $\dfrac{RT}{RS}$.

**Question 4 :**  
Sachant que sin(x) = 0,6 et cos(x) = 0,8 pour un angle aigu x, que vaut tan(x) ?  
- A) 1,4  
- B) 0,48  
- C) 0,75  
- D) 1,33  
*Réponse correcte :* C  
*Explication :* On utilise la formule tan(x) = sin(x) / cos(x) = $\dfrac{0{,}6}{0{,}8}$ = $\dfrac{6}{8}$ = $\dfrac{3}{4}$ = 0,75.

**Question 5 :**  
Quelle est la valeur exacte de tan(45°) ?  
- A) 0,5  
- B) 1  
- C) $\sqrt{2}$  
- D) $\sqrt{3}$ / 3  
*Réponse correcte :* B  
*Explication :* Dans un triangle rectangle isocèle, les angles aigus mesurent 45° et les deux côtés de l'angle droit ont la même longueur c. Ainsi tan(45°) = $\dfrac{c}{c}$ = 1.

**Question 6 :**  
Si tan(α) = $\sqrt{3}$, quelle est la mesure de l'angle aigu α en degrés ?  
- A) 30°  
- B) 45°  
- C) 60°  
- D) 90°  
*Réponse correcte :* C  
*Explication :* Pour α = 60°, sin(60°) = $\sqrt{3}$/2 et cos(60°) = $\dfrac{1}{2}$. On a donc tan(60°) = ($\sqrt{3}$/2) / ($\dfrac{1}{2}$) = $\sqrt{3}$.

**Question 7 :**  
Un mât vertical de pirogue à Port-Gentil mesure 4 mètres de haut et projette au sol une ombre horizontale de 4 mètres de long. Quel est l'angle d'élévation du soleil par rapport au sol ?  
- A) 30°  
- B) 45°  
- C) 60°  
- D) 90°  
*Réponse correcte :* B  
*Explication :* Soit θ l'angle formé avec le sol : tan(θ) = hauteur / ombre = $\dfrac{4}{4}$ = 1. Or tan(45°) = 1, donc le soleil forme un angle de 45° avec le sol.

**Question 8 :**  
Si un système de deux équations linéaires a pour équations deux droites strictement parallèles, combien admet-il de solutions ?  
- A) Une unique solution.  
- B) Exactement deux solutions.  
- C) Une infinité de solutions.  
- D) Aucune solution (l'ensemble vide).  
*Réponse correcte :* D  
*Explication :* Deux droites strictement parallèles ne se coupent en aucun point. Par conséquent, il n'existe aucun couple (x ; y) qui vérifie simultanément les deux équations : le système n'admet aucune solution (S = ∅).
