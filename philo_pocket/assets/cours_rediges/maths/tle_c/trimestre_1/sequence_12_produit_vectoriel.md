# SÉQUENCE 12 : PRODUIT VECTORIEL

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir et calculer le produit vectoriel $\vec{u} \wedge \vec{v}$** dans une base orthonormée directe de l'espace.
2. **Appliquer le produit vectoriel** : vecteur normal à un plan, aire d'un triangle/parallélogramme, distance d'un point à une droite, et **volume d'un tétraèdre** via le produit mixte $\dfrac{1}{6}|(\overrightarrow{AB} \wedge \overrightarrow{AC}) \cdot \overrightarrow{AD}|$.

---

## I. Activité préparatoire
Dans une b.o.n.d. $(\vec{i}, \vec{j}, \vec{k})$, calculer $\vec{u} \wedge \vec{v}$ et $(\vec{u} \wedge \vec{v}) \cdot \vec{w}$ pour $\vec{u}(1 ; 0 ; 0)$, $\vec{v}(0 ; 2 ; 0)$ et $\vec{w}(0 ; 0 ; 3)$.
Comparer le résultat au volume du parallélépipède construit sur $\vec{u}, \vec{v}, \vec{w}$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Expression analytique dans une b.o.n.d. :** $\vec{u}(x ; y ; z) \wedge \vec{v}(x' ; y' ; z') = (yz' - zy'\,;\; zx' - xz'\,;\; xy' - yx')$.
- **Propriétés :** Antisymétrie ($\vec{v} \wedge \vec{u} = -\vec{u} \wedge \vec{v}$), bilinéarité, $\vec{u} \wedge \vec{v} = \vec{0} \Leftrightarrow \vec{u}, \vec{v}$ colinéaires, $\|\vec{u} \wedge \vec{v}\| = \|\vec{u}\|\,\|\vec{v}\|\,\sin(\vec{u}, \vec{v})$.
- **Applications :**
  - Vecteur normal au plan $(ABC)$ : $\vec{n} = \overrightarrow{AB} \wedge \overrightarrow{AC}$.
  - Aire du triangle $ABC$ : $\mathcal{A}_{ABC} = \dfrac{1}{2}\|\overrightarrow{AB} \wedge \overrightarrow{AC}\|$.
  - Distance de $M$ à la droite $(A, \vec{u})$ : $d(M, (D)) = \dfrac{\|\overrightarrow{AM} \wedge \vec{u}\|}{\|\vec{u}\|}$.
  - **Volume du tétraèdre $ABCD$ :** $V = \dfrac{1}{6}\left|(\overrightarrow{AB} \wedge \overrightarrow{AC}) \cdot \overrightarrow{AD}\right|$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Tétraèdre, aire et volume
On donne $A(1 ; 0 ; 1)$, $B(2 ; 1 ; 0)$, $C(0 ; 2 ; 1)$ et $D(1 ; 1 ; 4)$ dans un repère orthonormé direct.
1. Calculer $\overrightarrow{AB} \wedge \overrightarrow{AC}$ et l'aire du triangle $ABC$.
2. Calculer le volume du tétraèdre $ABCD$ et en déduire la hauteur issue de $D$.

**Corrigé :**
1. $\overrightarrow{AB}(1 ; 1 ; -1)$ et $\overrightarrow{AC}(-1 ; 2 ; 0)$.
   $$\overrightarrow{AB} \wedge \overrightarrow{AC} = \begin{pmatrix} 1(0) - (-1)(2) \\ (-1)(-1) - 1(0) \\ 1(2) - 1(-1) \end{pmatrix} = \begin{pmatrix} 2 \\ 1 \\ 3 \end{pmatrix}$$
   $\mathcal{A}_{ABC} = \dfrac{1}{2}\sqrt{2^{2} + 1^{2} + 3^{2}} = \dfrac{\sqrt{14}}{2}$.
2. $\overrightarrow{AD}(0 ; 1 ; 3)$, donc $(\overrightarrow{AB} \wedge \overrightarrow{AC}) \cdot \overrightarrow{AD} = 2(0) + 1(1) + 3(3) = 10$.
   Volume : $V = \dfrac{1}{6}|10| = \dfrac{5}{3}\text{ u.v.}$
   Comme $V = \dfrac{1}{3}\mathcal{A}_{ABC} \times h$, on obtient $h = \dfrac{3V}{\mathcal{A}_{ABC}} = \dfrac{5}{\sqrt{14}/2} = \dfrac{10}{\sqrt{14}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quatre points $A, B, C, D$ sont coplanaires si et seulement si $(\overrightarrow{AB} \wedge \overrightarrow{AC}) \cdot \overrightarrow{AD}$ vaut :  
A. $1$  
B. $0$  
C. $-1$  
D. $\dfrac{1}{6}$  
*Réponse correcte :* B — *Explication :* Le volume du tétraèdre $ABCD$ est nul si et seulement si les $4$ points sont coplanaires.

**Question 2 :** Si $\vec{u} \wedge \vec{v} = \vec{0}$ et $\vec{u} \neq \vec{0}$, alors $\vec{u}$ et $\vec{v}$ sont :  
A. Orthogonaux  
B. Colinéaires  
C. Unitaires  
D. Coplanaires mais non colinéaires  
*Réponse correcte :* B — *Explication :* Caractérisation vectorielle de la colinéarité.
