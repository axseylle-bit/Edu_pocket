# SÉQUENCE 28 : GÉOMÉTRIE ANALYTIQUE DE L'ESPACE (PARTIE B : DISTANCE ET SPHÈRE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le produit scalaire dans l'espace** dans un repère orthonormé et démontrer l'orthogonalité.
2. **Calculer la distance d'un point à un plan**.
3. **Déterminer l'équation cartésienne d'une sphère** et étudier l'intersection d'une sphère et d'un plan.

---

## I. Activité préparatoire
Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$, soit $\Omega(1 ; -2 ; 3)$ et $R = 5$.
1. Traduire par une égalité sur $x, y, z$ le fait qu'un point $M(x ; y ; z)$ appartienne à la sphère $\mathscr{S}$ de centre $\Omega$ et de rayon $R$.
2. Développer l'équation obtenue sous la forme $x^{2} + y^{2} + z^{2} + ax + by + cz + d = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Produit scalaire dans l'espace
Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$, pour $\vec{u}(x ; y ; z)$ et $\vec{v}(x' ; y' ; z')$ :
$$\vec{u} \cdot \vec{v} = xx' + yy' + zz' \quad \text{et} \quad \vec{u} \perp \vec{v} \Leftrightarrow xx' + yy' + zz' = 0$$

### 2. Distance d'un point à un plan
Soit $(P)$ le plan d'équation $ax + by + cz + d = 0$ et $A(x_A ; y_A ; z_A)$ un point de l'espace.  
La distance du point $A$ au plan $(P)$, notée $d(A ; (P))$, est égale à $AH$ (où $H$ est le projeté orthogonal de $A$ sur $(P)$) :
$$d(A ; (P)) = \dfrac{|ax_A + by_A + cz_A + d|}{\sqrt{a^{2} + b^{2} + c^{2}}}$$

### 3. Équation d'une sphère et position par rapport à un plan
- **Sphère $\mathscr{S}(\Omega ; R)$ :** $(x - x_\Omega)^{2} + (y - y_\Omega)^{2} + (z - z_\Omega)^{2} = R^{2}$.
- **Intersection d'une sphère $\mathscr{S}(\Omega ; R)$ et d'un plan $(P)$ :** Soit $\delta = d(\Omega ; (P))$.
  - Si $\delta > R$ : intersection **vide**.
  - Si $\delta = R$ : $(P)$ est **tangent** à $\mathscr{S}$ en un unique point $H$.
  - Si $\delta < R$ : l'intersection est un **cercle** de centre $H$ et de rayon $r = \sqrt{R^{2} - \delta^{2}}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer le centre et le rayon de la sphère d'équation $x^{2} + y^{2} + z^{2} - 4x + 2y - 6z + 5 = 0$.  
**Corrigé :** On met sous forme canonique :
$$(x - 2)^{2} - 4 + (y + 1)^{2} - 1 + (z - 3)^{2} - 9 + 5 = 0$$
$$(x - 2)^{2} + (y + 1)^{2} + (z - 3)^{2} = 9 = 3^{2}$$
C'est la sphère de centre $\Omega(2 ; -1 ; 3)$ et de rayon $R = 3$.

**Exercice 2 :** Calculer la distance de $\Omega(2 ; -1 ; 3)$ au plan $(P) : 2x - y + 2z - 2 = 0$ et en déduire la nature de $(P) \cap \mathscr{S}(\Omega ; 3)$.  
**Corrigé :**  
$$d(\Omega ; (P)) = \dfrac{|2(2) - (-1) + 2(3) - 2|}{\sqrt{2^{2} + (-1)^{2} + 2^{2}}} = \dfrac{|4 + 1 + 6 - 2|}{\sqrt{9}} = \dfrac{9}{3} = 3$$
Comme $d(\Omega ; (P)) = R = 3$, le plan $(P)$ est **tangent** à la sphère $\mathscr{S}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un repère orthonormé, $\vec{u}(2 ; -1 ; 3) \cdot \vec{v}(1 ; 5 ; 1)$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. $10$  
*Réponse correcte :* A — $2(1) + (-1)(5) + 3(1) = 2 - 5 + 3 = 0$.

**Question 2 :** La sphère de centre $\Omega(1 ; 0 ; -2)$ et de rayon $4$ a pour équation :  
A. $(x - 1)^{2} + y^{2} + (z + 2)^{2} = 4$  
B. $(x - 1)^{2} + y^{2} + (z + 2)^{2} = 16$  
C. $(x + 1)^{2} + y^{2} + (z - 2)^{2} = 16$  
D. $x^{2} + y^{2} + z^{2} = 16$  
*Réponse correcte :* B — $\Omega M^{2} = R^{2} = 4^{2} = 16$.

**Question 3 :** La distance du point $O(0 ; 0 ; 0)$ au plan $2x + 2y + z - 9 = 0$ vaut :  
A. $9$  
B. $3$  
C. $\dfrac{9}{5}$  
D. $1$  
*Réponse correcte :* B — $\dfrac{|-9|}{\sqrt{4 + 4 + 1}} = \dfrac{9}{3} = 3$.

**Question 4 :** Si la distance du centre d'une sphère de rayon $5$ à un plan $(P)$ vaut $3$, alors $(P) \cap \mathscr{S}$ est :  
A. Vide  
B. Un point  
C. Un cercle de rayon $4$  
D. Un cercle de rayon $2$  
*Réponse correcte :* C — $r = \sqrt{5^{2} - 3^{2}} = \sqrt{16} = 4$.

**Question 5 :** L'ensemble des points vérifiant $x^{2} + y^{2} + z^{2} = -4$ est :  
A. Une sphère de rayon $2$  
B. Un point  
C. L'ensemble vide $\emptyset$  
D. Un plan  
*Réponse correcte :* C — Une somme de carrés ne peut pas être strictement négative.

**Question 6 :** Une sphère $\mathscr{S}$ de diamètre $[AB]$ est l'ensemble des points $M$ tels que :  
A. $\overrightarrow{MA} \cdot \overrightarrow{MB} = 0$  
B. $MA = MB$  
C. $\overrightarrow{MA} = \overrightarrow{MB}$  
D. $MA + MB = AB$  
*Réponse correcte :* A — Caractérisation orthogonale de la sphère de diamètre $[AB]$.

**Question 7 :** Si $d(\Omega ; (P)) > R$, le plan $(P)$ et la sphère $\mathscr{S}(\Omega ; R)$ :  
A. Sont tangents  
B. Se coupent selon un cercle  
C. N'ont aucun point commun  
D. Sont confondus  
*Réponse correcte :* C — Le plan est strictement extérieur à la sphère.

**Question 8 :** Quel est le centre de la sphère $(x + 3)^{2} + (y - 5)^{2} + z^{2} = 7$ ?  
A. $(3 ; -5 ; 0)$  
B. $(-3 ; 5 ; 0)$  
C. $(-3 ; 5 ; 7)$  
D. $(3 ; 5 ; 0)$  
*Réponse correcte :* B — $(x - (-3))^{2} + (y - 5)^{2} + (z - 0)^{2} = 7$.
