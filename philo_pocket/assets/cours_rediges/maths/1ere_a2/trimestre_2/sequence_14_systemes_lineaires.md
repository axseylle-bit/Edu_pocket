# SÉQUENCE 14 : SYSTÈMES LINÉAIRES (ÉQUATIONS ET INÉQUATIONS DANS $\mathbb{R}^{2}$)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Résoudre un système de $3$ équations linéaires à $2$ inconnues** dans $\mathbb{R}^{2}$ (vérifier la compatibilité des équations).
2. **Résoudre graphiquement un système de $3$ inéquations linéaires dans $\mathbb{R}^{2}$**.
3. **Déterminer le domaine des contraintes** dans un problème simple de programmation linéaire.

---

## I. Activité préparatoire
On considère les trois droites $(D_1) : x + y = 5$, $(D_2) : 2x - y = 1$ et $(D_3) : 3x + y = 9$.
1. Résoudre le système formé par $(D_1)$ et $(D_2)$.
2. Le couple trouvé vérifie-t-il l'équation de $(D_3)$ ? Quelle interprétation géométrique en tire-t-on ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Systèmes de $3$ équations linéaires dans $\mathbb{R}^{2}$
Un système de $3$ équations à $2$ inconnues $(x ; y)$ est dit **surdéterminé** (il représente $3$ droites du plan) :
1. On résout d'abord le sous-système formé par **deux équations** (par substitution ou combinaison linéaire).
2. On teste le couple $(x_0 ; y_0)$ obtenu dans la **troisième équation** :
   - S'il la vérifie, $(x_0 ; y_0)$ est l'unique solution (les $3$ droites sont concourantes).
   - Sinon, le système n'a **aucune solution** ($S = \emptyset$).

### 2. Systèmes de $3$ inéquations linéaires dans $\mathbb{R}^{2}$
1. Pour chaque inéquation $ax + by + c \le 0$ (ou $\ge 0$), tracer la droite frontière $ax + by + c = 0$.
2. À l'aide d'un point test (ex. $O(0 ; 0)$), déterminer le demi-plan solution et hachurer l'autre demi-plan.
3. La zone laissée non hachurée (intersection des $3$ demi-plans) est l'ensemble des solutions.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $\mathbb{R}^{2}$ : $\begin{cases} x + 2y = 7 \\ 3x - y = 7 \\ 2x + y = 8 \end{cases}$.  
**Corrigé :**  
Des deux premières équations : $y = 3x - 7$. En remplaçant dans la 1ère : $x + 2(3x - 7) = 7 \Rightarrow 7x = 21 \Rightarrow x = 3$, puis $y = 3(3) - 7 = 2$.  
Vérifions dans la 3e équation : $2(3) + 2 = 8$ (vrai !). Donc $S = \{(3 ; 2)\}$.

**Exercice 2 :** Le point $A(1 ; 2)$ vérifie-t-il $\begin{cases} x + y \le 5 \\ x \ge 0 \\ 2x - y \ge 1 \end{cases}$ ?  
**Corrigé :** $1 + 2 = 3 \le 5$ (vrai) ; $1 \ge 0$ (vrai) ; $2(1) - 2 = 0 < 1$ (faux). Non, $A$ n'est pas solution.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour résoudre un système de $3$ équations linéaires à $2$ inconnues, on commence par :  
A. Additionner les $3$ équations  
B. Résoudre un système de $2$ équations puis vérifier dans la 3e  
C. Multiplier par $0$  
D. Tracer un cercle  
*Réponse correcte :* B — La 3e équation sert de test de compatibilité.

**Question 2 :** Si le couple solution des deux premières équations ne vérifie pas la 3e, alors :  
A. Il y a deux solutions  
B. $S = \emptyset$ (aucune solution)  
C. Il y a une infinité de solutions  
D. On garde quand même le couple  
*Réponse correcte :* B — Les trois droites ne sont pas concourantes.

**Question 3 :** Graphiquement, l'ensemble des solutions d'une inéquation $ax + by + c \le 0$ est :  
A. Une droite  
B. Un demi-plan  
C. Un segment  
D. Un point  
*Réponse correcte :* B — Une droite frontière partage le plan en deux demi-plans.

**Question 4 :** Le point $O(0 ; 0)$ est-il solution de $2x + 3y - 6 \le 0$ ?  
A. Oui  
B. Non  
C. Seulement si $x = 3$  
D. Impossible à dire  
*Réponse correcte :* A — $2(0) + 3(0) - 6 = -6 \le 0$ (vrai).

**Question 5 :** Quelle est la solution de $\begin{cases} x + y = 4 \\ x - y = 2 \\ 2x + y = 7 \end{cases}$ ?  
A. $(3 ; 1)$  
B. $(1 ; 3)$  
C. $\emptyset$  
D. $(2 ; 2)$  
*Réponse correcte :* A — $3 + 1 = 4$, $3 - 1 = 2$ et $2(3) + 1 = 7$.

**Question 6 :** Quelle est la solution de $\begin{cases} x + y = 4 \\ x - y = 2 \\ x + 2y = 10 \end{cases}$ ?  
A. $(3 ; 1)$  
B. $\emptyset$  
C. $(2 ; 4)$  
D. $(4 ; 3)$  
*Réponse correcte :* B — $(3 ; 1)$ donne $3 + 2(1) = 5 \neq 10$.

**Question 7 :** Les droites $(D_1) : x + y = 3$ et $(D_2) : 2x + 2y = 5$ sont :  
A. Sécantes  
B. Strictement parallèles  
C. Confondues  
D. Perpendiculaires  
*Réponse correcte :* B — Mêmes coefficients $(1 ; 1)$ proportionnels à $(2 ; 2)$, mais $2 \times 3 = 6 \neq 5$.

**Question 8 :** L'intersection de trois demi-plans dans $\mathbb{R}^{2}$ représente :  
A. Les points vérifiant au moins une inéquation  
B. Les points vérifiant les $3$ inéquations simultanément  
C. Uniquement les sommets du polygone  
D. Une droite  
*Réponse correcte :* B — Un système impose toutes les conditions en même temps.
