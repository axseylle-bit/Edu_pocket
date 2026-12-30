# SÉQUENCE 27 : POLYNÔMES — FACTORISATION AVANCÉE

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Effectuer la division euclidienne** d'un polynôme $P(x)$ par $(x - \alpha)$.
2. **Factoriser un polynôme de degré $3$ ou $4$** par recherche de racines évidentes ($\pm 1, \pm 2, \pm 3$), par la méthode de **Horner** ou par **identification**.
3. **Résoudre des équations bicarrées** ($ax^{4} + bx^{2} + c = 0$) et étudier le signe d'un polynôme factorisé.

---

## I. Activité préparatoire
On donne $P(x) = x^{4} - 5x^{2} + 4$.
1. En posant $X = x^{2}$, transformer l'équation $P(x) = 0$ en une équation du second degré en $X$.
2. Résoudre en $X$, puis trouver toutes les valeurs réelles de $x$ et factoriser $P(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Division euclidienne d'un polynôme par $(x - \alpha)$
Pour tout polynôme $P$ de degré $n \ge 1$ et tout réel $\alpha$, il existe un unique polynôme $Q$ de degré $n - 1$ et un unique réel $r = P(\alpha)$ tels que :
$$P(x) = (x - \alpha) Q(x) + P(\alpha)$$
En particulier, $(x - \alpha)$ divise $P(x)$ si et seulement si $P(\alpha) = 0$.

### B. Équations bicarrées
Une équation de la forme $ax^{4} + bx^{2} + c = 0$ ($a \neq 0$) se résout en posant **$X = x^{2}$** ($X \ge 0$) :
1. On résout $aX^{2} + bX + c = 0$.
2. On ne conserve que les solutions $X \ge 0$, qui donnent $x = \sqrt{X}$ ou $x = -\sqrt{X}$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Factorisation de degré 3
Soit $P(x) = x^{3} - 4x^{2} + x + 6$.
1. Calculer $P(-1)$, puis factoriser $P(x)$ en produit de $3$ facteurs du 1er degré.
2. Résoudre $P(x) \ge 0$.

### Exercice 2 : Équation bicarrée
Résoudre dans $\mathbb{R}$ : $x^{4} - 3x^{2} - 4 = 0$.

---

## Corrigés détaillés

### Exercice 1
1. $P(-1) = -1 - 4 - 1 + 6 = 0$. Par division par $(x + 1)$ : $P(x) = (x + 1)(x^{2} - 5x + 6) = (x + 1)(x - 2)(x - 3)$.
2. Tableau de signes avec racines $-1$, $2$, $3$ : $P(x) \ge 0$ pour $x \in [-1 ; 2] \cup [3 ; +\infty[$.

### Exercice 2
On pose $X = x^{2} \ge 0$ : $X^{2} - 3X - 4 = 0 \Rightarrow \Delta = 25 \Rightarrow X_1 = -1$ (rejeté car $X \ge 0$) et $X_2 = 4 \Rightarrow x = -2$ ou $x = 2$. $S = \{-2 ; 2\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le reste de la division de $P(x)$ par $(x - 3)$ vaut toujours :  
A. $P(0)$  
B. $P(3)$  
C. $P(-3)$  
D. $0$  
*Réponse correcte :* B — D'après $P(x) = (x - 3)Q(x) + P(3)$.

**Question 2 :** Dans une équation bicarrée $ax^{4} + bx^{2} + c = 0$, si on pose $X = x^{2}$, quelles solutions $X$ garde-t-on ?  
A. Toutes  
B. Uniquement $X \ge 0$  
C. Uniquement $X < 0$  
D. Uniquement $X = 1$  
*Réponse correcte :* B — Un carré réel est toujours positif ou nul.

**Question 3 :** Si $P(x) = (x - 1)(x + 2)(x - 4)$, les racines de $P$ sont :  
A. $-1, 2, -4$  
B. $1, -2, 4$  
C. $1, 2, 4$  
D. $8$  
*Réponse correcte :* B — Valeurs qui annulent chaque facteur.

**Question 4 :** L'équation $x^{4} + 5x^{2} + 4 = 0$ admet dans $\mathbb{R}$ :  
A. $4$ solutions  
B. $2$ solutions  
C. $0$ solution ($S = \varnothing$)  
D. $1$ solution  
*Réponse correcte :* C — $x^{4} + 5x^{2} + 4 \ge 4 > 0$ pour tout $x \in \mathbb{R}$.

**Question 5 :** Quelle est la racine évidente de $P(x) = x^{3} - 7x + 6$ ?  
A. $0$  
B. $1$  
C. $-1$  
D. $3$  
*Réponse correcte :* B — $P(1) = 1 - 7 + 6 = 0$.

**Question 6 :** La factorisation complète de $x^{4} - 16$ dans $\mathbb{R}$ est :  
A. $(x^{2} - 4)(x^{2} + 4)$  
B. $(x - 2)(x + 2)(x^{2} + 4)$  
C. $(x - 2)^{2}(x + 2)^{2}$  
D. $(x - 4)(x + 4)$  
*Réponse correcte :* B — $x^{2} + 4$ n'a pas de racine réelle.

**Question 7 :** Le degré du quotient de la division de $P(x)$ (de degré $4$) par $(x - 2)$ est :  
A. $4$  
B. $3$  
C. $2$  
D. $5$  
*Réponse correcte :* B — $4 - 1 = 3$.

**Question 8 :** Si $P(x) = 2x^{3} + ax^{2} - 5x + 3$ est divisible par $(x - 1)$, alors $a$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. $2$  
*Réponse correcte :* A — $P(1) = 2 + a - 5 + 3 = a = 0$.
