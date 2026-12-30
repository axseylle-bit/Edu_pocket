# SÉQUENCE 12 : BASES ET REPÈRES DE L'ESPACE (PARTIE A : BASES, REPÈRES ET COORDONNÉES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Reconnaître si trois vecteurs de l'espace forment une base** (vecteurs non coplanaires).
2. **Déterminer les coordonnées d'un vecteur et d'un point** dans un repère de l'espace $(O ; \vec{i}, \vec{j}, \vec{k})$.
3. **Effectuer des calculs analytiques** dans l'espace (vecteur $\overrightarrow{AB}$, milieu d'un segment, colinéarité, coplanarité).

---

## I. Activité préparatoire
Dans un cube $ABCDEFGH$ d'arête $1$, on considère les vecteurs $\vec{i} = \overrightarrow{AB}$, $\vec{j} = \overrightarrow{AD}$ et $\vec{k} = \overrightarrow{AE}$.
1. Les vecteurs $\vec{i}$, $\vec{j}$ et $\vec{k}$ sont-ils coplanaires ?
2. Exprimer les vecteurs $\overrightarrow{AC}$, $\overrightarrow{AG}$ et $\overrightarrow{DF}$ en fonction de $\vec{i}$, $\vec{j}$ et $\vec{k}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Bases et repères de l'espace
- Trois vecteurs non coplanaires $(\vec{i}, \vec{j}, \vec{k})$ forment une **base de l'espace**.
- **Théorème fondamental :** Tout vecteur $\vec{u}$ de l'espace s'écrit de manière **unique** sous la forme $\vec{u} = x\vec{i} + y\vec{j} + z\vec{k}$. Le triplet $(x ; y ; z)$ est le triplet des **coordonnées** de $\vec{u}$ dans la base $(\vec{i}, \vec{j}, \vec{k})$.
- Un **repère de l'espace** est un quadruplet $(O ; \vec{i}, \vec{j}, \vec{k})$ où $O$ est l'origine et $(\vec{i}, \vec{j}, \vec{k})$ une base. Un point $M$ a pour coordonnées $(x ; y ; z)$ (abscisse, ordonnée, cote) si $\overrightarrow{OM} = x\vec{i} + y\vec{j} + z\vec{k}$.

### 2. Formules analytiques dans un repère $(O ; \vec{i}, \vec{j}, \vec{k})$
Soient $A(x_A ; y_A ; z_A)$ et $B(x_B ; y_B ; z_B)$ :
- $\overrightarrow{AB}\begin{pmatrix} x_B - x_A \\ y_B - y_A \\ z_B - z_A \end{pmatrix}$
- Milieu $I$ de $[AB]$ : $I\left(\dfrac{x_A + x_B}{2} ; \dfrac{y_A + y_B}{2} ; \dfrac{z_A + z_B}{2}\right)$.
- **Distance dans un repère orthonormé :**
  $$AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2} + (z_B - z_A)^{2}}$$
  $$\|\vec{u}\| = \sqrt{x^{2} + y^{2} + z^{2}}$$

