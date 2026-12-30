# SÉQUENCE 27 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE G : VARIABLES ALÉATOIRES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Modéliser le résultat numérique d'une expérience aléatoire** par une variable aléatoire $X$.
2. **Déterminer les valeurs prises par $X$** et établir sa **loi de probabilité** sous forme de tableau.
3. **Vérifier la validité d'une loi de probabilité** ($\sum p_i = 1$) et calculer $P(X \ge k)$ ou $P(a \le X \le b)$.

---

## I. Activité préparatoire
On lance deux fois de suite une pièce équilibrée. On gagne $500\text{ FCFA}$ par « Face » obtenu et on perd $200\text{ FCFA}$ par « Pile » obtenu. On note $X$ le gain algébrique du joueur.
1. Quelles sont les valeurs possibles de $X$ ?
2. Calculer la probabilité associée à chaque valeur de $X$ et vérifier que leur somme vaut $1$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition d'une variable aléatoire
Soit $\Omega$ l'univers d'une expérience aléatoire. Une **variable aléatoire** $X$ est une fonction définie sur $\Omega$ à valeurs dans $\mathbb{R}$ (elle associe un nombre réel à chaque issue).
- L'événement $\{X = x_i\}$ (noté $X = x_i$) regroupe toutes les issues de $\Omega$ donnant la valeur $x_i$.

### 2. Loi de probabilité d'une variable aléatoire
Si $X$ prend les valeurs $\{x_1 ; x_2 ; \dots ; x_n\}$, définir la **loi de probabilité** de $X$ consiste à déterminer pour chaque $i$ la probabilité $p_i = P(X = x_i)$ :

| $x_i$ | $x_1$ | $x_2$ | $\dots$ | $x_n$ | Total |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $P(X = x_i)$ | $p_1$ | $p_2$ | $\dots$ | $p_n$ | $1$ |

**Condition fondamentale :** $\forall i,\; 0 \le p_i \le 1$ et $\sum_{i=1}^{n} p_i = 1$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une urne contient $3$ boules gagnantes et $2$ boules perdantes. Le tirage d'une boule gagnante rapporte $1\,000\text{ FCFA}$, celui d'une perdante fait perdre $500\text{ FCFA}$. On tire simultanément $2$ boules. Soit $X$ le gain algébrique. Établir la loi de probabilité de $X$.  
**Corrigé :** $\text{Card}(\Omega) = \binom{5}{2} = 10$.  
- $2$ perdantes : gain $-1\,000$ ; $P(X = -1\,000) = \dfrac{\binom{2}{2}}{10} = \dfrac{1}{10}$.  
- $1$ gagnante et $1$ perdante : gain $1\,000 - 500 = 500$ ; $P(X = 500) = \dfrac{\binom{3}{1}\binom{2}{1}}{10} = \dfrac{6}{10}$.  
- $2$ gagnantes : gain $2\,000$ ; $P(X = 2\,000) = \dfrac{\binom{3}{2}}{10} = \dfrac{3}{10}$.  
Vérification : $\dfrac{1}{10} + \dfrac{6}{10} + \dfrac{3}{10} = \dfrac{10}{10} = 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un tableau de loi de probabilité, la somme de toutes les probabilités $p_i$ vaut toujours :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. $n$  
*Réponse correcte :* C — Les événements $(X = x_i)$ forment une partition de $\Omega$.

**Question 2 :** Soit la loi de $X$ : $P(X = -1) = 0{,}2$, $P(X = 0) = 0{,}5$, $P(X = 2) = a$. Que vaut $a$ ?  
A. $0{,}2$  
B. $0{,}3$  
C. $0{,}7$  
D. $1$  
*Réponse correcte :* B — $a = 1 - (0{,}2 + 0{,}5) = 0{,}3$.

**Question 3 :** Avec la loi de la question 2, que vaut $P(X \ge 0)$ ?  
A. $0{,}5$  
B. $0{,}8$  
C. $0{,}3$  
D. $0{,}7$  
*Réponse correcte :* B — $P(X = 0) + P(X = 2) = 0{,}5 + 0{,}3 = 0{,}8$.

**Question 4 :** On lance un dé à $6$ faces : on gagne $100\text{ FCFA}$ si le résultat est pair, on perd $50\text{ FCFA}$ sinon. Quelles valeurs prend $X$ ?  
A. $\{1 ; 2 ; 3 ; 4 ; 5 ; 6\}$  
B. $\{-50 ; 100\}$  
C. $\{50 ; 100\}$  
D. $\{0 ; 100\}$  
*Réponse correcte :* B — Un gain algébrique peut être négatif (perte) ou positif.

**Question 5 :** Si $P(X = 1) = \dfrac{1}{4}$, $P(X = 2) = \dfrac{1}{2}$ et $P(X = 3) = \dfrac{1}{4}$, que vaut $P(X < 3)$ ?  
A. $\dfrac{1}{4}$  
B. $\dfrac{3}{4}$  
C. $\dfrac{1}{2}$  
D. $1$  
*Réponse correcte :* B — $P(X = 1) + P(X = 2) = \dfrac{1}{4} + \dfrac{1}{2} = \dfrac{3}{4}$.

**Question 6 :** Une variable aléatoire est une fonction qui associe à chaque issue de $\Omega$ :  
A. Une lettre  
B. Un nombre réel  
C. Un ensemble  
D. Une probabilité négative  
*Réponse correcte :* B — $X : \Omega \to \mathbb{R}$.

**Question 7 :** Peut-on avoir $P(X = 4) = -0{,}1$ dans une loi de probabilité ?  
A. Oui, si $x_i < 0$  
B. Non, une probabilité est toujours comprise entre $0$ et $1$  
C. Oui, si la somme vaut $1$  
D. Seulement pour les jeux de hasard  
*Réponse correcte :* B — $0 \le P(X = x_i) \le 1$ impérativement.

**Question 8 :** On lance $3$ fois une pièce et on note $X$ le nombre de « Pile ». L'ensemble des valeurs de $X$ est :  
A. $\{1 ; 2 ; 3\}$  
B. $\{0 ; 1 ; 2 ; 3\}$  
C. $\{0 ; 1\}$  
D. $\{0 ; 1 ; 2\}$  
*Réponse correcte :* B — On peut obtenir $0, 1, 2$ ou $3$ fois « Pile ».
