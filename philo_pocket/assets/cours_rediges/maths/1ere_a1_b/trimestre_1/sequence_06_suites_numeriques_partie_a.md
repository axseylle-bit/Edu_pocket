# SÉQUENCE 6 : SUITES NUMÉRIQUES (PARTIE A : DÉFINITION ET MODES DE GÉNÉRATION)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Comprendre la notion de suite numérique** et manipuler la notation indicielle ($u_n$, $u_{n+1}$, $u_0$).
2. **Calculer les premiers termes** d'une suite définie de façon explicite ($u_n = f(n)$).
3. **Calculer les premiers termes** d'une suite définie par récurrence ($u_{n+1} = g(u_n)$).

---

## I. Activité préparatoire
On place $100\,000\text{ FCFA}$ sur un compte qui rapporte $5\,000\text{ FCFA}$ d'intérêts fixes chaque année. On note $C_n$ le capital au bout de $n$ années ($C_0 = 100\,000$).
1. Calculer $C_1$, $C_2$ et $C_3$.
2. Exprimer $C_{n+1}$ en fonction de $C_n$, puis exprimer $C_n$ directement en fonction de $n$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et notations
Une **suite numérique** $(u_n)$ est une fonction qui associe à chaque entier naturel $n$ (ou $n \ge n_0$) un nombre réel noté $u_n$, appelé **terme de rang $n$** (ou terme général).
- $u_0$ est le terme initial (si la suite commence à $0$).
- $u_{n+1}$ est le terme qui suit $u_n$ ; $u_{n-1}$ est le terme qui le précède.

### 2. Deux modes de génération
- **Formule explicite :** $u_n = f(n)$. On peut calculer n'importe quel terme directement en remplaçant $n$ par sa valeur.  
  *Exemple :* $u_n = 2n^{2} - 3 \Rightarrow u_{10} = 2(10)^{2} - 3 = 197$.
- **Relation de récurrence :** On donne le premier terme (ex. $u_0$) et une relation permettant de passer d'un terme au suivant : $u_{n+1} = g(u_n)$. Pour calculer $u_4$, il faut calculer de proche en proche $u_1, u_2, u_3, u_4$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $(u_n)$ définie pour tout $n \in \mathbb{N}$ par $u_n = \dfrac{n + 1}{n + 2}$. Calculer $u_0$, $u_1$, $u_2$ et $u_{10}$.  
**Corrigé :** $u_0 = \dfrac{1}{2}$ ; $u_1 = \dfrac{2}{3}$ ; $u_2 = \dfrac{3}{4}$ ; $u_{10} = \dfrac{11}{12}$.

**Exercice 2 :** Soit $(v_n)$ définie par $v_0 = 3$ et $\forall n \in \mathbb{N},\; v_{n+1} = 2v_n - 1$. Calculer $v_1$, $v_2$ et $v_3$.  
**Corrigé :**  
$v_1 = 2v_0 - 1 = 2(3) - 1 = 5$.  
$v_2 = 2v_1 - 1 = 2(5) - 1 = 9$.  
$v_3 = 2v_2 - 1 = 2(9) - 1 = 17$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Soit $u_n = 4n - 5$. Que vaut $u_3$ ?  
A. $4$  
B. $7$  
C. $12$  
D. $-1$  
*Réponse correcte :* B — $u_3 = 4(3) - 5 = 12 - 5 = 7$.

**Question 2 :** Si $u_0 = 2$ et $u_{n+1} = 3u_n + 1$, que vaut $u_2$ ?  
A. $7$  
B. $22$  
C. $10$  
D. $21$  
*Réponse correcte :* B — $u_1 = 3(2) + 1 = 7$, puis $u_2 = 3(7) + 1 = 22$.

**Question 3 :** Dans la notation $u_{n+1}$, le terme précédent est :  
A. $u_n + 1$  
B. $u_n$  
C. $u_{n-1}$  
D. $u_1$  
*Réponse correcte :* B — L'indice qui précède $n + 1$ est $n$.

**Question 4 :** Si $u_n = (-1)^{n} + 2$, que vaut $u_5$ ?  
A. $3$  
B. $1$  
C. $-3$  
D. $7$  
*Réponse correcte :* B — $(-1)^{5} + 2 = -1 + 2 = 1$.

**Question 5 :** Pour une suite définie par récurrence, pour calculer $u_5$ on doit connaître :  
A. Uniquement $u_0$  
B. $u_4$ (calculé étape par étape depuis $u_0$)  
C. $u_6$  
D. Aucun autre terme  
*Réponse correcte :* B — Une relation de récurrence donne $u_{n+1}$ à partir de $u_n$.

**Question 6 :** Soit $u_n = n^{2} + 1$. Quel est le rang du terme égal à $50$ ?  
A. $n = 6$  
B. $n = 7$  
C. $n = 8$  
D. $n = 49$  
*Réponse correcte :* B — $7^{2} + 1 = 49 + 1 = 50$.

**Question 7 :** Si $u_n = 2n + 3$, que vaut $u_{n+1}$ ?  
A. $2n + 4$  
B. $2n + 5$  
C. $2n + 3$  
D. $3n + 3$  
*Réponse correcte :* B — $2(n + 1) + 3 = 2n + 5$.

**Question 8 :** Une suite numérique $(u_n)$ est une fonction définie sur :  
A. $\mathbb{R}$  
B. $\mathbb{N}$ (ou une partie de $\mathbb{N}$)  
C. $[0 ; 1]$  
D. $\mathbb{Q}$  
*Réponse correcte :* B — L'indice $n$ est toujours un entier naturel.