### 3. Colinéarité et coplanarité analytiques
- Deux vecteurs $\vec{u}(x ; y ; z)$ et $\vec{v}(x' ; y' ; z')$ sont **colinéaires** si leurs coordonnées sont proportionnelles : $\exists k \in \mathbb{R},\; \vec{v} = k\vec{u}$ (ou $\vec{u} = \vec{0}$).
- Trois vecteurs $\vec{u}, \vec{v}, \vec{w}$ sont **coplanaires** si et seulement si l'un est combinaison linéaire des deux autres (par exemple $\vec{w} = a\vec{u} + b\vec{v}$), ce qui revient à résoudre un système linéaire à deux inconnues $a$ et $b$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$, on donne $A(1 ; -2 ; 3)$, $B(3 ; 0 ; 1)$ et $C(0 ; 2 ; -1)$.
1. Calculer les coordonnées de $\overrightarrow{AB}$ et du milieu $I$ de $[AC]$.
2. Calculer la longueur $AB$.  
**Corrigé :**  
1. $\overrightarrow{AB}(3 - 1 ; 0 - (-2) ; 1 - 3) = (2 ; 2 ; -2)$.  
   $I\left(\dfrac{1 + 0}{2} ; \dfrac{-2 + 2}{2} ; \dfrac{3 - 1}{2}\right) = \left(\dfrac{1}{2} ; 0 ; 1\right)$.
2. $AB = \sqrt{2^{2} + 2^{2} + (-2)^{2}} = \sqrt{12} = 2\sqrt{3}$.

**Exercice 2 :** Les vecteurs $\vec{u}(1 ; 2 ; -1)$, $\vec{v}(0 ; 1 ; 3)$ et $\vec{w}(2 ; 5 ; 1)$ sont-ils coplanaires ?  
**Corrigé :** Cherchons $a, b \in \mathbb{R}$ tels que $\vec{w} = a\vec{u} + b\vec{v}$ :
$$\begin{cases} a = 2 \\ 2a + b = 5 \\ -a + 3b = 1 \end{cases}$$
Avec $a = 2$, la deuxième équation donne $4 + b = 5 \Rightarrow b = 1$.  
Vérification dans la troisième : $-2 + 3(1) = 1$. Le système a une solution $(a ; b) = (2 ; 1)$, donc $\vec{w} = 2\vec{u} + \vec{v}$ : les trois vecteurs sont coplanaires (ils ne forment pas une base).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Trois vecteurs de l'espace forment une base si et seulement si ils sont :  
A. Orthogonaux  
B. Non coplanaires  
C. Colinéaires  
D. Unitaires  
*Réponse correcte :* B — Toute famille de trois vecteurs non coplanaires constitue une base de l'espace.

**Question 2 :** Si $A(2 ; -1 ; 4)$ et $B(5 ; 3 ; 0)$, les coordonnées de $\overrightarrow{AB}$ sont :  
A. $(3 ; 4 ; -4)$  
B. $(-3 ; -4 ; 4)$  
C. $(7 ; 2 ; 4)$  
D. $(3 ; 2 ; -4)$  
*Réponse correcte :* A — $(5 - 2 ; 3 - (-1) ; 0 - 4) = (3 ; 4 ; -4)$.

**Question 3 :** Dans un repère orthonormé, la norme de $\vec{u}(1 ; -2 ; 2)$ vaut :  
A. $5$  
B. $9$  
C. $3$  
D. $\sqrt{5}$  
*Réponse correcte :* C — $\sqrt{1^{2} + (-2)^{2} + 2^{2}} = \sqrt{9} = 3$.

**Question 4 :** Le milieu $I$ de $[AB]$ avec $A(1 ; 3 ; -5)$ et $B(-3 ; 1 ; 7)$ a pour coordonnées :  
A. $(-1 ; 2 ; 1)$  
B. $(-2 ; 2 ; 1)$  
C. $(2 ; 1 ; -6)$  
D. $(-1 ; 2 ; 6)$  
*Réponse correcte :* A — $\left(\dfrac{1-3}{2} ; \dfrac{3+1}{2} ; \dfrac{-5+7}{2}\right) = (-1 ; 2 ; 1)$.

**Question 5 :** Les vecteurs $\vec{u}(2 ; -4 ; 6)$ et $\vec{v}(-1 ; 2 ; -3)$ sont :  
A. Orthogonaux  
B. Colinéaires  
C. Non coplanaires  
D. Égaux  
*Réponse correcte :* B — $\vec{u} = -2\vec{v}$.

**Question 6 :** Dans le repère $(A ; \overrightarrow{AB}, \overrightarrow{AD}, \overrightarrow{AE})$ d'un cube $ABCDEFGH$, les coordonnées de $G$ sont :  
A. $(1 ; 1 ; 0)$  
B. $(1 ; 0 ; 1)$  
C. $(1 ; 1 ; 1)$  
D. $(0 ; 1 ; 1)$  
*Réponse correcte :* C — $\overrightarrow{AG} = \overrightarrow{AB} + \overrightarrow{AD} + \overrightarrow{AE}$.

**Question 7 :** Si $\vec{w} = 3\vec{u} - 2\vec{v}$, alors les vecteurs $\vec{u}, \vec{v}, \vec{w}$ sont :  
A. Linéairement indépendants  
B. Coplanaires  
C. Une base de l'espace  
D. Deux à deux orthogonaux  
*Réponse correcte :* B — L'un est combinaison linéaire des deux autres.

**Question 8 :** La cote du point $M(4 ; -2 ; 7)$ est :  
A. $4$  
B. $-2$  
C. $7$  
D. $3$  
*Réponse correcte :* C — $x = 4$ (abscisse), $y = -2$ (ordonnée), $z = 7$ (cote).
