# SÉQUENCE 17 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE B : PARITÉ, VARIATIONS, EXTRÉMUMS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Étudier la parité d'une fonction** (paire, impaire) et interpréter la symétrie de sa courbe $\mathcal{C}_f$.
2. **Définir et étudier le sens de variation** d'une fonction sur un intervalle (croissante, décroissante, constante) à l'aide du **taux de variation**.
3. **Identifier un extremum** (maximum, minimum) sur un intervalle et dresser un tableau de variations.

---

## I. Activité préparatoire
Soit $f$ la fonction définie sur $\mathbb{R}$ par $f(x) = x^{2} - 4$.
1. Comparer $f(-x)$ et $f(x)$ pour tout $x \in \mathbb{R}$. Quelle symétrie possède la courbe $\mathcal{C}_f$ ?
2. Pour $0 \le a < b$, comparer $f(a)$ et $f(b)$ en calculant $f(b) - f(a) = (b - a)(b + a)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Parité d'une fonction
Un ensemble $D_f \subset \mathbb{R}$ est **symétrique par rapport à $0$** si $\forall x \in D_f,\; -x \in D_f$.
- **Fonction paire :** $D_f$ est symétrique par rapport à $0$ et $\forall x \in D_f,\; f(-x) = f(x)$.  
  *Graphiquement :* $\mathcal{C}_f$ est symétrique par rapport à l'**axe des ordonnées** $(Oy)$.
- **Fonction impaire :** $D_f$ est symétrique par rapport à $0$ et $\forall x \in D_f,\; f(-x) = -f(x)$.  
  *Graphiquement :* $\mathcal{C}_f$ est symétrique par rapport à l'**origine $O$**.

### B. Sens de variation et taux de variation
Soit $f$ définie sur un intervalle $I$. Pour tous $a, b \in I$ avec $a \neq b$, le **taux de variation** de $f$ entre $a$ et $b$ est :
$$T(a, b) = \dfrac{f(b) - f(a)}{b - a}$$
- $f$ est **croissante** sur $I$ si $\forall a, b \in I,\; a < b \Rightarrow f(a) \le f(b)$ (soit $T(a, b) \ge 0$).
- $f$ est **décroissante** sur $I$ si $\forall a, b \in I,\; a < b \Rightarrow f(a) \ge f(b)$ (soit $T(a, b) \le 0$).

### C. Extremums (Maximum et minimum)
- $M = f(x_0)$ est le **maximum** de $f$ sur $I$ si $\forall x \in I,\; f(x) \le M$.
- $m = f(x_1)$ est le **minimum** de $f$ sur $I$ si $\forall x \in I,\; f(x) \ge m$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Étude de parité
Étudier la parité des fonctions suivantes :
1. $f(x) = 3x^{4} - x^{2} + 1$ sur $\mathbb{R}$
2. $g(x) = \dfrac{x}{x^{2} + 1}$ sur $\mathbb{R}$
3. $h(x) = x^{2} + x$ sur $\mathbb{R}$

