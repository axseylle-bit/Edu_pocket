# SÉQUENCE 19 : SUITES NUMÉRIQUES (PARTIE B : SUITES ARITHMÉTICO-GÉOMÉTRIQUES ET CONVERGENCE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Étudier une suite arithmético-géométrique** $u_{n+1} = au_n + b$ à l'aide d'une suite auxiliaire géométrique.
2. **Connaître la limite d'une suite géométrique** $(q^{n})$ selon les valeurs de $q$.
3. **Déterminer si une suite converge** ou diverge à l'aide des théorèmes de comparaison et des gendarmes.

---

## I. Activité préparatoire
Soit la suite $(u_n)$ définie par $u_0 = 1$ et $\forall n \in \mathbb{N},\; u_{n+1} = \dfrac{1}{2}u_n + 3$.
1. Résoudre l'équation $\ell = \dfrac{1}{2}\ell + 3$.
2. On pose $v_n = u_n - 6$. Montrer que $(v_n)$ est une suite géométrique dont on précisera la raison et le premier terme.
3. En déduire l'expression de $u_n$ en fonction de $n$, puis sa limite quand $n \to +\infty$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Suites arithmético-géométriques
Une suite définie par $u_{n+1} = a u_n + b$ (avec $a \neq 1$ et $b \neq 0$) est étudiée en introduisant la suite auxiliaire :
$$v_n = u_n - \ell \quad \text{où } \ell \text{ vérifie } \ell = a\ell + b \;\text{ (soit } \ell = \dfrac{b}{1 - a}\text{)}$$
Alors $(v_n)$ est **géométrique de raison $a$** : $v_n = v_0 a^{n}$, d'où $u_n = \ell + (u_0 - \ell)a^{n}$.

### 2. Convergence d'une suite géométrique $(q^{n})$
- Si $q > 1$ : $\lim_{n \to +\infty} q^{n} = +\infty$ (diverge).
- Si $q = 1$ : $\lim_{n \to +\infty} q^{n} = 1$ (converge vers $1$).
- Si $-1 < q < 1$ : $\lim_{n \to +\infty} q^{n} = 0$ (converge vers $0$).
- Si $q \le -1$ : $(q^{n})$ n'a pas de limite (diverge).

### 3. Théorèmes de convergence
- **Suite majorée / minorée :** $u_n \le M$ (majorée), $u_n \ge m$ (minorée).
- **Théorème des gendarmes :** Si à partir d'un certain rang $v_n \le u_n \le w_n$ et si $\lim v_n = \lim w_n = L$, alors $\lim u_n = L$.
- **Théorème de comparaison :** Si $u_n \ge v_n$ et $\lim v_n = +\infty$, alors $\lim u_n = +\infty$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $u_0 = 2$ et $u_{n+1} = 0{,}8 u_n + 4$. Exprimer $u_n$ en fonction de $n$ et trouver $\lim u_n$.  
**Corrigé :**  
$\ell = 0{,}8\ell + 4 \Rightarrow 0{,}2\ell = 4 \Rightarrow \ell = 20$.  
Posons $v_n = u_n - 20$. Alors $v_{n+1} = u_{n+1} - 20 = 0{,}8u_n + 4 - 20 = 0{,}8(u_n - 20) = 0{,}8 v_n$.  
$(v_n)$ est géométrique de raison $q = 0{,}8$ et $v_0 = 2 - 20 = -18$.  
Donc $v_n = -18 \times (0{,}8)^{n}$ et $u_n = 20 - 18 \times (0{,}8)^{n}$.  
Comme $-1 < 0{,}8 < 1$, $\lim (0{,}8)^{n} = 0$, donc $\lim_{n \to +\infty} u_n = 20$.

**Exercice 2 :** Déterminer $\lim_{n \to +\infty} \dfrac{\sin n}{n + 1}$.  
**Corrigé :** Pour tout $n \in \mathbb{N}$, $-1 \le \sin n \le 1$, donc $\dfrac{-1}{n + 1} \le \dfrac{\sin n}{n + 1} \le \dfrac{1}{n + 1}$.  
Or $\lim \dfrac{-1}{n + 1} = \lim \dfrac{1}{n + 1} = 0$. D'après le théorème des gendarmes, $\lim \dfrac{\sin n}{n + 1} = 0$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quelle est la limite de $(0{,}5)^{n}$ quand $n \to +\infty$ ?  
A. $+\infty$  
B. $1$  
C. $0$  
D. $0{,}5$  
*Réponse correcte :* C — Comme $-1 < 0{,}5 < 1$, $(0{,}5)^{n} \to 0$.

**Question 2 :** La suite $( (-2)^{n} )$ :  
A. Converge vers $0$  
B. Converge vers $-2$  
C. Tend vers $-\infty$  
D. N'a pas de limite  
*Réponse correcte :* D — Comme $q = -2 \le -1$, la suite oscille et diverge sans limite.

**Question 3 :** Pour étudier $u_{n+1} = 3u_n - 8$, on pose $v_n = u_n - \ell$ avec $\ell$ égal à :  
A. $4$  
B. $-4$  
C. $2$  
D. $8$  
*Réponse correcte :* A — $\ell = 3\ell - 8 \Rightarrow 2\ell = 8 \Rightarrow \ell = 4$.

**Question 4 :** Si $u_n = \dfrac{3n^{2} + 1}{2n^{2} - 5}$, alors $\lim_{n \to +\infty} u_n$ vaut :  
A. $+\infty$  
B. $0$  
C. $\dfrac{3}{2}$  
D. $-\dfrac{1}{5}$  
*Réponse correcte :* C — Quotient des termes de plus haut degré : $\dfrac{3n^{2}}{2n^{2}} = \dfrac{3}{2}$.

**Question 5 :** Si $u_n \ge n^{2}$ pour tout $n \ge 1$, alors :  
A. $(u_n)$ converge vers $0$  
B. $\lim u_n = +\infty$  
C. $(u_n)$ est majorée  
D. $(u_n)$ est constante  
*Réponse correcte :* B — Par comparaison avec $n^{2} \to +\infty$.

**Question 6 :** Si $2 - \dfrac{1}{n} \le u_n \le 2 + \dfrac{1}{n}$ pour $n \ge 1$, alors $(u_n)$ converge vers :  
A. $0$  
B. $1$  
C. $2$  
D. $+\infty$  
*Réponse correcte :* C — Par le théorème des gendarmes, les deux bornes tendent vers $2$.

**Question 7 :** La suite $u_n = 5 \times (1{,}02)^{n}$ :  
A. Converge vers $5$  
B. Converge vers $0$  
C. Tend vers $+\infty$  
D. Est décroissante  
*Réponse correcte :* C — $q = 1{,}02 > 1$ et $u_0 = 5 > 0$, donc $u_n \to +\infty$.

**Question 8 :** Une suite est dite convergente si :  
A. Elle est croissante  
B. Elle admet une limite finie $L \in \mathbb{R}$  
C. Elle tend vers $+\infty$  
D. Elle est positive  
*Réponse correcte :* B — Converger signifie posséder une limite réelle finie.
