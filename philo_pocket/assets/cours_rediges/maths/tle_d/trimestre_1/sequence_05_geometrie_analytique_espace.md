# SÉQUENCE 5 : GÉOMÉTRIE ANALYTIQUE DE L'ESPACE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer le produit scalaire** dans un repère orthonormé de l'espace et caractériser l'orthogonalité.
2. **Déterminer une équation cartésienne d'un plan** (à l'aide d'un vecteur normal $\vec{n}$) et d'une **sphère**, ainsi que la **distance d'un point à un plan**.
3. **Établir des représentations paramétriques** d'une droite et d'un plan, et étudier les **positions relatives** de droites et de plans.

---

## I. Activité préparatoire
Dans un repère orthonormé de l'espace, on donne $A(1 ; 0 ; 2)$ et le vecteur $\vec{n}(2 ; -1 ; 3)$.
1. Exprimer la condition $\overrightarrow{AM} \cdot \vec{n} = 0$ pour un point $M(x ; y ; z)$.
2. Quelle figure géométrique décrit l'ensemble des points $M$ vérifiant cette équation ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Produit scalaire, plan et distance d'un point à un plan
Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$ :
- **Produit scalaire :** $\vec{u}(x ; y ; z) \cdot \vec{v}(x' ; y' ; z') = xx' + yy' + zz'$, et $\|\vec{u}\| = \sqrt{x^{2} + y^{2} + z^{2}}$.
- **Équation cartésienne d'un plan :** Tout plan $(P)$ de vecteur normal $\vec{n}(a ; b ; c) \neq \vec{0}$ a une équation de la forme :
  $$ax + by + cz + d = 0$$
- **Distance d'un point $A(x_A ; y_A ; z_A)$ au plan $(P) : ax + by + cz + d = 0$ :**
  $$d(A, (P)) = \dfrac{|ax_A + by_A + cz_A + d|}{\sqrt{a^{2} + b^{2} + c^{2}}}$$

### B. Représentations paramétriques et Sphère
- **Droite $(D)$ passant par $A(x_A ; y_A ; z_A)$ de vecteur directeur $\vec{u}(\alpha ; \beta ; \gamma)$ :**
  $$\begin{cases} x = x_A + \alpha t \\ y = y_A + \beta t \\ z = z_A + \gamma t \end{cases} \quad (t \in \mathbb{R})$$
- **Plan $(P)$ passant par $A$ et dirigé par $\vec{u}, \vec{v}$ non colinéaires :** $\overrightarrow{AM} = t\vec{u} + s\vec{v}$ ($t, s \in \mathbb{R}$).
- **Sphère $\mathcal{S}(\Omega(x_0 ; y_0 ; z_0), R)$ :** $(x - x_0)^{2} + (y - y_0)^{2} + (z - z_0)^{2} = R^{2}$ (ou $\overrightarrow{MA} \cdot \overrightarrow{MB} = 0$ pour la sphère de diamètre $[AB]$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Plan, distance et intersection droite-plan
On donne le plan $(P) : 2x - y + 2z - 5 = 0$ et la droite $(D)$ passant par $A(1 ; 2 ; 0)$ dirigée par $\vec{u}(1 ; 1 ; -1)$.
1. Calculer la distance du point $B(3 ; -1 ; 2)$ au plan $(P)$.
2. Déterminer les coordonnées du point d'intersection $I$ de $(D)$ et $(P)$.

**Corrigé :**
1. $d(B, (P)) = \dfrac{|2(3) - (-1) + 2(2) - 5|}{\sqrt{2^{2} + (-1)^{2} + 2^{2}}} = \dfrac{|6 + 1 + 4 - 5|}{\sqrt{9}} = \dfrac{6}{3} = 2$.
2. Représentation paramétrique de $(D)$ : $x = 1 + t$, $y = 2 + t$, $z = -t$ ($t \in \mathbb{R}$).
   On injecte dans $(P)$ : $2(1 + t) - (2 + t) + 2(-t) - 5 = 0 \Leftrightarrow 2 + 2t - 2 - t - 2t - 5 = 0 \Leftrightarrow -t - 5 = 0 \Leftrightarrow t = -5$.
   D'où $I(-4 ; -3 ; 5)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un vecteur normal au plan $(P) : 3x - 2y + z - 4 = 0$ est :  
A. $\vec{n}(3 ; 2 ; 1)$  
B. $\vec{n}(3 ; -2 ; 1)$  
C. $\vec{n}(3 ; -2 ; -4)$  
D. $\vec{n}(-2 ; 1 ; -4)$  
*Réponse correcte :* B — *Explication :* Les coefficients de $x, y, z$ donnent les coordonnées d'un vecteur normal.

**Question 2 :** L'équation $x^{2} + y^{2} + z^{2} - 2x + 4y - 4 = 0$ est celle d'une sphère de centre et rayon :  
A. $\Omega(1 ; -2 ; 0)$, $R = 3$  
B. $\Omega(-1 ; 2 ; 0)$, $R = 3$  
C. $\Omega(1 ; -2 ; 0)$, $R = 9$  
D. $\Omega(2 ; -4 ; 0)$, $R = 2$  
*Réponse correcte :* A — *Explication :* $(x - 1)^{2} + (y + 2)^{2} + z^{2} = 1 + 4 + 4 = 9 = 3^{2}$.
