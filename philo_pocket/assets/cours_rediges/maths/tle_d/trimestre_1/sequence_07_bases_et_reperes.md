# SÉQUENCE 7 : BASES ET REPÈRES (ORIENTATION, DÉTERMINANT, ANGLES ORIENTÉS, COCYCLICITÉ)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Distinguer une base et un repère orthonormé direct (b.o.n.d.)** du plan et de l'espace (règle du bonhomme d'Ampère / main droite).
2. **Calculer le déterminant de deux vecteurs** dans une b.o.n.d. et l'utiliser pour la colinéarité, le sinus d'un angle orienté et l'aire d'un triangle.
3. **Manipuler les angles orientés** (mesure principale dans $]-\pi ; \pi]$, relation de Chasles) et **caractériser la cocyclicité de $4$ points**.

---

## I. Activité préparatoire
Dans une b.o.n.d. $(\vec{i}, \vec{j})$, on donne $\vec{u}(3 ; 1)$ et $\vec{v}(-1 ; 3)$.
1. Calculer $\vec{u} \cdot \vec{v}$ et $\det(\vec{u}, \vec{v}) = xy' - yx'$.
2. Comparer $\det(\vec{u}, \vec{v})$ à $\|\vec{u}\| \cdot \|\vec{v}\|$. Quelle est la mesure principale de $(\vec{u}, \vec{v})$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Orientation et déterminant dans une b.o.n.d.
- **Plan orienté :** le sens direct est le sens trigonométrique (inverse des aiguilles d'une montre). Une base $(\vec{i}, \vec{j})$ est **orthonormée directe (b.o.n.d.)** si $\|\vec{i}\| = \|\vec{j}\| = 1$, $\vec{i} \perp \vec{j}$ et $(\vec{i}, \vec{j}) = \dfrac{\pi}{2}\;[2\pi]$.
- **Espace orienté :** $(\vec{i}, \vec{j}, \vec{k})$ est directe selon la règle de la main droite (ou du tire-bouchon).
- **Déterminant dans une b.o.n.d. :** Pour $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ :
  $$\det(\vec{u}, \vec{v}) = \begin{vmatrix} x & x' \\ y & y' \end{vmatrix} = xy' - yx' = \|\vec{u}\|\,\|\vec{v}\|\,\sin(\vec{u}, \vec{v})$$
  - $\vec{u}$ et $\vec{v}$ sont colinéaires $\Leftrightarrow \det(\vec{u}, \vec{v}) = 0$.
  - Aire du triangle $ABC$ : $\mathcal{A} = \dfrac{1}{2}\left|\det(\overrightarrow{AB}, \overrightarrow{AC})\right|$.

### B. Angles orientés et Cocyclicité
- **Mesure principale :** l'unique mesure $\alpha \in ]-\pi ; \pi]$ d'un angle orienté.
- **Relation de Chasles :** $(\vec{u}, \vec{v}) + (\vec{v}, \vec{w}) = (\vec{u}, \vec{w})\;[2\pi]$.
- **Cocyclicité :** Quatre points distincts $A, B, C, D$ (non alignés) sont **cocycliques** si et seulement si :
  $$(\overrightarrow{CA}, \overrightarrow{CB}) \equiv (\overrightarrow{DA}, \overrightarrow{DB})\;[\pi]$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Déterminant, cosinus, sinus et cocyclicité
Dans une b.o.n.d., on donne $\vec{u}(1 ; \sqrt{3})$ et $\vec{v}(\sqrt{3} ; 1)$.
1. Calculer $\vec{u} \cdot \vec{v}$ et $\det(\vec{u}, \vec{v})$.
2. En déduire $\cos(\vec{u}, \vec{v})$, $\sin(\vec{u}, \vec{v})$ et la mesure principale de $(\vec{u}, \vec{v})$.

**Corrigé :**
1. $\|\vec{u}\| = \sqrt{1 + 3} = 2$ et $\|\vec{v}\| = \sqrt{3 + 1} = 2$.
   $\vec{u} \cdot \vec{v} = \sqrt{3} + \sqrt{3} = 2\sqrt{3}$ et $\det(\vec{u}, \vec{v}) = 1(1) - \sqrt{3}(\sqrt{3}) = 1 - 3 = -2$.
2. $\cos(\vec{u}, \vec{v}) = \dfrac{\vec{u} \cdot \vec{v}}{\|\vec{u}\|\,\|\vec{v}\|} = \dfrac{2\sqrt{3}}{4} = \dfrac{\sqrt{3}}{2}$, et $\sin(\vec{u}, \vec{v}) = \dfrac{\det(\vec{u}, \vec{v})}{\|\vec{u}\|\,\|\vec{v}\|} = \dfrac{-2}{4} = -\dfrac{1}{2}$.
   La mesure principale de $(\vec{u}, \vec{v})$ est donc **$-\dfrac{\pi}{6}$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La mesure principale de $\dfrac{17\pi}{4}$ est :  
A. $\dfrac{\pi}{4}$  
B. $-\dfrac{\pi}{4}$  
C. $\dfrac{3\pi}{4}$  
D. $\dfrac{5\pi}{4}$  
*Réponse correcte :* A — *Explication :* $\dfrac{17\pi}{4} = 4\pi + \dfrac{\pi}{4} = 2(2\pi) + \dfrac{\pi}{4}$, et $\dfrac{\pi}{4} \in ]-\pi ; \pi]$.

**Question 2 :** Si $\vec{u}(2 ; 3)$ et $\vec{v}(4 ; -1)$, alors $\det(\vec{u}, \vec{v})$ vaut :  
A. $5$  
B. $-14$  
C. $10$  
D. $-10$  
*Réponse correcte :* B — *Explication :* $2(-1) - 3(4) = -2 - 12 = -14$.
