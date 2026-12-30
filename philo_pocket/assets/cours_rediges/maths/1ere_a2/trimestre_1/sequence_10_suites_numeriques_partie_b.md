# SÉQUENCE 10 : SUITES NUMÉRIQUES (PARTIE B : MONOTONIE ET LIMITE INTUITIVE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Déterminer le sens de variation** d'une suite numérique (signe de $u_{n+1} - u_n$ ou comparaison de $\dfrac{u_{n+1}}{u_n}$ à $1$).
2. **Comprendre intuitivement la notion de limite** d'une suite (convergence vers un réel $L$, divergence).
3. **Identifier le comportement asymptotique** de suites simples ($a + \dfrac{b}{n}$, $n^{2}$, $(-1)^{n}$).

---

## I. Activité préparatoire
Soit $u_n = 1 + \dfrac{1}{n + 1}$ pour tout $n \in \mathbb{N}$.
1. Calculer $u_0, u_1, u_2, u_3$ et $u_{n+1} - u_n$. La suite est-elle croissante ou décroissante ?
2. De quelle valeur se rapproche $u_n$ quand $n$ devient très grand ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Sens de variation d'une suite
- $(u_n)$ est **croissante** si $\forall n,\; u_{n+1} - u_n \ge 0$ (c'est-à-dire $u_{n+1} \ge u_n$).
- $(u_n)$ est **décroissante** si $\forall n,\; u_{n+1} - u_n \le 0$ (c'est-à-dire $u_{n+1} \le u_n$).
- Si $u_n > 0$, $(u_n)$ est croissante $\iff \dfrac{u_{n+1}}{u_n} \ge 1$ ; décroissante $\iff \dfrac{u_{n+1}}{u_n} \le 1$.

### 2. Notion intuitive de limite d'une suite
- **Convergence :** $(u_n)$ converge vers $L \in \mathbb{R}$ si $u_n$ se rapproche arbitrairement près de $L$ lorsque $n \to +\infty$ (ex. $\lim_{n \to +\infty} \dfrac{1}{n} = 0$).
- **Divergence :** $(u_n)$ diverge si elle tend vers $\pm\infty$ (ex. $u_n = n^{2} \to +\infty$) ou si elle n'a pas de limite (ex. $u_n = (-1)^{n}$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier le sens de variation de $u_n = 3n - 7$ et de $v_n = \dfrac{1}{n + 2}$ ($n \ge 0$).  
**Corrigé :**  
- $u_{n+1} - u_n = [3(n + 1) - 7] - (3n - 7) = 3 > 0$ : $(u_n)$ est strictement croissante (et $\lim u_n = +\infty$).  
- $v_{n+1} - v_n = \dfrac{1}{n + 3} - \dfrac{1}{n + 2} = \dfrac{-1}{(n + 3)(n + 2)} < 0$ : $(v_n)$ est strictement décroissante (et $\lim v_n = 0$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour montrer que $(u_n)$ est décroissante, on vérifie que :  
A. $u_{n+1} - u_n \ge 0$  
B. $u_{n+1} - u_n \le 0$  
C. $u_n \le 0$  
D. $u_n \to 0$  
*Réponse correcte :* B — Chaque terme est inférieur ou égal au précédent.

**Question 2 :** La suite $u_n = 2n + 5$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Convergente  
*Réponse correcte :* A — $u_{n+1} - u_n = 2 > 0$.

**Question 3 :** Quelle est la limite de $u_n = 7 - \dfrac{2}{n}$ quand $n \to +\infty$ ?  
A. $0$  
B. $-2$  
C. $7$  
D. $+\infty$  
*Réponse correcte :* C — $\dfrac{2}{n} \to 0$, donc $u_n \to 7$.

**Question 4 :** La suite $u_n = (-1)^{n}$ :  
A. Converge vers $1$  
B. Converge vers $0$  
C. Diverge (n'a pas de limite)  
D. Tend vers $+\infty$  
*Réponse correcte :* C — Elle alterne entre $1$ et $-1$ sans se stabiliser.

**Question 5 :** Si $u_n > 0$ et $\dfrac{u_{n+1}}{u_n} = 1{,}2$, alors $(u_n)$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Convergente vers $1{,}2$  
*Réponse correcte :* A — $\dfrac{u_{n+1}}{u_n} > 1$ et $u_n > 0 \implies u_{n+1} > u_n$.

**Question 6 :** La limite de $u_n = 3n + 10$ quand $n \to +\infty$ est :  
A. $10$  
B. $3$  
C. $+\infty$  
D. $0$  
*Réponse correcte :* C — $3n + 10$ grandit indéfiniment.

**Question 7 :** Si $u_{n+1} = u_n$, alors $(u_n)$ est :  
A. Croissante uniquement  
B. Constante  
C. Nulle  
D. Divergente  
*Réponse correcte :* B — Tous les termes sont égaux à $u_0$.

**Question 8 :** Une suite convergente a toujours :  
A. Une limite infinie  
B. Une limite réelle finie $L$  
C. Tous ses termes négatifs  
D. Une raison $r$  
*Réponse correcte :* B — Convergence = limite finie.
