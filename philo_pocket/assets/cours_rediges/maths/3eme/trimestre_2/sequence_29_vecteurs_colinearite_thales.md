# SÉQUENCE 29 : VECTEURS (COLINÉARITÉ, ALIGNEMENT ET PARALLÉLISME)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Trigonométrie, Angles/Polygones, Équations-Inéquations, Vecteurs et Pyramide (Semaines 6 à 10)  
**Semaine de l'année :** Semaine 8 (Semaine 18 de l'année)  
**Quota horaire :** 6 heures hebdomadaires (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Définir deux vecteurs colinéaires** ($\vec{v} = k\vec{u}$ avec $k \in \mathbb{R}$).
2. **Démontrer le parallélisme de deux droites** $(AB)$ et $(CD)$ à l'aide de la colinéarité de $\overrightarrow{AB}$ et $\overrightarrow{CD}$.
3. **Démontrer l'alignement de trois points** $A, B, C$ à l'aide de la colinéarité de $\overrightarrow{AB}$ et $\overrightarrow{AC}$.

### Tableau d'organisation didactique (4 phases IPN)
| Phase didactique | Durée | Activités principales |
| :--- | :--- | :--- |
| **1. Découverte** | 50 min | Observation de vecteurs de même direction sur un quadrillage. |
| **2. Apprentissage** | 50 min | Multiplication d'un vecteur par un réel, colinéarité, alignement et parallélisme. |
| **3. Entraînement** | 50 min | Démonstrations vectorielles (milieux, parallélisme, alignement) avec la relation de Chasles. |
| **4. Évaluation** | 50 min | Exercices types BEPC et Mini-Quiz PhiloPocket (8 questions). |

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Colinéarité de deux vecteurs
Deux vecteurs non nuls $\vec{u}$ et $\vec{v}$ sont **colinéaires** s'ils ont la **même direction**, c'est-à-dire s'il existe un réel $k$ tel que :
$$\vec{v} = k\vec{u}$$
*(Par convention, le vecteur nul $\vec{0}$ est colinéaire à tout vecteur.)*

### 2. Applications géométriques fondamentales
- **Parallélisme :** Les droites $(AB)$ et $(CD)$ sont **parallèles** si et seulement si les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{CD}$ sont colinéaires ($\overrightarrow{CD} = k\overrightarrow{AB}$).
- **Alignement :** Les points $A, B$ et $C$ sont **alignés** si et seulement si les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{AC}$ sont colinéaires ($\overrightarrow{AC} = k\overrightarrow{AB}$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $ABC$ un triangle. On place $M$ et $N$ tels que $\overrightarrow{AM} = 3\overrightarrow{AB}$ et $\overrightarrow{AN} = 3\overrightarrow{AC}$. Démontrer que $(MN) \parallel (BC)$.  
**Corrigé :** $\overrightarrow{MN} = \overrightarrow{MA} + \overrightarrow{AN} = -3\overrightarrow{AB} + 3\overrightarrow{AC} = 3(\overrightarrow{BA} + \overrightarrow{AC}) = 3\overrightarrow{BC}$.  
Les vecteurs $\overrightarrow{MN}$ et $\overrightarrow{BC}$ sont colinéaires, donc les droites $(MN)$ et $(BC)$ sont parallèles.

**Exercice 2 :** On donne $\overrightarrow{AB} = 2\vec{u} - \vec{v}$ et $\overrightarrow{AC} = 6\vec{u} - 3\vec{v}$. Les points $A, B, C$ sont-ils alignés ?  
**Corrigé :** $\overrightarrow{AC} = 3(2\vec{u} - \vec{v}) = 3\overrightarrow{AB}$. Les vecteurs $\overrightarrow{AC}$ et $\overrightarrow{AB}$ sont colinéaires, donc $A, B, C$ sont alignés.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Deux vecteurs $\vec{u}$ et $\vec{v}$ sont colinéaires si :  
A. Ils ont la même longueur  
B. Il existe un réel $k$ tel que $\vec{v} = k\vec{u}$ (ou $\vec{u} = \vec{0}$)  
C. Ils sont perpendiculaires  
D. Ils ont la même origine  
*Réponse correcte :* B — La colinéarité signifie la proportionnalité des vecteurs (même direction).

**Question 2 :** Si $\overrightarrow{EF} = -4\overrightarrow{EF}$... Non, si $\overrightarrow{EF} = -4\overrightarrow{GH}$, les droites $(EF)$ et $(GH)$ sont :  
A. Perpendiculaires  
B. Parallèles  
C. Sécantes  
D. Quelconques  
*Réponse correcte :* B — $\overrightarrow{EF}$ et $\overrightarrow{GH}$ sont colinéaires.

**Question 3 :** Pour prouver que trois points $A, B, C$ sont alignés, on montre que :  
A. $AB = BC$  
B. $\overrightarrow{AB}$ et $\overrightarrow{AC}$ sont colinéaires  
C. $\overrightarrow{AB} + \overrightarrow{AC} = \vec{0}$ seulement  
D. $ABC$ est isocèle  
*Réponse correcte :* B — $\overrightarrow{AC} = k\overrightarrow{AB}$ implique l'alignement.

**Question 4 :** Si $\overrightarrow{AB} = \dfrac{1}{2}\overrightarrow{AC}$, quel point est le milieu du segment formé par les deux autres ?  
A. $A$ est le milieu de $[BC]$  
B. $B$ est le milieu de $[AC]$  
C. $C$ est le milieu de $[AB]$  
D. Aucun  
*Réponse correcte :* B — $B$ est à mi-chemin de $A$ vers $C$.

**Question 5 :** Que vaut $3\vec{u} - 5\vec{u} + \vec{u}$ ?  
A. $\vec{u}$  
B. $-\vec{u}$  
C. $9\vec{u}$  
D. $-2\vec{u}$  
*Réponse correcte :* B — $(3 - 5 + 1)\vec{u} = -\vec{u}$.

**Question 6 :** Si $\vec{v} = -3\vec{u}$ ($\vec{u} \neq \vec{0}$), les vecteurs $\vec{u}$ et $\vec{v}$ ont :  
A. Même direction et même sens  
B. Même direction et sens contraires  
C. Des directions perpendiculaires  
D. La même norme  
*Réponse correcte :* B — Le facteur $-3 < 0$ inverse le sens.

**Question 7 :** Si $\overrightarrow{MN} = 2\overrightarrow{PQ}$ et $PQ = 5\text{ cm}$, alors $MN$ vaut :  
A. $2{,}5\text{ cm}$  
B. $10\text{ cm}$  
C. $7\text{ cm}$  
D. $5\text{ cm}$  
*Réponse correcte :* B — $MN = 2 \times 5 = 10\text{ cm}$.

**Question 8 :** Le vecteur nul $\vec{0}$ est colinéaire à :  
A. Aucun vecteur  
B. Uniquement lui-même  
C. Tout vecteur du plan  
D. Uniquement aux vecteurs unitaires  
*Réponse correcte :* C — $\vec{0} = 0 \cdot \vec{u}$ pour tout vecteur $\vec{u}$.
