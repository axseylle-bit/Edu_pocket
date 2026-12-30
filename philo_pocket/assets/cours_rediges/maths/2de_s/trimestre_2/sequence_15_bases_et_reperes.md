# SÉQUENCE 15 : BASES ET REPÈRES (PLAN VECTORIEL, DÉTERMINANT)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir une base** $(\vec{i}, \vec{j})$ du plan vectoriel et décomposer tout vecteur $\vec{u} = x\,\vec{i} + y\,\vec{j}$.
2. **Calculer les coordonnées** d'un vecteur $\overrightarrow{AB}$, d'une somme $\vec{u} + \vec{v}$ et d'un produit $k\,\vec{u}$, ainsi que les coordonnées du milieu et la distance $AB$ en repère orthonormé.
3. **Calculer le déterminant** $\det(\vec{u}, \vec{v}) = xy' - x'y$ et l'utiliser pour tester la colinéarité de deux vecteurs.

---

## I. Activité préparatoire
Dans un repère $(O, \vec{i}, \vec{j})$, on donne $\vec{u}(2 ; -3)$ et $\vec{v}(-4 ; 6)$.
1. Trouver le réel $k$ tel que $\vec{v} = k\,\vec{u}$. Les vecteurs sont-ils colinéaires ?
2. Calculer $2 \times 6 - (-3) \times (-4)$. Que remarque-t-on ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Base du plan vectoriel et coordonnées
- Deux vecteurs non colinéaires $\vec{i}$ et $\vec{j}$ forment une **base** du plan vectoriel.
- **Théorème d'existence et d'unicité :** Pour tout vecteur $\vec{u}$ du plan, il existe un **unique** couple de réels $(x ; y)$ tel que $\vec{u} = x\,\vec{i} + y\,\vec{j}$. On note $\vec{u}\begin{pmatrix} x \\ y \end{pmatrix}$ ou $\vec{u}(x ; y)$.
- **Repère du plan :** Un triplet $(O, \vec{i}, \vec{j})$ où $O$ est un point (origine) et $(\vec{i}, \vec{j})$ une base.
  - Si $\vec{i} \perp \vec{j}$, le repère est **orthogonal**.
  - Si de plus $\|\vec{i}\| = \|\vec{j}\| = 1$, le repère est **orthonormé**.

### B. Formules analytiques (en repère quelconque et orthonormé)
Soient $A(x_A ; y_A)$, $B(x_B ; y_B)$, $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ :
- **Vecteur $\overrightarrow{AB}$ :** $\overrightarrow{AB}(x_B - x_A ; y_B - y_A)$.
- **Milieu $I$ de $[AB]$ :** $I\left(\dfrac{x_A + x_B}{2} ; \dfrac{y_A + y_B}{2}\right)$.
- **Opérations :** $(\vec{u} + \vec{v})(x + x' ; y + y')$ et $(k\,\vec{u})(kx ; ky)$.
- **Norme et distance (en repère orthonormé uniquement) :**
  $$\|\vec{u}\| = \sqrt{x^{2} + y^{2}} \qquad \text{et} \qquad AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2}}$$

### C. Déterminant de deux vecteurs
- **Définition :** Dans une base $(\vec{i}, \vec{j})$, le **déterminant** de $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ est le réel :
  $$\det(\vec{u}, \vec{v}) = \begin{vmatrix} x & x' \\ y & y' \end{vmatrix} = xy' - x'y$$
- **Critère de colinéarité :** $\vec{u}$ et $\vec{v}$ sont colinéaires si et seulement si $\det(\vec{u}, \vec{v}) = 0$ (soit $xy' - x'y = 0$).
- **Conséquence :** $(\vec{u}, \vec{v})$ forme une base du plan si et seulement si $\det(\vec{u}, \vec{v}) \neq 0$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Alignement et base
Dans un repère orthonormé, on donne $A(1 ; 2)$, $B(3 ; -1)$ et $C(7 ; -7)$.
1. Calculer les coordonnées de $\overrightarrow{AB}$ et $\overrightarrow{AC}$.
2. Calculer $\det(\overrightarrow{AB}, \overrightarrow{AC})$. Les points $A, B, C$ sont-ils alignés ?
3. Calculer la distance $AB$.

