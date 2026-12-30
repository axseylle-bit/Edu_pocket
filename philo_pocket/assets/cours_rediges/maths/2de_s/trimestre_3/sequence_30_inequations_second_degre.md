# SÉQUENCE 30 : RÉSOLUTION D'INÉQUATIONS DU SECOND DEGRÉ

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Résoudre toute inéquation du second degré** $ax^{2} + bx + c \ge 0$ (ou $< 0$) par la règle du signe du trinôme.
2. **Résoudre des inéquations s'y ramenant** (inéquations quotients ou produits avec facteurs du second degré).
3. **Modéliser et résoudre un problème d'optimisation** ou de seuil à l'aide d'une inéquation du second degré.

---

## I. Activité préparatoire
On lance une balle verticalement ; sa hauteur (en mètres) à l'instant $t \ge 0$ (en secondes) est $h(t) = -5t^{2} + 20t + 1$.
À quels instants la balle se trouve-t-elle à une hauteur d'au moins $16\text{ m}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Méthode générale de résolution de $ax^{2} + bx + c \le 0$ (ou $> 0$)
1. Ramener l'inéquation à une comparaison à $0$.
2. Calculer le discriminant $\Delta = b^{2} - 4ac$ du trinôme $P(x) = ax^{2} + bx + c$ :
   - **$\Delta > 0$** (racines $x_1 < x_2$) : signe de $a$ sur $]-\infty ; x_1[ \cup ]x_2 ; +\infty[$ et signe de $-a$ sur $]x_1 ; x_2[$.
   - **$\Delta = 0$** (racine $x_0$) : signe de $a$ sur $\mathbb{R} \setminus \{x_0\}$, nul en $x_0$.
   - **$\Delta < 0$** : toujours du signe de $a$ sur $\mathbb{R}$.
3. Lire l'ensemble des solutions $S$ en respectant l'inclusion ou l'exclusion des bornes ($<$ vs $\le$).

### B. Inéquations quotients avec trinômes
Pour résoudre $\dfrac{P(x)}{Q(x)} \le 0$, on factorise $P(x)$ et $Q(x)$ si possible, on exclut les racines de $Q(x)$ (valeurs interdites), et on dresse un tableau de signes complet.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Inéquations du second degré et quotients
Résoudre dans $\mathbb{R}$ :
1. $-x^{2} + 5x - 6 > 0$
2. $x^{2} - 4x + 5 \le 0$
3. $\dfrac{x^{2} - 1}{x^{2} - 3x + 2} \ge 0$

---

## Corrigés détaillés

### Exercice 1
1. $-x^{2} + 5x - 6 = 0 \Rightarrow \Delta = 25 - 24 = 1$, racines $x_1 = 2$ et $x_2 = 3$. Comme $a = -1 < 0$, le trinôme est positif à l'intérieur des racines : $S = ]2 ; 3[$.
2. $\Delta = 16 - 20 = -4 < 0$ et $a = 1 > 0$ : le trinôme est toujours strictement positif sur $\mathbb{R}$, donc $S = \varnothing$.
3. $x^{2} - 1 = (x - 1)(x + 1)$ et $x^{2} - 3x + 2 = (x - 1)(x - 2)$. Valeurs interdites : $1$ et $2$. Pour $x \notin \{1 ; 2\}$, le quotient se simplifie en $\dfrac{x + 1}{x - 2} \ge 0$, qui est positif ou nul sur $]-\infty ; -1] \cup ]2 ; +\infty[$. Donc $S = ]-\infty ; -1] \cup ]2 ; +\infty[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble des solutions de $x^{2} - 9 < 0$ est :  
A. $]-\infty ; -3[ \cup ]3 ; +\infty[$  
B. $]-3 ; 3[$  
C. $[-3 ; 3]$  
D. $\varnothing$  
*Réponse correcte :* B — $a = 1 > 0$, négatif strictement entre les racines $-3$ et $3$.

**Question 2 :** L'inéquation $x^{2} + 2x + 3 > 0$ a pour solutions :  
A. $\varnothing$  
B. $\mathbb{R}$  
C. $]0 ; +\infty[$  
D. $]-1 ; +\infty[$  
*Réponse correcte :* B — $\Delta = 4 - 12 = -8 < 0$ et $a = 1 > 0$, donc toujours $> 0$.

**Question 3 :** L'inéquation $-2x^{2} + 4x - 2 \ge 0$ a pour solution :  
A. $\mathbb{R}$  
B. $\{1\}$  
C. $\varnothing$  
D. $[1 ; +\infty[$  
*Réponse correcte :* B — $-2(x - 1)^{2} \ge 0 \Leftrightarrow x = 1$.

**Question 4 :** Pour $\Delta > 0$ et $a < 0$, $ax^{2} + bx + c$ est positif sur :  
A. L'extérieur des racines  
B. L'intervalle entre les racines  
C. Tout $\mathbb{R}$  
D. Aucun intervalle  
*Réponse correcte :* B — Du signe de $-a > 0$ à l'intérieur des racines.

**Question 5 :** Les solutions de $x^{2} \ge 4x$ sont :  
A. $[4 ; +\infty[$  
B. $]-\infty ; 0] \cup [4 ; +\infty[$  
C. $[0 ; 4]$  
D. $\{0 ; 4\}$  
*Réponse correcte :* B — $x(x - 4) \ge 0$ à l'extérieur des racines $0$ et $4$.

**Question 6 :** L'inéquation $(x - 2)^{2} < 0$ a pour ensemble de solutions :  
A. $\{2\}$  
B. $\mathbb{R} \setminus \{2\}$  
C. $\varnothing$  
D. $]-\infty ; 2[$  
*Réponse correcte :* C — Un carré est toujours $\ge 0$.

**Question 7 :** Quelles sont les valeurs interdites de $\dfrac{1}{x^{2} - 5x + 6}$ ?  
A. $2$ et $3$  
B. $-2$ et $-3$  
C. $1$ et $6$  
D. Aucune  
*Réponse correcte :* A — $(x - 2)(x - 3) = 0$.

**Question 8 :** L'activité préparatoire $h(t) \ge 16 \Leftrightarrow -5t^{2} + 20t - 15 \ge 0$ donne :  
A. $t \in [1 ; 3]$  
B. $t \in [0 ; 1] \cup [3 ; +\infty[$  
C. $t \in ]1 ; 3[$  
D. $t = 2$  
*Réponse correcte :* A — $-5(t - 1)(t - 3) \ge 0 \Leftrightarrow (t - 1)(t - 3) \le 0 \Leftrightarrow t \in [1 ; 3]$.
