# SÉQUENCE 6 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE A : DOMAINE ET EXTREMUMS)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Déterminer l'ensemble de définition $D_f$** d'une fonction numérique (polynôme, rationnelle, racine carrée).
2. **Lire et justifier les extremums** (maximum, minimum absolus ou relatifs) d'une fonction sur un intervalle.
3. **Comparer deux fonctions** ou étudier leur parité sur un domaine symétrique.

---

## I. Activité préparatoire
On considère les fonctions $f(x) = \dfrac{1}{x - 2}$ et $g(x) = \sqrt{x + 3}$.
1. Peut-on calculer $f(2)$ ? Peut-on calculer $g(-5)$ ?
2. Donner le plus grand ensemble de réels sur lequel $f$ est définie, puis celui sur lequel $g$ est définie.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Ensemble de définition $D_f$
L'ensemble de définition $D_f$ d'une fonction $f$ est l'ensemble des réels $x$ pour lesquels $f(x)$ peut être calculé :
- **Polynôme :** $D_f = \mathbb{R}$.
- **Quotient $\dfrac{N(x)}{D(x)}$ :** il faut impérativement **$D(x) \neq 0$**.
- **Racine carrée $\sqrt{A(x)}$ :** il faut impérativement **$A(x) \ge 0$**.

### 2. Extremums d'une fonction sur un intervalle $I$
- **Maximum :** $M = f(x_0)$ est le maximum de $f$ sur $I$ si $\forall x \in I,\; f(x) \le M$.
- **Minimum :** $m = f(x_1)$ est le minimum de $f$ sur $I$ si $\forall x \in I,\; f(x) \ge m$.
- Un extremum est **relatif (local)** s'il est valable sur un intervalle ouvert autour de $x_0$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer $D_f$ pour $f(x) = \dfrac{2x + 1}{x^{2} - 9}$ et $D_g$ pour $g(x) = \sqrt{6 - 2x}$.  
**Corrigé :**  
- $x^{2} - 9 = 0 \iff x = 3$ ou $x = -3$, donc $D_f = \mathbb{R} \setminus \{-3 ; 3\}$.  
- $6 - 2x \ge 0 \iff 2x \le 6 \iff x \le 3$, donc $D_g = ]-\infty ; 3]$.

**Exercice 2 :** Montrer que $f(x) = 5 - (x - 1)^{2}$ admet un maximum sur $\mathbb{R}$ égal à $5$.  
**Corrigé :** Pour tout $x \in \mathbb{R}$, $(x - 1)^{2} \ge 0$, donc $-(x - 1)^{2} \le 0$ et $f(x) \le 5$. Comme $f(1) = 5$, le maximum de $f$ sur $\mathbb{R}$ est $5$ (atteint en $x = 1$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble de définition de $f(x) = \dfrac{3x}{x - 7}$ est :  
A. $\mathbb{R}$  
B. $\mathbb{R} \setminus \{7\}$  
C. $\mathbb{R} \setminus \{0\}$  
D. $]7 ; +\infty[$  
*Réponse correcte :* B — Le dénominateur $x - 7$ ne doit pas être nul.

**Question 2 :** L'ensemble de définition de $g(x) = \sqrt{x + 4}$ est :  
A. $[4 ; +\infty[$  
B. $[-4 ; +\infty[$  
C. $]-4 ; +\infty[$  
D. $\mathbb{R} \setminus \{-4\}$  
*Réponse correcte :* B — $x + 4 \ge 0 \iff x \ge -4$.

**Question 3 :** Quel est le domaine de définition de $f(x) = 4x^{3} - 2x + 1$ ?  
A. $[0 ; +\infty[$  
B. $\mathbb{R}^{*}$  
C. $\mathbb{R}$  
D. $[-1 ; 1]$  
*Réponse correcte :* C — Tout polynôme est défini sur $\mathbb{R}$.

**Question 4 :** Si $\forall x \in [-2 ; 5],\; f(x) \ge -3$ et $f(1) = -3$, alors $-3$ est :  
A. Le maximum de $f$ sur $[-2 ; 5]$  
B. Le minimum de $f$ sur $[-2 ; 5]$  
C. Une valeur interdite  
D. La dérivée de $f$  
*Réponse correcte :* B — Toutes les images sont $\ge -3$ et $-3$ est atteint en $x = 1$.

**Question 5 :** L'ensemble de définition de $h(x) = \dfrac{1}{\sqrt{x}}$ est :  
A. $[0 ; +\infty[$  
B. $]0 ; +\infty[$  
C. $\mathbb{R}^{*}$  
D. $\mathbb{R}$  
*Réponse correcte :* B — Il faut $x \ge 0$ (racine) et $x \neq 0$ (dénominateur), donc $x > 0$.

**Question 6 :** Le minimum sur $\mathbb{R}$ de $f(x) = (x + 2)^{2} + 3$ vaut :  
A. $-2$  
B. $3$  
C. $2$  
D. $7$  
*Réponse correcte :* B — $(x + 2)^{2} \ge 0 \implies f(x) \ge 3$, atteint en $x = -2$.

**Question 7 :** Quelles sont les valeurs interdites de $f(x) = \dfrac{x + 1}{x(x - 5)}$ ?  
A. $-1$ et $5$  
B. $0$ et $5$  
C. $0$ et $-1$  
D. $5$ uniquement  
*Réponse correcte :* B — $x(x - 5) = 0 \iff x = 0$ ou $x = 5$.

**Question 8 :** La fonction $f(x) = x^{2}$ sur $[-3 ; 2]$ a pour maximum :  
A. $4$  
B. $9$  
C. $0$  
D. $5$  
*Réponse correcte :* B — $f(-3) = 9$ est supérieur à $f(2) = 4$.
