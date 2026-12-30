# TP 3 : SYSTÈMES LINÉAIRES À 3 INCONNUES ISSUS DES SITUATIONS GÉOMÉTRIQUES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Résoudre tout système linéaire à $3$ inconnues** (y compris avec un paramètre réel $m$) par la méthode du pivot de Gauss.
2. **Interpréter géométriquement** l'ensemble des solutions comme l'intersection de trois plans de l'espace.

---

## I. Activité préparatoire
On cherche l'intersection de trois plans $(P_1) : x + y + z = 1$, $(P_2) : x - y + 2z = 0$ et $(P_3) : 2x + 3z = 1$.
1. Remarquer que $(P_3)$ est une combinaison linéaire de $(P_1)$ et $(P_2)$.
2. Quelle est donc la nature géométrique de $(P_1) \cap (P_2) \cap (P_3)$ ?

---

## II. Savoir-faire essentiels

- **Pivot de Gauss :** triangulariser le système par opérations élémentaires ($L_i \leftarrow \alpha L_i + \beta L_j$ avec $\alpha \neq 0$).
- **Discussion selon un paramètre $m$ :** si un coefficient devant $z$ (après triangularisation) s'annule pour une valeur $m = m_0$, traiter ce cas séparément (soit $0z = c \neq 0 \Rightarrow S = \varnothing$, soit $0z = 0 \Rightarrow$ droite d'intersection).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Système issu d'une intersection de plans avec paramètre
Discuter et résoudre dans $\mathbb{R}^{3}$, selon la valeur du réel $m$, le système :
$$\begin{cases} x + y + z = 2 & (L_1) \\ x + 2y - z = 1 & (L_2) \\ 2x + 3y + mz = 3 & (L_3) \end{cases}$$

**Corrigé :**
On élimine $x$ dans $(L_2)$ et $(L_3)$ :
- $L_2' \leftarrow L_2 - L_1$ : $y - 2z = -1$.
- $L_3' \leftarrow L_3 - 2L_1$ : $y + (m - 2)z = -1$.
On élimine $y$ : $L_3'' \leftarrow L_3' - L_2'$ donne :
$$mz = 0$$
- **Si $m \neq 0$ :** $z = 0$, puis $y = -1$ et $x = 2 - (-1) - 0 = 3$. Les trois plans se coupent au point unique $I(3 ; -1 ; 0)$.
- **Si $m = 0$ :** $0z = 0$ (toujours vérifié). En posant $z = t \in \mathbb{R}$, $y = 2t - 1$ et $x = 2 - (2t - 1) - t = 3 - 3t$. Les trois plans se coupent suivant la droite $(D)$ de représentation paramétrique $(3 - 3t ; -1 + 2t ; t)$, $t \in \mathbb{R}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si le déterminant de trois vecteurs normaux $\det(\vec{n}_1, \vec{n}_2, \vec{n}_3) \neq 0$, alors les trois plans se coupent :  
A. Suivant une droite  
B. En un point unique  
C. Suivant un plan  
D. Nulle part  
*Réponse correcte :* B — *Explication :* Les vecteurs normaux ne sont pas coplanaires, donc système de Cramer (solution unique).

**Question 2 :** L'intersection de $(P_1) : x + y + z = 1$ et $(P_2) : 2x + 2y + 2z = 5$ est :  
A. Une droite  
B. Vide ($\varnothing$)  
C. Un point  
D. Un plan  
*Réponse correcte :* B — *Explication :* Plans strictement parallèles ($1 \times 2 = 2 \neq 5$).
