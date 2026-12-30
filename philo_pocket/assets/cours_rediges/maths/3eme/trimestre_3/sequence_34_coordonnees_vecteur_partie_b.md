# SÉQUENCE 34 : COORDONNÉES D'UN VECTEUR (PARTIE B : NORME, DISTANCE ET COLINÉARITÉ ANALYTIQUE)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 3ème Trimestre  
**Palier 5 :** Coordonnées de vecteurs, Applications affines, Équations de droites, Systèmes, Trigonométrie et Cônes (Semaines 1 à 5)  
**Semaine de l'année :** Semaine 2 (Semaine 22 de l'année)  
**Quota horaire :** 6 heures hebdomadaires (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Calculer la norme d'un vecteur** $\|\vec{u}\| = \sqrt{x^{2} + y^{2}}$ et la **distance $AB$** entre deux points dans un repère orthonormé.
2. **Vérifier la colinéarité** de deux vecteurs par la condition $xy' - x'y = 0$.
3. **Vérifier l'orthogonalité** de deux vecteurs par $xx' + yy' = 0$ (et nature d'un triangle via Pythagore).

### Tableau d'organisation didactique (4 phases IPN)
| Phase didactique | Durée | Activités principales |
| :--- | :--- | :--- |
| **1. Découverte** | 50 min | Calcul de la distance à vol d'oiseau entre deux points d'une carte repérée par Pythagore. |
| **2. Apprentissage** | 50 min | Formules de la norme, distance $AB$, colinéarité ($xy' - x'y = 0$) et orthogonalité ($xx' + yy' = 0$). |
| **3. Entraînement** | 50 min | Détermination de la nature de triangles (isocèle, rectangle) et alignement de points. |
| **4. Évaluation** | 50 min | Exercices types BEPC et Mini-Quiz PhiloPocket (8 questions). |

---

## II. Cours structuré et Savoirs fondamentaux

Dans un **repère orthonormé** $(O ; I, J)$ :
- **Norme et distance :** Pour $\vec{u}(x ; y)$ et $A(x_A ; y_A)$, $B(x_B ; y_B)$ :
  $$\|\vec{u}\| = \sqrt{x^{2} + y^{2}} \quad ; \quad AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2}}$$
- **Colinéarité :** $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ sont **colinéaires** si et seulement si **$xy' - x'y = 0$** (déterminant nul).
- **Orthogonalité :** $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ sont **orthogonaux** si et seulement si **$xx' + yy' = 0$**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On donne $A(1 ; 2)$, $B(4 ; 6)$ et $C(5 ; -1)$. Calculer $AB$, puis vérifier si les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{AC}$ sont orthogonaux.  
**Corrigé :**  
- $\overrightarrow{AB}(3 ; 4)$ et $\overrightarrow{AC}(4 ; -3)$.  
- $AB = \sqrt{3^{2} + 4^{2}} = \sqrt{9 + 16} = \sqrt{25} = 5$.  
- $3(4) + 4(-3) = 12 - 12 = 0$, donc $\overrightarrow{AB} \perp \overrightarrow{AC}$ (le triangle $ABC$ est rectangle en $A$).

**Exercice 2 :** Les vecteurs $\vec{u}(2 ; -3)$ et $\vec{v}(-6 ; 9)$ sont-ils colinéaires ?  
**Corrigé :** $2 \times 9 - (-6) \times (-3) = 18 - 18 = 0$. Oui, ils sont colinéaires ($\vec{v} = -3\vec{u}$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un repère orthonormé, la norme du vecteur $\vec{u}(6 ; -8)$ vaut :  
A. $14$  
B. $10$  
C. $\sqrt{14}$  
D. $100$  
*Réponse correcte :* B — $\sqrt{6^{2} + (-8)^{2}} = \sqrt{36 + 64} = \sqrt{100} = 10$.

**Question 2 :** La distance entre $A(1 ; 2)$ et $B(4 ; 6)$ vaut :  
A. $7$  
B. $5$  
C. $25$  
D. $\sqrt{7}$  
*Réponse correcte :* B — $\sqrt{(4 - 1)^{2} + (6 - 2)^{2}} = \sqrt{9 + 16} = 5$.

**Question 3 :** Deux vecteurs $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ sont colinéaires si et seulement si :  
A. $xx' + yy' = 0$  
B. $xy' - x'y = 0$  
C. $x + y = x' + y'$  
D. $xy = x'y'$  
*Réponse correcte :* B — Condition de colinéarité analytique (produits en croix égaux).

**Question 4 :** Deux vecteurs $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ sont orthogonaux si et seulement si :  
A. $xx' + yy' = 0$  
B. $xy' - x'y = 0$  
C. $xx' - yy' = 0$  
D. $x = -y'$  
*Réponse correcte :* A — Produit scalaire analytique nul.

**Question 5 :** Les vecteurs $\vec{u}(3 ; 5)$ et $\vec{v}(6 ; 10)$ sont :  
A. Orthogonaux  
B. Colinéaires  
C. Quelconques  
D. Opposés  
*Réponse correcte :* B — $3 \times 10 - 6 \times 5 = 30 - 30 = 0$.

**Question 6 :** Pour quel réel $m$ les vecteurs $\vec{u}(2 ; 4)$ et $\vec{v}(m ; -3)$ sont-ils orthogonaux ?  
A. $m = 6$  
B. $m = -6$  
C. $m = 1{,}5$  
D. $m = 12$  
*Réponse correcte :* A — $2m + 4(-3) = 0 \iff 2m = 12 \iff m = 6$.

**Question 7 :** La formule de la distance $AB$ nécessite que le repère soit :  
A. Quelconque  
B. Orthonormé  
C. Seulement orthogonal  
D. Gradué en centimètres uniquement  
*Réponse correcte :* B — Pour appliquer le théorème de Pythagore, les axes doivent être perpendiculaires et avoir la même unité.

**Question 8 :** Si $AB = AC = 5$ et $BC = 5\sqrt{2}$, le triangle $ABC$ est :  
A. Équilatéral  
B. Rectangle isocèle en $A$  
C. Quelconque  
D. Aplati  
*Réponse correcte :* B — $AB = AC$ et $AB^{2} + AC^{2} = 50 = BC^{2}$.
