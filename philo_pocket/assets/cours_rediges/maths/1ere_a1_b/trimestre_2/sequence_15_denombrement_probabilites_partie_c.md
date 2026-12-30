# SÉQUENCE 15 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE C : COMBINAISONS, BINÔME, PASCAL)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le nombre de combinaisons** $\binom{n}{p}$ (ou $C_n^{p}$) correspondant à un tirage simultané (sans ordre).
2. **Construire le triangle de Pascal** grâce à la relation $\binom{n}{p} = \binom{n-1}{p-1} + \binom{n-1}{p}$.
3. **Appliquer la formule du binôme de Newton** pour développer $(a + b)^{n}$ pour de petites valeurs de $n$.

---

## I. Activité préparatoire
Un professeur souhaite former un groupe de $2$ élèves parmi $4$ volontaires $\{A, B, C, D\}$ pour effacer le tableau.
1. Lister toutes les paires possibles (attention : $\{A, B\}$ et $\{B, A\}$ représentent le même groupe).
2. Combien y a-t-il de groupes possibles ? Comparer avec $\dfrac{4!}{2! \times 2!}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Combinaisons
Une **combinaison** de $p$ éléments parmi $n$ ($0 \le p \le n$) est un sous-ensemble (partie) de $p$ éléments choisis **simultanément** (sans ordre et sans répétition).  
Leur nombre est :
$$C_n^{p} = \binom{n}{p} = \dfrac{n!}{p!(n - p)!}$$
*Valeurs utiles :* $\binom{n}{0} = 1$, $\binom{n}{n} = 1$, $\binom{n}{1} = n$, $\binom{n}{2} = \dfrac{n(n - 1)}{2}$.

### 2. Propriétés et triangle de Pascal
- **Symétrie :** $\binom{n}{p} = \binom{n}{n - p}$.
- **Relation de Pascal :** $\binom{n}{p} = \binom{n - 1}{p - 1} + \binom{n - 1}{p}$ (pour $1 \le p \le n - 1$).
  - Ligne $n = 0$ : $1$
  - Ligne $n = 1$ : $1 \quad 1$
  - Ligne $n = 2$ : $1 \quad 2 \quad 1$
  - Ligne $n = 3$ : $1 \quad 3 \quad 3 \quad 1$
  - Ligne $n = 4$ : $1 \quad 4 \quad 6 \quad 4 \quad 1$

### 3. Formule du binôme de Newton
$$(a + b)^{n} = \sum_{k=0}^{n} \binom{n}{k} a^{n - k} b^{k}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\binom{8}{3}$ et $\binom{9}{7}$.  
**Corrigé :**  
$\binom{8}{3} = \dfrac{8 \times 7 \times 6}{3 \times 2 \times 1} = 56$.  
Par symétrie, $\binom{9}{7} = \binom{9}{2} = \dfrac{9 \times 8}{2} = 36$.

**Exercice 2 :** Développer $(x + 2)^{3}$ à l'aide du triangle de Pascal.  
**Corrigé :** Coefficients de la ligne $n = 3$ : $1, 3, 3, 1$.  
$$(x + 2)^{3} = 1 \cdot x^{3} + 3 \cdot x^{2}(2) + 3 \cdot x(2^{2}) + 1 \cdot 2^{3} = x^{3} + 6x^{2} + 12x + 8$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\binom{6}{2}$ ?  
A. $12$  
B. $15$  
C. $30$  
D. $36$  
*Réponse correcte :* B — $\dfrac{6 \times 5}{2} = 15$.

**Question 2 :** Par symétrie, $\binom{12}{10}$ est égal à :  
A. $\binom{12}{2}$  
B. $\binom{10}{2}$  
C. $\binom{12}{1}$  
D. $\binom{2}{10}$  
*Réponse correcte :* A — $\binom{12}{12 - 10} = \binom{12}{2}$.

**Question 3 :** Dans le triangle de Pascal, la ligne $n = 4$ est :  
A. $1, 3, 3, 1$  
B. $1, 4, 6, 4, 1$  
C. $1, 4, 4, 1$  
D. $1, 5, 10, 10, 5, 1$  
*Réponse correcte :* B — Chaque terme est la somme des deux termes juste au-dessus.

**Question 4 :** On tire **simultanément** $3$ cartes d'un jeu de $32$ cartes. Le nombre de tirages possibles est :  
A. $32^{3}$  
B. $A_{32}^{3}$  
C. $\binom{32}{3}$  
D. $3!$  
*Réponse correcte :* C — Tirage simultané = combinaison (l'ordre ne compte pas).

**Question 5 :** Que vaut $\binom{7}{4} + \binom{7}{5}$ d'après la relation de Pascal ?  
A. $\binom{8}{5}$  
B. $\binom{8}{4}$  
C. $\binom{7}{9}$  
D. $\binom{14}{9}$  
*Réponse correcte :* A — $\binom{n-1}{p-1} + \binom{n-1}{p} = \binom{n}{p}$ avec $n = 8, p = 5$.

**Question 6 :** Que vaut $\binom{100}{1}$ ?  
A. $1$  
B. $100$  
C. $99$  
D. $100!$  
*Réponse correcte :* B — Il y a $n$ façons de choisir $1$ élément parmi $n$.

**Question 7 :** Dans le développement de $(a + b)^{4}$, le coefficient de $a^{2} b^{2}$ est :  
A. $4$  
B. $6$  
C. $2$  
D. $1$  
*Réponse correcte :* B — $\binom{4}{2} = 6$.

**Question 8 :** Combien de comités de $3$ personnes peut-on former parmi $6$ candidats ?  
A. $18$  
B. $20$  
C. $120$  
D. $216$  
*Réponse correcte :* B — $\binom{6}{3} = \dfrac{6 \times 5 \times 4}{6} = 20$.
