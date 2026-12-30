# SÉQUENCE 3 : BARYCENTRE DE $n$ POINTS PONDÉRÉS

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir et construire le barycentre $G$** de $n$ points pondérés et utiliser l'**associativité** pour résoudre des problèmes d'alignement et de concours de droites.
2. **Réduire les sommes $\sum_{i=1}^{n} \alpha_i \overrightarrow{MA_i}$ et $\sum_{i=1}^{n} \alpha_i MA_i^{2}$**.
3. **Caractériser vectoriellement** une droite, une demi-droite et un segment.

---

## I. Activité préparatoire
Soit $ABCD$ un tétraèdre, $I$ le milieu de $[AB]$ et $J$ le milieu de $[CD]$.
1. Soit $G$ l'isobarycentre de $A, B, C, D$. Montrer que $G$ est le milieu de $[IJ]$.
2. En déduire que les segments joignant les milieux des arêtes opposées d'un tétraèdre sont concourants en leur milieu.

---

## II. Cours structuré et Savoirs fondamentaux

- **Existence et unicité :** Si $\sum_{i=1}^{n} \alpha_i \neq 0$, il existe un unique point $G$ tel que $\sum_{i=1}^{n} \alpha_i \overrightarrow{GA_i} = \vec{0}$.
- **Réduction vectorielle :**
  - Si $\sum \alpha_i \neq 0$ : $\sum_{i=1}^{n} \alpha_i \overrightarrow{MA_i} = \left(\sum_{i=1}^{n} \alpha_i\right)\overrightarrow{MG}$.
  - Si $\sum \alpha_i = 0$ : $\sum_{i=1}^{n} \alpha_i \overrightarrow{MA_i}$ est un vecteur **constant** (indépendant de $M$).
- **Réduction scalaire (Formule de Leibniz) :**
  - Si $\sum \alpha_i \neq 0$ : $\sum_{i=1}^{n} \alpha_i MA_i^{2} = \left(\sum_{i=1}^{n} \alpha_i\right) MG^{2} + \sum_{i=1}^{n} \alpha_i GA_i^{2}$.
  - Si $\sum \alpha_i = 0$ : $\sum_{i=1}^{n} \alpha_i MA_i^{2} = \sum_{i=1}^{n} \alpha_i OA_i^{2} - 2\,\overrightarrow{OM} \cdot \left(\sum_{i=1}^{n} \alpha_i \overrightarrow{OA_i}\right)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Réduction vectorielle et parallélisme
Soit $ABC$ un triangle. Pour tout point $M$, on pose $\vec{u} = \overrightarrow{MA} + 2\overrightarrow{MB} - 3\overrightarrow{MC}$ et $\vec{v}(M) = \overrightarrow{MA} + \overrightarrow{MB} + \overrightarrow{MC}$.
1. Montrer que $\vec{u}$ est indépendant de $M$ et l'exprimer à l'aide de $\overrightarrow{CA}$ et $\overrightarrow{CB}$.
2. Déterminer l'ensemble des points $M$ tels que $\vec{v}(M)$ soit colinéaire à $\vec{u}$.

**Corrigé :**
1. La somme des coefficients de $\vec{u}$ est $1 + 2 - 3 = 0$, donc $\vec{u}$ est indépendant de $M$. En prenant $M = C$ :
   $$\vec{u} = \overrightarrow{CA} + 2\overrightarrow{CB}$$
2. Soit $G$ l'isobarycentre de $A, B, C$ : $\vec{v}(M) = 3\overrightarrow{MG}$.
   $\vec{v}(M)$ est colinéaire à $\vec{u} \Leftrightarrow \overrightarrow{MG}$ est colinéaire à $\vec{u}$ : c'est la **droite passant par $G$ et de vecteur directeur $\vec{u}$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'isobarycentre de $4$ points $A, B, C, D$ est le barycentre de ces points affectés des coefficients :  
A. $1, 2, 3, 4$  
B. $1, 1, 1, 1$  
C. $1, -1, 1, -1$  
D. $0, 0, 0, 0$  
*Réponse correcte :* B — *Explication :* « Iso » signifie coefficients égaux et non nuls.

**Question 2 :** Si $G = \text{bar}\{(A, 1), (B, 2), (C, 3)\}$, alors $x_G$ vaut :  
A. $\dfrac{x_A + x_B + x_C}{3}$  
B. $\dfrac{x_A + 2x_B + 3x_C}{6}$  
C. $\dfrac{x_A + 2x_B + 3x_C}{3}$  
D. $x_A + 2x_B + 3x_C$  
*Réponse correcte :* B — *Explication :* On divise par $1 + 2 + 3 = 6$.
