# SÉQUENCE 9 : SUITES NUMÉRIQUES (PARTIE B : SENS DE VARIATION ET LIMITE INTUITIVE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Étudier le sens de variation d'une suite** en calculant le signe de $u_{n+1} - u_n$ (ou en comparant $\dfrac{u_{n+1}}{u_n}$ à $1$).
2. **Connaître la notion intuitive de limite** d'une suite (convergence vers un réel $L$, divergence vers $+\infty$ ou $-\infty$).
3. **Interpréter graphiquement** l'évolution d'une suite.

---

## I. Activité préparatoire
Soient deux suites : $u_n = 2 + \dfrac{1}{n + 1}$ et $v_n = 3n - 1$ pour $n \in \mathbb{N}$.
1. Calculer $u_{n+1} - u_n$ et $v_{n+1} - v_n$. Quel est leur signe ?
2. Calculer $u_{100}$, $u_{10\,000}$, puis $v_{100}$, $v_{10\,000}$. Vers quelle valeur tend chacune de ces suites quand $n$ devient très grand ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Sens de variation d'une suite
- $(u_n)$ est **croissante** (à partir du rang $n_0$) si $\forall n \ge n_0,\; u_{n+1} - u_n \ge 0$ (c'est-à-dire $u_{n+1} \ge u_n$).
- $(u_n)$ est **décroissante** (à partir du rang $n_0$) si $\forall n \ge n_0,\; u_{n+1} - u_n \le 0$ (c'est-à-dire $u_{n+1} \le u_n$).
- $(u_n)$ est **constante** si $\forall n \ge n_0,\; u_{n+1} = u_n$.
- *Méthode par quotient :* Si $u_n > 0$ pour tout $n$, $(u_n)$ est croissante si $\dfrac{u_{n+1}}{u_n} \ge 1$ et décroissante si $\dfrac{u_{n+1}}{u_n} \le 1$.

### 2. Approche intuitive de la limite d'une suite
- **Suite convergente :** On dit que $(u_n)$ converge vers un réel $L$ (noté $\lim_{n \to +\infty} u_n = L$) si $u_n$ se rapproche arbitrairement près de $L$ lorsque $n$ devient très grand.  
  *Exemple :* $\lim_{n \to +\infty} \dfrac{1}{n} = 0$ ; $\lim_{n \to +\infty} \left(5 - \dfrac{1}{n^{2}}\right) = 5$.
- **Suite divergente :** Une suite qui ne converge pas vers un réel fini diverge (soit vers $+\infty$ ou $-\infty$, soit sans limite comme $(-1)^{n}$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier le sens de variation de $u_n = n^{2} + 3n$ pour $n \in \mathbb{N}$.  
**Corrigé :**  
$u_{n+1} - u_n = [(n + 1)^{2} + 3(n + 1)] - (n^{2} + 3n) = n^{2} + 2n + 1 + 3n + 3 - n^{2} - 3n = 2n + 4$.  
Pour tout $n \in \mathbb{N}$, $2n + 4 > 0$, donc $(u_n)$ est **strictement croissante**.

**Exercice 2 :** Étudier les variations de $v_n = \dfrac{2^{n}}{n + 1}$ ($n \ge 0$) par le quotient.  
**Corrigé :** $v_n > 0$ pour tout $n \ge 0$.  
$\dfrac{v_{n+1}}{v_n} = \dfrac{2^{n+1}}{n + 2} \times \dfrac{n + 1}{2^{n}} = \dfrac{2n + 2}{n + 2}$.  
Comparons à $1$ : $\dfrac{2n + 2}{n + 2} - 1 = \dfrac{n}{n + 2} \ge 0$, donc $\dfrac{v_{n+1}}{v_n} \ge 1$ : $(v_n)$ est croissante.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour montrer qu'une suite $(u_n)$ est croissante, on montre que pour tout $n$ :  
A. $u_{n+1} - u_n \le 0$  
B. $u_{n+1} - u_n \ge 0$  
C. $u_n \ge 0$  
D. $u_n \to +\infty$  
*Réponse correcte :* B — $u_{n+1} \ge u_n \Leftrightarrow u_{n+1} - u_n \ge 0$.

**Question 2 :** Soit $u_n = -5n + 10$. La suite $(u_n)$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Alternée  
*Réponse correcte :* B — $u_{n+1} - u_n = -5 < 0$.

**Question 3 :** Quelle est la limite de $u_n = 4 + \dfrac{3}{n}$ quand $n \to +\infty$ ?  
A. $0$  
B. $3$  
C. $4$  
D. $+\infty$  
*Réponse correcte :* C — $\dfrac{3}{n} \to 0$, donc $u_n \to 4$.

**Question 4 :** La suite $u_n = (-1)^{n}$ est :  
A. Convergente vers $0$  
B. Convergente vers $1$  
C. Divergente (sans limite)  
D. Croissante  
*Réponse correcte :* C — Elle alterne indéfiniment entre $1$ et $-1$.

**Question 5 :** Si $u_n > 0$ et $\dfrac{u_{n+1}}{u_n} = 0{,}8$, alors $(u_n)$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Négative  
*Réponse correcte :* B — Comme $\dfrac{u_{n+1}}{u_n} < 1$ et $u_n > 0$, $u_{n+1} < u_n$.

**Question 6 :** La limite de $u_n = n^{2} - 100$ quand $n \to +\infty$ est :  
A. $-100$  
B. $0$  
C. $+\infty$  
D. $-\infty$  
*Réponse correcte :* C — $n^{2}$ tend vers $+\infty$.

**Question 7 :** Une suite $(u_n)$ est dite convergente si :  
A. Elle est croissante  
B. Elle admet une limite finie $L \in \mathbb{R}$  
C. Elle tend vers $+\infty$  
D. Tous ses termes sont positifs  
*Réponse correcte :* B — Converger signifie tendre vers un nombre réel fini.

**Question 8 :** Si $u_{n+1} = u_n - \dfrac{1}{n + 1}$, alors la suite $(u_n)$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Convergente vers $1$  
*Réponse correcte :* B — $u_{n+1} - u_n = -\dfrac{1}{n + 1} < 0$.
