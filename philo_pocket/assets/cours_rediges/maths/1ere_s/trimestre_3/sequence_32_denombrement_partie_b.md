# SÉQUENCE 32 : DÉNOMBREMENT (PARTIE B : COMBINAISONS, TRIANGLE DE PASCAL ET BINÔME)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir et calculer le nombre de combinaisons** $\binom{n}{p}$ (ou $C_n^{p}$) de $p$ éléments parmi $n$.
2. **Utiliser les propriétés des coefficients binomiaux** : symétrie et relation de Pascal.
3. **Appliquer la formule du binôme de Newton** pour développer $(a + b)^{n}$.

---

## I. Activité préparatoire
On souhaite former une délégation de $3$ élèves parmi $5$ volontaires $\{A, B, C, D, E\}$.
1. L'ordre dans lequel on choisit les $3$ élèves a-t-il une importance ?
2. Combien de délégations différentes peut-on former ? Comparer ce nombre à $A_5^{3}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Combinaisons
Une **combinaison** de $p$ éléments d'un ensemble $E$ à $n$ éléments ($0 \le p \le n$) est une **partie (sous-ensemble)** de $p$ éléments de $E$ (tirage **simultané**, sans ordre et sans répétition).  
Le nombre de combinaisons de $p$ éléments parmi $n$ est :
$$C_n^{p} = \binom{n}{p} = \dfrac{A_n^{p}}{p!} = \dfrac{n!}{p!(n - p)!}$$
*Cas particuliers :* $\binom{n}{0} = 1$, $\binom{n}{n} = 1$, $\binom{n}{1} = n$, $\binom{n}{2} = \dfrac{n(n - 1)}{2}$.

### 2. Propriétés et triangle de Pascal
- **Symétrie :** $\binom{n}{p} = \binom{n}{n - p}$.
- **Relation de Pascal :** Pour $1 \le p \le n - 1$,
  $$\binom{n}{p} = \binom{n - 1}{p - 1} + \binom{n - 1}{p}$$
  Cette relation permet de construire le **triangle de Pascal** ligne par ligne.

### 3. Formule du binôme de Newton
Pour tous réels $a, b$ et tout entier naturel $n$ :
$$(a + b)^{n} = \sum_{k=0}^{n} \binom{n}{k} a^{n - k} b^{k}$$
En particulier, en posant $a = b = 1$, le nombre total de parties d'un ensemble à $n$ éléments vaut $\sum_{k=0}^{n} \binom{n}{k} = 2^{n}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une urne contient $6$ boules rouges et $4$ boules vertes. On tire simultanément $3$ boules.
1. Combien y a-t-il de tirages possibles ?
2. Combien de tirages contiennent exactement $2$ boules rouges et $1$ boule verte ?  
**Corrigé :**  
1. Tirage simultané de $3$ boules parmi $10$ : $\binom{10}{3} = \dfrac{10 \times 9 \times 8}{3 \times 2 \times 1} = 120$ tirages.
2. On choisit $2$ rouges parmi $6$ et $1$ verte parmi $4$ : $\binom{6}{2} \times \binom{4}{1} = 15 \times 4 = 60$ tirages.

**Exercice 2 :** Développer $(x - 2)^{4}$ à l'aide du binôme de Newton.  
**Corrigé :** Les coefficients de la ligne $n = 4$ sont $1, 4, 6, 4, 1$ :
$$(x - 2)^{4} = x^{4} + 4x^{3}(-2) + 6x^{2}(-2)^{2} + 4x(-2)^{3} + (-2)^{4} = x^{4} - 8x^{3} + 24x^{2} - 32x + 16$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\binom{7}{2}$ ?  
A. $42$  
B. $21$  
C. $14$  
D. $49$  
*Réponse correcte :* B — $\dfrac{7 \times 6}{2} = 21$.

**Question 2 :** Par symétrie, $\binom{10}{8}$ est égal à :  
A. $\binom{10}{2}$  
B. $\binom{8}{2}$  
C. $\binom{10}{1}$  
D. $\binom{9}{8}$  
*Réponse correcte :* A — $\binom{n}{p} = \binom{n}{n - p} = \binom{10}{10 - 8} = \binom{10}{2}$.

**Question 3 :** D'après la relation de Pascal, $\binom{5}{2} + \binom{5}{3}$ vaut :  
A. $\binom{5}{5}$  
B. $\binom{6}{3}$  
C. $\binom{6}{2}$  
D. $\binom{10}{5}$  
*Réponse correcte :* B — $\binom{n-1}{p-1} + \binom{n-1}{p} = \binom{n}{p}$ avec $n = 6, p = 3$.

**Question 4 :** On tire simultanément $4$ cartes d'un jeu de $32$ cartes. Le nombre de mains possibles est :  
A. $32^{4}$  
B. $A_{32}^{4}$  
C. $\binom{32}{4}$  
D. $4!$  
*Réponse correcte :* C — Tirage simultané : l'ordre n'intervient pas.

**Question 5 :** Quel est le coefficient de $x^{3}$ dans le développement de $(x + 1)^{5}$ ?  
A. $5$  
B. $10$  
C. $15$  
D. $20$  
*Réponse correcte :* B — $\binom{5}{3} = \binom{5}{2} = 10$.

**Question 6 :** Que vaut la somme $\binom{4}{0} + \binom{4}{1} + \binom{4}{2} + \binom{4}{3} + \binom{4}{4}$ ?  
A. $8$  
B. $16$  
C. $12$  
D. $24$  
*Réponse correcte :* B — $2^{4} = 16$.

**Question 7 :** Combien de poignées de main sont échangées si $8$ personnes se saluent toutes une fois ?  
A. $64$  
B. $56$  
C. $28$  
D. $16$  
*Réponse correcte :* C — $\binom{8}{2} = \dfrac{8 \times 7}{2} = 28$.

**Question 8 :** Que vaut $\binom{n}{0}$ pour tout entier $n \ge 0$ ?  
A. $0$  
B. $1$  
C. $n$  
D. $n!$  
*Réponse correcte :* B — Il n'existe qu'une seule partie vide à $0$ élément.
