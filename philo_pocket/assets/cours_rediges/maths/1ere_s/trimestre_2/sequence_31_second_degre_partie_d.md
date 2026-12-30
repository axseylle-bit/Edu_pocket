# SÉQUENCE 31 : SECOND DEGRÉ (PARTIE D : ÉQUATIONS ET INÉQUATIONS BICARRÉES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 11 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Reconnaître une équation ou inéquation bicarrée** de la forme $ax^{4} + bx^{2} + c = 0$ ($a \neq 0$).
2. **Résoudre par changement de variable** $X = x^{2}$ ($X \ge 0$).
3. **Factoriser un polynôme bicarré** et dresser son tableau de signes pour résoudre des inéquations.

---

## I. Activité préparatoire
On souhaite résoudre dans $\mathbb{R}$ l'équation $(E) : x^{4} - 5x^{2} + 4 = 0$.
1. En posant $X = x^{2}$, quelle équation du second degré obtient-on en $X$ ?
2. Résoudre l'équation en $X$, puis en déduire toutes les solutions réelles $x$ de $(E)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Équations bicarrées
Une **équation bicarrée** est une équation de la forme :
$$ax^{4} + bx^{2} + c = 0 \quad (a \neq 0)$$
**Méthode de résolution :**
1. On pose **$X = x^{2}$**, avec la contrainte **$X \ge 0$**.
2. On résout $aX^{2} + bX + c = 0$.
3. Pour chaque racine trouvée :
   - Si $X_i > 0$, elle donne **deux solutions** : $x = \sqrt{X_i}$ et $x = -\sqrt{X_i}$.
   - Si $X_i = 0$, elle donne une solution : $x = 0$.
   - Si $X_i < 0$, elle ne donne **aucune solution réelle**.

*(Remarque : une équation bicarrée peut avoir $0, 1, 2, 3$ ou $4$ solutions réelles.)*

### 2. Inéquations bicarrées
Pour résoudre $ax^{4} + bx^{2} + c \ge 0$ (ou $\le 0$) :
- On factorise $aX^{2} + bX + c$ en produit de facteurs du 1er degré en $X$, puis on remplace $X$ par $x^{2}$.
- Chaque facteur $(x^{2} - r)$ avec $r > 0$ se factorise en $(x - \sqrt{r})(x + \sqrt{r})$ ; tout facteur $(x^{2} + k)$ avec $k > 0$ est strictement positif sur $\mathbb{R}$.
- On conclut à l'aide d'un **tableau de signes**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $\mathbb{R}$ : $x^{4} - 3x^{2} - 4 = 0$.  
**Corrigé :** On pose $X = x^{2} \ge 0$. L'équation devient $X^{2} - 3X - 4 = 0$.  
$\Delta = (-3)^{2} - 4(1)(-4) = 9 + 16 = 25$.  
$X_1 = \dfrac{3 - 5}{2} = -1$ (à rejeter car $X \ge 0$) et $X_2 = \dfrac{3 + 5}{2} = 4 > 0$.  
$x^{2} = 4 \Leftrightarrow x = 2$ ou $x = -2$.  
Donc $S = \{-2 ; 2\}$.

**Exercice 2 :** Résoudre dans $\mathbb{R}$ l'inéquation $x^{4} - 13x^{2} + 36 \le 0$.  
**Corrigé :** $X^{2} - 13X + 36 = (X - 4)(X - 9)$.  
Donc $x^{4} - 13x^{2} + 36 = (x^{2} - 4)(x^{2} - 9) = (x - 2)(x + 2)(x - 3)(x + 3)$.  
Les racines sont $-3, -2, 2, 3$. Par tableau de signes (coefficient de $x^{4}$ égal à $1 > 0$) :  
$S = [-3 ; -2] \cup [2 ; 3]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel changement de variable utilise-t-on pour résoudre $2x^{4} - 7x^{2} + 3 = 0$ ?  
A. $X = 2x$  
B. $X = x^{2}$ ($X \ge 0$)  
C. $X = x^{4}$  
D. $X = \sqrt{x}$  
*Réponse correcte :* B — En posant $X = x^{2}$, on se ramène au second degré.

**Question 2 :** Combien de solutions réelles possède $x^{4} + 5x^{2} + 4 = 0$ ?  
A. $4$  
B. $2$  
C. $1$  
D. $0$  
*Réponse correcte :* D — $x^{4} \ge 0$ et $5x^{2} \ge 0$, donc $x^{4} + 5x^{2} + 4 \ge 4 > 0$.

**Question 3 :** Si l'équation en $X$ donne $X_1 = 9$ et $X_2 = -2$, les solutions réelles en $x$ sont :  
A. $\{-3 ; 3\}$  
B. $\{3 ; -2\}$  
C. $\{9\}$  
D. $\{-3 ; 3 ; -\sqrt{2} ; \sqrt{2}\}$  
*Réponse correcte :* A — $X_2 = -2 < 0$ est rejeté ; seul $x^{2} = 9$ donne $-3$ et $3$.

**Question 4 :** Quel est l'ensemble des solutions de $x^{4} - 1 = 0$ dans $\mathbb{R}$ ?  
A. $\{1\}$  
B. $\{-1 ; 1\}$  
C. $\{-1 ; 0 ; 1\}$  
D. $\emptyset$  
*Réponse correcte :* B — $(x^{2} - 1)(x^{2} + 1) = 0 \Leftrightarrow x^{2} = 1 \Leftrightarrow x = \pm 1$.

**Question 5 :** Le nombre maximal de solutions réelles d'une équation bicarrée est :  
A. $2$  
B. $3$  
C. $4$  
D. $6$  
*Réponse correcte :* C — Si $X_1 > 0$ et $X_2 > 0$ sont distincts, on obtient $4$ solutions réelles.

**Question 6 :** Quelles sont les solutions de $x^{4} - 10x^{2} + 9 = 0$ ?  
A. $\{1 ; 9\}$  
B. $\{-3 ; -1 ; 1 ; 3\}$  
C. $\{-9 ; -1 ; 1 ; 9\}$  
D. $\{-3 ; 3\}$  
*Réponse correcte :* B — $X_1 = 1$ et $X_2 = 9$, d'où $x \in \{-3 ; -1 ; 1 ; 3\}$.

**Question 7 :** L'inéquation $x^{4} - 5x^{2} + 4 < 0$ a pour solution :  
A. $]1 ; 4[$  
B. $]-2 ; -1[ \cup ]1 ; 2[$  
C. $]-1 ; 1[$  
D. $]-\infty ; -2[ \cup ]2 ; +\infty[$  
*Réponse correcte :* B — $(x^{2} - 1)(x^{2} - 4) < 0 \Leftrightarrow 1 < x^{2} < 4$.

**Question 8 :** La somme des solutions réelles de toute équation bicarrée (lorsqu'elles existent) vaut toujours :  
A. $-\dfrac{b}{a}$  
B. $0$  
C. $1$  
D. $\dfrac{c}{a}$  
*Réponse correcte :* B — Les solutions viennent par paires opposées $(r ; -r)$, leur somme est donc toujours $0$.