### Exercice 2 : Déterminer une coordonnée inconnue
Soient $\vec{u}(m + 1 ; 3)$ et $\vec{v}(4 ; m - 1)$. Pour quelles valeurs de $m \in \mathbb{R}$ les vecteurs $\vec{u}$ et $\vec{v}$ sont-ils colinéaires ?

---

## Corrigés détaillés

### Exercice 1
1. $\overrightarrow{AB}(3 - 1 ; -1 - 2) = \overrightarrow{AB}(2 ; -3)$ et $\overrightarrow{AC}(7 - 1 ; -7 - 2) = \overrightarrow{AC}(6 ; -9)$.
2. $\det(\overrightarrow{AB}, \overrightarrow{AC}) = 2 \times (-9) - (-3) \times 6 = -18 + 18 = 0$. Les vecteurs sont colinéaires, donc $A, B, C$ sont **alignés**.
3. $AB = \sqrt{2^{2} + (-3)^{2}} = \sqrt{4 + 9} = \sqrt{13}$.

### Exercice 2
$\vec{u}$ et $\vec{v}$ sont colinéaires $\Leftrightarrow (m + 1)(m - 1) - 3 \times 4 = 0 \Leftrightarrow m^{2} - 1 - 12 = 0 \Leftrightarrow m^{2} = 13 \Leftrightarrow m = \sqrt{13}$ ou $m = -\sqrt{13}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Deux vecteurs $(\vec{u}, \vec{v})$ forment une base du plan si et seulement si :  
A. $\det(\vec{u}, \vec{v}) = 0$  
B. $\det(\vec{u}, \vec{v}) \neq 0$  
C. $\|\vec{u}\| = \|\vec{v}\| = 1$  
D. Ils ont même direction  
*Réponse correcte :* B — Ils doivent être non colinéaires.

**Question 2 :** Que vaut $\det(\vec{u}, \vec{v})$ pour $\vec{u}(3 ; 5)$ et $\vec{v}(2 ; 4)$ ?  
A. $2$  
B. $-2$  
C. $22$  
D. $12$  
*Réponse correcte :* A — $3 \times 4 - 5 \times 2 = 12 - 10 = 2$.

**Question 3 :** Si $A(-1 ; 4)$ et $B(5 ; -2)$, le milieu $I$ de $[AB]$ a pour coordonnées :  
A. $(3 ; -3)$  
B. $(2 ; 1)$  
C. $(4 ; 2)$  
D. $(2 ; 3)$  
*Réponse correcte :* B — $\left(\dfrac{-1 + 5}{2} ; \dfrac{4 - 2}{2}\right) = (2 ; 1)$.

**Question 4 :** Dans un repère orthonormé, la distance entre $A(1 ; 1)$ et $B(4 ; 5)$ est :  
A. $7$  
B. $5$  
C. $\sqrt{7}$  
D. $25$  
*Réponse correcte :* B — $\sqrt{(4 - 1)^{2} + (5 - 1)^{2}} = \sqrt{9 + 16} = 5$.

**Question 5 :** Les vecteurs $\vec{u}(-2 ; 6)$ et $\vec{v}(3 ; -9)$ sont :  
A. Orthogonaux  
B. Colinéaires  
C. Opposés  
D. Égaux  
*Réponse correcte :* B — $\det(\vec{u}, \vec{v}) = (-2)(-9) - 6 \times 3 = 18 - 18 = 0$.

**Question 6 :** La formule $AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2}}$ n'est valable que dans un repère :  
A. Quelconque  
B. Orthogonal seulement  
C. Orthonormé  
D. Direct uniquement  
*Réponse correcte :* C — Il faut orthogonalité et même unité de longueur ($1$) sur les axes.

**Question 7 :** Si $\vec{u} = 3\,\vec{i} - 2\,\vec{j}$, les coordonnées de $\vec{u}$ dans $(\vec{i}, \vec{j})$ sont :  
A. $(-2 ; 3)$  
B. $(3 ; -2)$  
C. $(3 ; 2)$  
D. $(1 ; 1)$  
*Réponse correcte :* B — Coefficients respectifs selon $\vec{i}$ et $\vec{j}$.

**Question 8 :** Si $\det(\overrightarrow{AB}, \overrightarrow{CD}) = 0$, alors les droites $(AB)$ et $(CD)$ sont :  
A. Perpendiculaires  
B. Parallèles  
C. Sécantes en $O$  
D. De même longueur  
*Réponse correcte :* B — Les vecteurs directeurs sont colinéaires.