### Exercice 2 : Sens de variation par le taux de variation
Soit $f(x) = \dfrac{2}{x - 1}$ définie sur $]1 ; +\infty[$.
1. Calculer le taux de variation $T(a, b) = \dfrac{f(b) - f(a)}{b - a}$ pour $a \neq b$ dans $]1 ; +\infty[$.
2. En déduire le sens de variation de $f$ sur $]1 ; +\infty[$.

---

## Corrigés détaillés

### Exercice 1
1. $D_f = \mathbb{R}$ (symétrique). $f(-x) = 3(-x)^{4} - (-x)^{2} + 1 = 3x^{4} - x^{2} + 1 = f(x)$ : $f$ est **paire**.
2. $D_g = \mathbb{R}$ (symétrique). $g(-x) = \dfrac{-x}{(-x)^{2} + 1} = -\dfrac{x}{x^{2} + 1} = -g(x)$ : $g$ est **impaire**.
3. $h(1) = 2$ et $h(-1) = 0$. Comme $h(-1) \neq h(1)$ et $h(-1) \neq -h(1)$, $h$ n'est **ni paire ni impaire**.

### Exercice 2
1. $f(b) - f(a) = \dfrac{2}{b - 1} - \dfrac{2}{a - 1} = \dfrac{2(a - 1) - 2(b - 1)}{(b - 1)(a - 1)} = \dfrac{-2(b - a)}{(b - 1)(a - 1)}$.  
   En divisant par $b - a \neq 0$, on obtient $T(a, b) = \dfrac{-2}{(a - 1)(b - 1)}$.
2. Pour $a, b \in ]1 ; +\infty[$, $a - 1 > 0$ et $b - 1 > 0$, donc $T(a, b) < 0$. Ainsi $f$ est **strictement décroissante** sur $]1 ; +\infty[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La courbe d'une fonction paire est symétrique par rapport :  
A. À l'origine $O$  
B. À l'axe des abscisses $(Ox)$  
C. À l'axe des ordonnées $(Oy)$  
D. À la droite $y = x$  
*Réponse correcte :* C — $f(-x) = f(x)$ correspond à une symétrie par rapport à $(Oy)$.

**Question 2 :** Si $f$ est impaire et $0 \in D_f$, alors $f(0)$ vaut nécessairement :  
A. $1$  
B. $-1$  
C. $0$  
D. Quelconque  
*Réponse correcte :* C — $f(-0) = -f(0) \Rightarrow f(0) = -f(0) \Rightarrow 2f(0) = 0 \Rightarrow f(0) = 0$.

**Question 3 :** Si le taux de variation $\dfrac{f(b) - f(a)}{b - a} > 0$ pour tous $a \neq b$ dans $I$, alors $f$ est :  
A. Strictement décroissante sur $I$  
B. Strictement croissante sur $I$  
C. Constante sur $I$  
D. Paire  
*Réponse correcte :* B — Un taux de variation positif signifie que $f(b) - f(a)$ et $b - a$ ont le même signe.

**Question 4 :** La fonction $f(x) = x^{3} - 2x$ est :  
A. Paire  
B. Impaire  
C. Ni paire ni impaire  
D. Constante  
*Réponse correcte :* B — $f(-x) = -x^{3} + 2x = -f(x)$.

**Question 5 :** Sur $[0 ; +\infty[$, le minimum de $f(x) = (x - 3)^{2} + 5$ est :  
A. $3$  
B. $5$ (atteint en $x = 3$)  
C. $-3$  
D. $14$  
*Réponse correcte :* B — $(x - 3)^{2} \ge 0 \Rightarrow f(x) \ge 5$, égalité pour $x = 3$.

**Question 6 :** Une fonction définie sur $[-2 ; 5]$ peut-elle être paire ?  
A. Oui  
B. Non, car $[-2 ; 5]$ n'est pas symétrique par rapport à $0$  
C. Oui si $f(0) = 0$  
D. Toujours  
*Réponse correcte :* B — $4 \in [-2 ; 5]$ mais $-4 \notin [-2 ; 5]$.

**Question 7 :** Si $f$ est décroissante sur $[1 ; 4]$, alors :  
A. $f(2) \le f(3)$  
B. $f(2) \ge f(3)$  
C. $f(4) \ge f(1)$  
D. $f$ est négative  
*Réponse correcte :* B — Une fonction décroissante renverse l'ordre.

**Question 8 :** La courbe d'une fonction impaire est symétrique par rapport :  
A. À l'axe $(Oy)$  
B. À l'axe $(Ox)$  
C. À l'origine $O$  
D. À la droite $y = 1$  
*Réponse correcte :* C — $(-x ; -f(x))$ est le symétrique de $(x ; f(x))$ par rapport à $O$.
