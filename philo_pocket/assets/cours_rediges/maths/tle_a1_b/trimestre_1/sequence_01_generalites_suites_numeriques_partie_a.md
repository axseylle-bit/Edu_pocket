# SÉQUENCE 1 : GÉNÉRALITÉS SUR LES SUITES NUMÉRIQUES (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 (Semaine 3 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Distinguer les deux modes de génération d'une suite** : par formule explicite ($u_n = f(n)$) et par relation de récurrence ($u_{n+1} = g(u_n)$ avec premier terme).
2. **Calculer les premiers termes d'une suite** et représenter graphiquement une suite.
3. **Étudier le sens de variation d'une suite** (croissante, décroissante, constante) à l'aide du signe de $u_{n+1} - u_n$ ou en comparant $\dfrac{u_{n+1}}{u_n}$ à $1$ lorsque tous les termes sont strictement positifs.

---

## I. Activité préparatoire
Le loyer mensuel d'un studio à **Franceville** est de $100\,000\text{ FCFA}$ en 2026 ($u_0 = 100\,000$). Chaque année, il augmente de $5\,000\text{ FCFA}$.
1. Calculer $u_1$, $u_2$ et $u_3$.
2. Exprimer $u_{n+1}$ en fonction de $u_n$, puis exprimer $u_n$ en fonction de $n$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et modes de génération
Une **suite numérique** $(u_n)$ est une fonction définie sur $\mathbb{N}$ (ou sur une partie $\mathbb{N}_{\ge n_0} = \{n \in \mathbb{N} \mid n \ge n_0\}$) à valeurs dans $\mathbb{R}$. Le réel $u_n$ est le **terme d'indice $n$** (ou terme général).
- **Suite définie par une formule explicite :** $u_n = f(n)$ pour tout $n \ge n_0$. On peut calculer directement n'importe quel terme sans connaître les précédents.
  *Exemple :* $u_n = 3n^{2} - 1 \Rightarrow u_{10} = 3(10)^{2} - 1 = 299$.
- **Suite définie par récurrence :** On donne le premier terme $u_0$ (ou $u_1$) et une relation permettant de passer d'un terme au suivant : $u_{n+1} = g(u_n)$.
  *Exemple :* $u_0 = 2$ et $u_{n+1} = 3u_n - 1 \Rightarrow u_1 = 5$, $u_2 = 14$.

### B. Sens de variation d'une suite
Soit $(u_n)$ une suite définie à partir du rang $n_0$ :
- $(u_n)$ est **croissante** si, pour tout $n \ge n_0$, $u_{n+1} \ge u_n$ (soit $u_{n+1} - u_n \ge 0$).
- $(u_n)$ est **décroissante** si, pour tout $n \ge n_0$, $u_{n+1} \le u_n$ (soit $u_{n+1} - u_n \le 0$).
- $(u_n)$ est **constante** si, pour tout $n \ge n_0$, $u_{n+1} = u_n$.

**Méthodes d'étude du sens de variation :**
1. **Étudier le signe de $u_{n+1} - u_n$** (méthode générale).
2. **Comparer $\dfrac{u_{n+1}}{u_n}$ à $1$** (uniquement si $u_n > 0$ pour tout $n \ge n_0$) : si $\dfrac{u_{n+1}}{u_n} \ge 1$, la suite est croissante ; si $\dfrac{u_{n+1}}{u_n} \le 1$, elle est décroissante.
3. **Étudier les variations de $f$** sur $[0 ; +\infty[$ lorsque $u_n = f(n)$ : si $f$ est croissante sur $[0 ; +\infty[$, alors $(u_n)$ est croissante.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calcul de termes et variation
Soit $(u_n)$ définie sur $\mathbb{N}$ par $u_n = \dfrac{2n + 1}{n + 1}$.
1. Calculer $u_0$, $u_1$ et $u_2$.
2. Étudier le sens de variation de $(u_n)$ en calculant $u_{n+1} - u_n$.

**Corrigé :**
1. $u_0 = 1$, $u_1 = \dfrac{3}{2}$, $u_2 = \dfrac{5}{3}$.
2. Pour tout $n \in \mathbb{N}$ :
   $$u_{n+1} - u_n = \dfrac{2(n + 1) + 1}{(n + 1) + 1} - \dfrac{2n + 1}{n + 1} = \dfrac{2n + 3}{n + 2} - \dfrac{2n + 1}{n + 1} = \dfrac{(2n + 3)(n + 1) - (2n + 1)(n + 2)}{(n + 2)(n + 1)}$$
   $$u_{n+1} - u_n = \dfrac{(2n^{2} + 5n + 3) - (2n^{2} + 5n + 2)}{(n + 2)(n + 1)} = \dfrac{1}{(n + 2)(n + 1)} > 0$$
   Donc la suite $(u_n)$ est strictement croissante sur $\mathbb{N}$.

### Exercice 2 : Suite à termes positifs
Soit $(v_n)$ définie pour $n \ge 1$ par $v_n = \dfrac{2^{n}}{n}$. Étudier son sens de variation.

**Corrigé :**
Pour tout $n \ge 1$, $v_n > 0$. On calcule le quotient :
$$\dfrac{v_{n+1}}{v_n} = \dfrac{2^{n+1}}{n + 1} \times \dfrac{n}{2^{n}} = \dfrac{2n}{n + 1}$$
Or $2n - (n + 1) = n - 1 \ge 0$ pour tout $n \ge 1$, donc $2n \ge n + 1$, soit $\dfrac{v_{n+1}}{v_n} \ge 1$. La suite $(v_n)$ est croissante pour $n \ge 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Soit $u_0 = 3$ et $u_{n+1} = 2u_n - 5$. Que vaut $u_2$ ?  
A. $1$  
B. $-3$  
C. $3$  
D. $-1$  
*Réponse correcte :* B — *Explication :* $u_1 = 2(3) - 5 = 1$, puis $u_2 = 2(1) - 5 = -3$.

**Question 2 :** Si $u_{n+1} - u_n = -\dfrac{1}{n + 1}$ pour tout $n \in \mathbb{N}$, alors la suite $(u_n)$ est :  
A. Croissante  
B. Strictement décroissante  
C. Constante  
D. Non monotone  
*Réponse correcte :* B — *Explication :* $-\dfrac{1}{n + 1} < 0$ pour tout $n \in \mathbb{N}$.
