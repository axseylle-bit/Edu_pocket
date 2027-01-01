# SÉQUENCE 42 : CONIQUES (PARTIE A : FOYER, DIRECTRICE, CONSTRUCTION POINT PAR POINT)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir une conique par foyer $F$, directrice $(D)$ et excentricité $e > 0$** : $\dfrac{MF}{d(M, (D))} = e$.
2. **Distinguer la nature de la conique** selon $e$ : parabole ($e = 1$), ellipse ($0 < e < 1$), hyperbole ($e > 1$).
3. **Réaliser la construction géométrique point par point** d'une conique (notamment par intersection de cercles et droites parallèles à $(D)$).

---

## I. Activité préparatoire
Soit $F$ un point, $(D)$ une droite ne passant pas par $F$, $K$ le projeté orthogonal de $F$ sur $(D)$ ($FK = p > 0$), et $e > 0$.
1. On cherche les points $M$ de l'axe focal $(FK)$ tels que $MF = e\,MK$. Combien y en a-t-il si $e = 1$ ? Si $e \neq 1$ ?
2. Ces points sont les **sommets** de la conique sur l'axe focal.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition monofocale d'une conique
Soit $F$ un point (le **foyer**), $(D)$ une droite ne contenant pas $F$ (la **directrice**) et $e > 0$ (l'**excentricité**).
La **conique** $\mathcal{C}$ de foyer $F$, de directrice $(D)$ et d'excentricité $e$ est l'ensemble des points $M$ du plan tels que :
$$\dfrac{MF}{d(M, (D))} = e \qquad \text{(soit } MF = e\,MH,\; H \text{ projeté orthogonal de } M \text{ sur } (D)\text{)}$$
- **Si $e = 1$ :** $\mathcal{C}$ est une **parabole** (un seul sommet $S$, milieu de $[FK]$).
- **Si $0 < e < 1$ :** $\mathcal{C}$ est une **ellipse** (deux sommets $A, A'$ sur $(FK)$ : $A = \text{bar}\{(F,1),(K,e)\}$ et $A' = \text{bar}\{(F,1),(K,-e)\}$).
- **Si $e > 1$ :** $\mathcal{C}$ est une **hyperbole** (deux sommets $A, A'$ sur $(FK)$).

### B. Construction géométrique point par point
Pour un réel $d > 0$ donné :
1. Tracer la droite $(\Delta_d)$ parallèle à $(D)$ située à la distance $d$ de $(D)$ (du côté de $F$ pour la parabole et l'ellipse, des deux côtés possibles pour l'hyperbole).
2. Tout point $M \in \mathcal{C} \cap (\Delta_d)$ vérifie $MF = e \cdot d$ : on trace donc le **cercle de centre $F$ et de rayon $R = e \cdot d$**.
3. Les intersections du cercle et de $(\Delta_d)$ donnent $0$, $1$ ou $2$ points de la conique $\mathcal{C}$ (symétriques par rapport à l'axe focal $(FK)$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Sommets et construction d'une ellipse ($e = \dfrac{1}{2}$)
Soit $FK = 6\text{ cm}$ et $e = \dfrac{1}{2}$.
1. Déterminer la position des deux sommets $A$ et $A'$ sur $(FK)$ et le centre $O$ milieu de $[AA']$.
2. Pour $d = 6\text{ cm}$ (du côté de $F$), quel est le rayon du cercle centré en $F$ coupant $(\Delta_6)$ ?

**Corrigé :**
1. Sur l'axe $(KF)$ orienté de $K$ ($x_K = 0$) vers $F$ ($x_F = 6$) :
   - $A = \text{bar}\{(F, 1), (K, \dfrac{1}{2})\} \Rightarrow x_A = \dfrac{6 + 0}{1 + \dfrac{1}{2}} = 4\text{ cm}$ (soit $FA = 2\text{ cm}$ et $AK = 4\text{ cm}$).
   - $A' = \text{bar}\{(F, 1), (K, -\dfrac{1}{2})\} \Rightarrow x_{A'} = \dfrac{6 - 0}{1 - \dfrac{1}{2}} = 12\text{ cm}$ (soit $FA' = 6\text{ cm}$ et $A'K = 12\text{ cm}$).
   - Le centre $O$ (milieu de $[AA']$) est à $x_O = \dfrac{4 + 12}{2} = 8\text{ cm}$ (grand axe $2a = AA' = 8\text{ cm} \Rightarrow a = 4\text{ cm}$).
2. Pour $d = 6\text{ cm}$, la droite $(\Delta_6)$ passe par $F$, et le cercle de centre $F$ a pour rayon $R = e \cdot d = \dfrac{1}{2} \times 6 = 3\text{ cm}$ (il coupe $(\Delta_6)$ en deux points $M_1, M_2$ de la conique, d'ordonnées $\pm 3\text{ cm}$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une conique d'excentricité $e = \dfrac{\sqrt{5}}{2}$ est :  
A. Une parabole  
B. Une ellipse  
C. Une hyperbole  
D. Un cercle  
*Réponse correcte :* C — *Explication :* $\dfrac{\sqrt{5}}{2} > 1 \Rightarrow$ hyperbole.

**Question 2 :** L'axe de symétrie d'une conique passant par le foyer $F$ et perpendiculaire à la directrice $(D)$ s'appelle :  
A. La tangente  
B. L'axe focal  
C. L'asymptote  
D. La corde focale  
*Réponse correcte :* B — *Explication :* La droite $(FK)$ est l'axe focal de la conique.
