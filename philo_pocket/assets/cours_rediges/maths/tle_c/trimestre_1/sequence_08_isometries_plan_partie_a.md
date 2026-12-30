# SÉQUENCE 8 : ISOMÉTRIES DU PLAN (PARTIE A : DÉCOMPOSITIONS EN SYMÉTRIES ORTHOGONALES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition et les propriétés générales d'une isométrie plane** (conservation des distances, du produit scalaire, des aires, bijection affine).
2. **Décomposer toute translation et toute rotation** en un **produit de deux symétries orthogonales** (réflexions).
3. **Définir une symétrie glissée** (composée commutative d'une réflexion $s_\Delta$ et d'une translation $t_{\vec{u}}$ avec $\vec{u}$ directeur de $\Delta$).

---

## I. Activité préparatoire
Soient $(D_1)$ et $(D_2)$ deux droites parallèles distantes de $d$, et $\vec{n}$ un vecteur orthogonal à $(D_1)$ orienté de $(D_1)$ vers $(D_2)$ de norme $d$.
1. Soit $M$ un point du plan, $M_1 = s_{(D_1)}(M)$ et $M' = s_{(D_2)}(M_1)$.
2. Exprimer $\overrightarrow{MM'}$ en fonction de $\vec{n}$ et reconnaître la transformation $s_{(D_2)} \circ s_{(D_1)}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Généralités sur les isométries
Une **isométrie plane** est une application du plan dans lui-même qui conserve les distances ($A'B' = AB$).
- Toute isométrie est bijective, conserve le parallélisme, l'orthogonalité, les mesures d'angles géométriques, le barycentre et les aires ; sa réciproque est une isométrie.

### B. Décomposition en deux symétries orthogonales
- **Composée de deux réflexions d'axes parallèles :** Si $(D_1) \mathbin{/\!/} (D_2)$, alors :
  $$s_{(D_2)} \circ s_{(D_1)} = t_{2\overrightarrow{H_1 H_2}}$$
  où $H_1 \in (D_1)$ et $H_2$ est son projeté orthogonal sur $(D_2)$.
  Réciproquement, toute translation $t_{\vec{u}}$ ($\vec{u} \neq \vec{0}$) se décompose en $s_{(D_2)} \circ s_{(D_1)}$ avec $(D_1) \perp \vec{u}$ et $\overrightarrow{H_1 H_2} = \dfrac{1}{2}\vec{u}$.
- **Composée de deux réflexions d'axes sécants :** Si $(D_1) \cap (D_2) = \{O\}$ et $(\vec{u}_1, \vec{u}_2) \equiv \alpha\;[\pi]$ (où $\vec{u}_1, \vec{u}_2$ dirigent $(D_1), (D_2)$), alors :
  $$s_{(D_2)} \circ s_{(D_1)} = r(O, 2\alpha)$$
  Réciproquement, toute rotation $r(O, \theta)$ se décompose en deux réflexions d'axes passant par $O$ faisant un angle $\dfrac{\theta}{2}$.

### C. Symétrie glissée
Une **symétrie glissée** est la composée $s_\Delta \circ t_{\vec{u}} = t_{\vec{u}} \circ s_\Delta$ où $\vec{u} \neq \vec{0}$ est un vecteur directeur de l'axe $\Delta$. Elle n'a **aucun point invariant**, et son carré vaut $(s_\Delta \circ t_{\vec{u}})^{2} = t_{2\vec{u}}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Décomposition d'une rotation et composée
Soit $ABCD$ un carré de centre $O$ et de sens direct.
1. Déterminer la nature et les éléments de $s_{(AC)} \circ s_{(AB)}$.
2. Déterminer la nature de $s_{(DC)} \circ s_{(AB)}$.

**Corrigé :**
1. $(AB)$ et $(AC)$ se coupent en $A$, et l'angle orienté $(\overrightarrow{AB}, \overrightarrow{AC}) \equiv \dfrac{\pi}{4}\;[\pi]$. Donc :
   $$s_{(AC)} \circ s_{(AB)} = r\left(A, 2 \times \dfrac{\pi}{4}\right) = r\left(A, \dfrac{\pi}{2}\right)$$
2. $(AB) \mathbin{/\!/} (DC)$ et $\overrightarrow{AD}$ est orthogonal à $(AB)$ ($A \in (AB), D \in (DC)$), donc :
   $$s_{(DC)} \circ s_{(AB)} = t_{2\overrightarrow{AD}}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La composée $s_{(D_2)} \circ s_{(D_1)}$ de deux réflexions d'axes perpendiculaires en $O$ est :  
A. L'identité  
B. La symétrie centrale de centre $O$  
C. Une translation  
D. Une symétrie glissée  
*Réponse correcte :* B — *Explication :* Angle $\alpha = \dfrac{\pi}{2} \Rightarrow$ rotation d'angle $2\alpha = \pi$ de centre $O$, soit $S_O$.

**Question 2 :** Si $f$ est une symétrie glissée $t_{\vec{u}} \circ s_\Delta$, l'ensemble de ses points invariants est :  
A. La droite $\Delta$  
B. Un point unique  
C. Vide ($\varnothing$)  
D. Le plan entier  
*Réponse correcte :* C — *Explication :* Si $f(M) = M$, alors $f(f(M)) = M \Rightarrow t_{2\vec{u}}(M) = M$, impossible car $\vec{u} \neq \vec{0}$.
