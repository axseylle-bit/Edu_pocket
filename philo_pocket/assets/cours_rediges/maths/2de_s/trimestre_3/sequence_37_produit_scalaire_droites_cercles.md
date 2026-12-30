# SÉQUENCE 37 : PRODUIT SCALAIRE — ÉQUATIONS DE DROITES ET DE CERCLES

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir un vecteur normal** $\vec{n}(a ; b)$ à une droite $(d)$ d'équation cartésienne $ax + by + c = 0$.
2. **Déterminer l'équation d'une droite** passant par un point $A$ et normale à $\vec{n}$ (via $\overrightarrow{AM} \cdot \vec{n} = 0$).
3. **Calculer la distance d'un point à une droite** et déterminer l'équation d'un cercle.

---

## I. Activité préparatoire
Soit $(d)$ la droite d'équation $2x + 3y - 5 = 0$.
1. Donner un vecteur directeur $\vec{u}$ de $(d)$, puis vérifier que $\vec{n}(2 ; 3)$ vérifie $\vec{u} \cdot \vec{n} = 0$.
2. Que représente $\vec{n}$ pour la droite $(d)$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Vecteur normal à une droite
- Un **vecteur normal** $\vec{n}$ à une droite $(d)$ est un vecteur non nul orthogonal à tout vecteur directeur de $(d)$.
- En repère orthonormé, si $(d) : ax + by + c = 0$ ($(a ; b) \neq (0 ; 0)$), alors :
  - $\vec{n}(a ; b)$ est un **vecteur normal** à $(d)$ ;
  - $\vec{u}(-b ; a)$ est un **vecteur directeur** de $(d)$.
- **Équation de droite par vecteur normal :** $(d)$ passant par $A(x_A ; y_A)$ et de vecteur normal $\vec{n}(a ; b)$ est l'ensemble des points $M(x ; y)$ tels que :
  $$\overrightarrow{AM} \cdot \vec{n} = 0 \iff a(x - x_A) + b(y - y_A) = 0$$

### B. Distance d'un point à une droite
En repère orthonormé, la distance du point $A(x_A ; y_A)$ à la droite $(d) : ax + by + c = 0$ est :
$$d(A, (d)) = \dfrac{|ax_A + by_A + c|}{\sqrt{a^{2} + b^{2}}}$$

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Droite perpendiculaire et distance
Soit $(d)$ la droite d'équation $3x - 4y + 2 = 0$ et $A(2 ; -1)$.
1. Déterminer une équation de la droite $(\Delta)$ passant par $A$ et perpendiculaire à $(d)$.
2. Calculer la distance $d(A, (d))$.

---

## Corrigés détaillés

### Exercice 1
1. $\vec{n}(3 ; -4)$ est normal à $(d)$, donc directeur de $(\Delta)$. Ainsi $\vec{n}'(4 ; 3)$ est normal à $(\Delta)$.  
   $M(x ; y) \in (\Delta) \Leftrightarrow 4(x - 2) + 3(y + 1) = 0 \Leftrightarrow 4x + 3y - 5 = 0$.
2. $d(A, (d)) = \dfrac{|3(2) - 4(-1) + 2|}{\sqrt{3^{2} + (-4)^{2}}} = \dfrac{|6 + 4 + 2|}{\sqrt{25}} = \dfrac{12}{5} = 2{,}4$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un vecteur normal à la droite $(d) : 5x - 2y + 7 = 0$ est :  
A. $(2 ; 5)$  
B. $(5 ; -2)$  
C. $(-2 ; 5)$  
D. $(5 ; 2)$  
*Réponse correcte :* B — Coefficients $(a ; b)$ de $ax + by + c = 0$.

**Question 2 :** Deux droites de vecteurs normaux $\vec{n}_1$ et $\vec{n}_2$ sont perpendiculaires si et seulement si :  
A. $\det(\vec{n}_1, \vec{n}_2) = 0$  
B. $\vec{n}_1 \cdot \vec{n}_2 = 0$  
C. $\vec{n}_1 = \vec{n}_2$  
D. $\vec{n}_1 + \vec{n}_2 = \vec{0}$  
*Réponse correcte :* B — Orthogonalité des vecteurs normaux.

**Question 3 :** La distance de $O(0 ; 0)$ à la droite $3x + 4y - 10 = 0$ vaut :  
A. $10$  
B. $2$  
C. $5$  
D. $\dfrac{10}{7}$  
*Réponse correcte :* B — $\dfrac{|-10|}{\sqrt{9 + 16}} = \dfrac{10}{5} = 2$.

**Question 4 :** Une équation de la droite passant par $A(1 ; 2)$ et de vecteur normal $\vec{n}(1 ; -1)$ est :  
A. $x - y + 1 = 0$  
B. $x + y - 3 = 0$  
C. $x - y - 1 = 0$  
D. $-x + y + 1 = 0$  
*Réponse correcte :* A — $1(x - 1) - 1(y - 2) = x - y + 1 = 0$.

**Question 5 :** Si $\vec{n}(a ; b)$ est normal à $(d)$, alors un vecteur directeur de $(d)$ est :  
A. $(a ; b)$  
B. $(-b ; a)$  
C. $(b ; a)$  
D. $(-a ; b)$  
*Réponse correcte :* B — $a(-b) + b(a) = 0$.

**Question 6 :** La médiatrice de $[AB]$ passant par $I$ admet pour vecteur normal :  
A. $\overrightarrow{OI}$  
B. $\overrightarrow{AB}$  
C. $\overrightarrow{IA}$ uniquement  
D. $(1 ; 1)$  
*Réponse correcte :* B — La médiatrice est orthogonale à $(AB)$.

**Question 7 :** Deux droites $ax + by + c = 0$ et $a'x + b'y + c' = 0$ sont parallèles si et seulement si :  
A. $aa' + bb' = 0$  
B. $ab' - a'b = 0$  
C. $c = c'$  
D. $a = b'$  
*Réponse correcte :* B — Leurs vecteurs normaux sont colinéaires.

**Question 8 :** La formule de distance $d(A, (d))$ nécessite un repère :  
A. Quelconque  
B. Orthonormé  
C. Oblique  
D. Non orienté uniquement  
*Réponse correcte :* B — Repose sur la norme et le produit scalaire.
