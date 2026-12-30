# SÉQUENCE 8 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE B : P-LISTES, ARRANGEMENTS, PERMUTATIONS)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Dénombrer des $p$-listes** (tirages successifs avec remise, l'ordre compte).
2. **Dénombrer des arrangements** $A_n^{p}$ (tirages successifs sans remise, l'ordre compte).
3. **Dénombrer des permutations** $n!$ d'un ensemble fini à $n$ éléments.

---

## I. Activité préparatoire
Une urne contient $5$ jetons numérotés de $1$ à $5$. On tire successivement $3$ jetons pour former un nombre à $3$ chiffres.
1. Combien de nombres peut-on former si l'on remet chaque jeton dans l'urne après tirage ?
2. Combien de nombres peut-on former si l'on ne remet pas les jetons tirés ?

---

## II. Cours structuré et Savoirs fondamentaux

Soit $E$ un ensemble fini à $n$ éléments ($n \ge 1$) :

### 1. $p$-listes (ou $p$-uplets)
Une **$p$-liste** de $E$ est une suite ordonnée de $p$ éléments de $E$, avec répétition autorisée (tirage successif **avec remise**).  
Le nombre de $p$-listes de $E$ est :
$$n^{p}$$

### 2. Arrangements
Un **arrangement** de $p$ éléments parmi $n$ ($1 \le p \le n$) est une liste ordonnée de $p$ éléments **deux à deux distincts** de $E$ (tirage successif **sans remise**).  
Le nombre d'arrangements est :
$$A_n^{p} = n(n - 1)(n - 2)\cdots(n - p + 1) = \dfrac{n!}{(n - p)!}$$

### 3. Permutations
Une **permutation** de $E$ est un arrangement de tous les $n$ éléments de $E$.  
Le nombre de permutations de $E$ est :
$$A_n^{n} = n!$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Un code PIN comporte $4$ chiffres choisis parmi $\{0, 1, \dots, 9\}$. Combien de codes existent au total ? Combien comportent $4$ chiffres tous différents ?  
**Corrigé :**  
- Avec répétitions possibles ($4$-liste de $10$ éléments) : $10^{4} = 10\,000$ codes.  
- Sans répétition (arrangement de $4$ parmi $10$) : $A_{10}^{4} = 10 \times 9 \times 8 \times 7 = 5\,040$ codes.

**Exercice 2 :** De combien de façons peut-on aligner $5$ livres différents sur une étagère ?  
**Corrigé :** C'est le nombre de permutations de $5$ éléments : $5! = 120$ façons.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un tirage successif **avec remise**, l'ordre compte-t-il et les répétitions sont-elles possibles ?  
A. Ordre compte, répétitions possibles ($p$-liste)  
B. Ordre ne compte pas, sans répétition  
C. Ordre compte, sans répétition (arrangement)  
D. Aucun des deux  
*Réponse correcte :* A — Tirage avec remise = $p$-liste ($n^{p}$).

**Question 2 :** Que vaut $A_5^{3}$ ?  
A. $15$  
B. $60$  
C. $125$  
D. $10$  
*Réponse correcte :* B — $5 \times 4 \times 3 = 60$.

**Question 3 :** $6$ coureurs disputent une course. Combien de classements complets (du 1er au 6e, sans ex æquo) sont possibles ?  
A. $36$  
B. $6! = 720$  
C. $6^{6}$  
D. $120$  
*Réponse correcte :* B — Permutation de $6$ éléments : $6! = 720$.

**Question 4 :** On lance $3$ fois de suite un dé à $6$ faces. Le nombre de résultats possibles (triplets) est :  
A. $18$  
B. $A_6^{3} = 120$  
C. $6^{3} = 216$  
D. $3^{6} = 729$  
*Réponse correcte :* C — Chaque lancer a $6$ issues possibles avec remise : $6^{3} = 216$.

**Question 5 :** Que vaut $A_7^{2}$ ?  
A. $14$  
B. $42$  
C. $49$  
D. $21$  
*Réponse correcte :* B — $7 \times 6 = 42$.

**Question 6 :** Combien de mots de $3$ lettres distinctes peut-on former avec les lettres $\{A, B, C, D\}$ ?  
A. $64$  
B. $24$  
C. $12$  
D. $4$  
*Réponse correcte :* B — $A_4^{3} = 4 \times 3 \times 2 = 24$.

**Question 7 :** La formule reliant $A_n^{p}$ aux factorielles est :  
A. $\dfrac{n!}{p!}$  
B. $\dfrac{n!}{(n - p)!}$  
C. $\dfrac{(n - p)!}{n!}$  
D. $n! \times p!$  
*Réponse correcte :* B — $A_n^{p} = \dfrac{n!}{(n - p)!}$.

**Question 8 :** Combien d'anagrammes distinctes peut-on former avec le mot « ROI » ?  
A. $3$  
B. $6$  
C. $9$  
D. $27$  
*Réponse correcte :* B — $3$ lettres distinctes : $3! = 6$.
