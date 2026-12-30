# SÉQUENCE 3 : BARYCENTRE DE $n$ POINTS PONDÉRÉS

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Définir et construire le barycentre $G$ de $n$ points pondérés** $\{(A_i, \alpha_i)\}_{1 \le i \le n}$ lorsque $\sum_{i=1}^n \alpha_i \neq 0$.
2. **Appliquer la propriété d'associativité** pour simplifier des constructions et démontrer des **problèmes d'alignement et de concours de droites**.
3. **Réduire la somme vectorielle $\sum_{i=1}^n \alpha_i \overrightarrow{MA_i}$** et caractériser vectoriellement une droite, une demi-droite ou un segment.

---

## I. Activité préparatoire
Soit $ABC$ un triangle. On cherche le point $G$ vérifiant $2\overrightarrow{GA} + \overrightarrow{GB} + \overrightarrow{GC} = \vec{0}$.
1. Soit $I$ le milieu de $[BC]$. Exprimer $\overrightarrow{GB} + \overrightarrow{GC}$ en fonction de $\overrightarrow{GI}$.
2. En déduire que $G$ est le milieu de $[AI]$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et coordonnées du barycentre
Soient $(A_1, \alpha_1), \dots, (A_n, \alpha_n)$ des points pondérés tels que **$\sum_{i=1}^{n} \alpha_i \neq 0$**.
- Il existe un **unique point $G$**, appelé **barycentre** du système $\{(A_i, \alpha_i)\}$, tel que :
  $$\sum_{i=1}^{n} \alpha_i \overrightarrow{GA_i} = \vec{0}$$
- **Homogénéité :** Si l'on multiplie tous les coefficients par un même réel $k \neq 0$, le barycentre $G$ reste inchangé.
- **Coordonnées dans un repère :** $x_G = \dfrac{\sum \alpha_i x_{A_i}}{\sum \alpha_i}$, $y_G = \dfrac{\sum \alpha_i y_{A_i}}{\sum \alpha_i}$ (et idem pour $z_G$ dans l'espace).

### B. Réduction vectorielle et associativité
- **Formule de réduction :** Pour tout point $M$ du plan ou de l'espace :
  - Si $\sum \alpha_i \neq 0$ : $\displaystyle\sum_{i=1}^{n} \alpha_i \overrightarrow{MA_i} = \left(\sum_{i=1}^{n} \alpha_i\right) \overrightarrow{MG}$.
  - Si $\sum \alpha_i = 0$ : le vecteur $\displaystyle\sum_{i=1}^{n} \alpha_i \overrightarrow{MA_i}$ est **indépendant du point $M$** (vecteur constant).
- **Associativité :** On peut remplacer une partie des points pondérés (de somme des coefficients non nulle) par leur barycentre partiel affecté de la somme de leurs coefficients.
- **Caractérisations :** $M \in (AB) \Leftrightarrow M$ est barycentre de $(A, \alpha)$ et $(B, \beta)$ ($\alpha + \beta \neq 0$) ; $M \in [AB] \Leftrightarrow$ de plus $\alpha$ et $\beta$ sont de même signe.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Concours de droites par associativité
Soit $ABC$ un triangle. On définit $I$ barycentre de $(B, 2)$ et $(C, 1)$, $J$ barycentre de $(A, 3)$ et $(C, 1)$, et $K$ barycentre de $(A, 3)$ et $(B, 2)$. Montrer que les droites $(AI)$, $(BJ)$ et $(CK)$ sont concourantes.

**Corrigé :**
La somme des coefficients de $\{(A, 3), (B, 2), (C, 1)\}$ est $3 + 2 + 1 = 6 \neq 0$, donc ce système admet un unique barycentre $G$.
Par associativité :
- $G$ est barycentre de $(A, 3)$ et $(I, 3)$, donc $G \in (AI)$.
- $G$ est barycentre de $(B, 2)$ et $(J, 4)$, donc $G \in (BJ)$.
- $G$ est barycentre de $(C, 1)$ et $(K, 5)$, donc $G \in (CK)$.
Les trois droites $(AI)$, $(BJ)$ et $(CK)$ sont donc concourantes en $G$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le barycentre de $(A, 2)$ et $(B, -2)$ :  
A. Est le milieu de $[AB]$  
B. N'existe pas  
C. Est confondu avec $A$  
D. Est confondu avec $B$  
*Réponse correcte :* B — *Explication :* La somme des coefficients vaut $2 + (-2) = 0$.

**Question 2 :** Si $G$ est le barycentre de $(A, 2)$, $(B, 3)$, $(C, 1)$, alors pour tout point $M$, $2\overrightarrow{MA} + 3\overrightarrow{MB} + \overrightarrow{MC}$ vaut :  
A. $\vec{0}$  
B. $6\overrightarrow{MG}$  
C. $5\overrightarrow{MG}$  
D. $\overrightarrow{MG}$  
*Réponse correcte :* B — *Explication :* $(2 + 3 + 1)\overrightarrow{MG} = 6\overrightarrow{MG}$.
