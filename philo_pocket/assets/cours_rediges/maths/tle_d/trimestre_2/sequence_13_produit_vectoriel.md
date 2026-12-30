# SÉQUENCE 13 : PRODUIT VECTORIEL (DÉFINITION ET APPLICATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer le produit vectoriel $\vec{u} \wedge \vec{v}$** de deux vecteurs dans une base orthonormée directe de l'espace.
2. **Appliquer le produit vectoriel** pour obtenir un vecteur normal à un plan, caractériser la colinéarité ($\vec{u} \wedge \vec{v} = \vec{0}$), calculer l'aire d'un triangle/parallélogramme et la distance d'un point à une droite.

---

## I. Activité préparatoire
Dans une base orthonormée directe $(\vec{i}, \vec{j}, \vec{k})$ de l'espace, on pose $\vec{u}(1 ; 2 ; 0)$ et $\vec{v}(0 ; 1 ; 3)$.
1. Trouver un vecteur $\vec{w}(a ; b ; c)$ non nul orthogonal à la fois à $\vec{u}$ et à $\vec{v}$ ($\vec{w} \cdot \vec{u} = 0$ et $\vec{w} \cdot \vec{v} = 0$).
2. Vérifier que $\vec{w} = (6 ; -3 ; 1)$ convient.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et expression analytique
Soient $\vec{u}$ et $\vec{v}$ deux vecteurs de l'espace orienté :
- Si $\vec{u}$ et $\vec{v}$ sont colinéaires, $\vec{u} \wedge \vec{v} = \vec{0}$.
- Sinon, $\vec{u} \wedge \vec{v}$ est l'unique vecteur tel que :
  1. $\vec{u} \wedge \vec{v}$ est orthogonal à $\vec{u}$ et à $\vec{v}$ ;
  2. la base $(\vec{u}, \vec{v}, \vec{u} \wedge \vec{v})$ est **directe** ;
  3. $\|\vec{u} \wedge \vec{v}\| = \|\vec{u}\| \cdot \|\vec{v}\| \cdot \sin(\vec{u}, \vec{v})$.
- **Expression analytique dans une b.o.n.d. $(\vec{i}, \vec{j}, \vec{k})$ :** Pour $\vec{u}(x ; y ; z)$ et $\vec{v}(x' ; y' ; z')$ :
  $$\vec{u} \wedge \vec{v} = \begin{pmatrix} yz' - zy' \\ zx' - xz' \\ xy' - yx' \end{pmatrix}$$
- **Antisymétrie :** $\vec{v} \wedge \vec{u} = -(\vec{u} \wedge \vec{v})$.

### B. Applications géométriques
- **Colinéarité :** $\vec{u}$ et $\vec{v}$ sont colinéaires $\Leftrightarrow \vec{u} \wedge \vec{v} = \vec{0}$.
- **Vecteur normal à un plan $(ABC)$ :** $\vec{n} = \overrightarrow{AB} \wedge \overrightarrow{AC}$.
- **Aire d'un triangle $ABC$ :** $\mathcal{A}_{ABC} = \dfrac{1}{2}\|\overrightarrow{AB} \wedge \overrightarrow{AC}\|$.
- **Distance d'un point $M$ à la droite $(D)$ passant par $A$ de vecteur directeur $\vec{u}$ :**
  $$d(M, (D)) = \dfrac{\|\overrightarrow{AM} \wedge \vec{u}\|}{\|\vec{u}\|}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Plan $(ABC)$ et aire du triangle
Dans une b.o.n.d., on donne $A(1 ; 0 ; 0)$, $B(0 ; 2 ; 0)$ et $C(0 ; 0 ; 3)$.
1. Calculer $\overrightarrow{AB} \wedge \overrightarrow{AC}$ et en déduire une équation cartésienne du plan $(ABC)$.
2. Calculer l'aire du triangle $ABC$.

**Corrigé :**
1. $\overrightarrow{AB}(-1 ; 2 ; 0)$ et $\overrightarrow{AC}(-1 ; 0 ; 3)$.
   $$\overrightarrow{AB} \wedge \overrightarrow{AC} = \begin{pmatrix} 2(3) - 0(0) \\ 0(-1) - (-1)(3) \\ (-1)(0) - 2(-1) \end{pmatrix} = \begin{pmatrix} 6 \\ 3 \\ 2 \end{pmatrix}$$
   Ce vecteur est normal à $(ABC)$, donc $(ABC) : 6x + 3y + 2z + d = 0$.
   Comme $A(1 ; 0 ; 0) \in (ABC)$, $6(1) + d = 0 \Rightarrow d = -6$. D'où $(ABC) : 6x + 3y + 2z - 6 = 0$.
2. $\mathcal{A}_{ABC} = \dfrac{1}{2}\|\overrightarrow{AB} \wedge \overrightarrow{AC}\| = \dfrac{1}{2}\sqrt{6^{2} + 3^{2} + 2^{2}} = \dfrac{1}{2}\sqrt{49} = \dfrac{7}{2} = 3{,}5\text{ u.a.}$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans une b.o.n.d. $(\vec{i}, \vec{j}, \vec{k})$, que vaut $\vec{j} \wedge \vec{i}$ ?  
A. $\vec{k}$  
B. $-\vec{k}$  
C. $\vec{0}$  
D. $\vec{i}$  
*Réponse correcte :* B — *Explication :* $\vec{i} \wedge \vec{j} = \vec{k}$, et le produit vectoriel est antisymétrique : $\vec{j} \wedge \vec{i} = -\vec{k}$.

**Question 2 :** L'aire du parallélogramme construit sur $\overrightarrow{AB}$ et $\overrightarrow{AC}$ est :  
A. $\|\overrightarrow{AB} \wedge \overrightarrow{AC}\|$  
B. $\dfrac{1}{2}\|\overrightarrow{AB} \wedge \overrightarrow{AC}\|$  
C. $\overrightarrow{AB} \cdot \overrightarrow{AC}$  
D. $\|\overrightarrow{AB}\| + \|\overrightarrow{AC}\|$  
*Réponse correcte :* A — *Explication :* C'est le double de l'aire du triangle $ABC$.
