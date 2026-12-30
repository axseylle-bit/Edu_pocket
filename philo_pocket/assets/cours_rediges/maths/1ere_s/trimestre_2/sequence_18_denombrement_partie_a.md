# SÉQUENCE 18 : DÉNOMBREMENT (PARTIE A : CARDINAL, P-LISTES, ARRANGEMENTS, PERMUTATIONS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le cardinal d'une réunion** ou d'un produit cartésien d'ensembles finis.
2. **Distinguer et dénombrer** les $p$-listes (tirages avec remise et ordre) et les arrangements (tirages sans remise et avec ordre).
3. **Calculer des factorielles** $n!$ et dénombrer les permutations d'un ensemble à $n$ éléments.

---

## I. Activité préparatoire
Un cadenas à code possède $3$ molettes affichant chacune les chiffres de $0$ à $9$.
1. Combien de codes différents peut-on former au total ?
2. Combien de codes peut-on former si les $3$ chiffres doivent être tous distincts ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Ensembles finis et principe multiplicatif
Soient $A$ et $B$ deux ensembles finis :
- $\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B) - \text{Card}(A \cap B)$.
- Si $A$ et $B$ sont disjoints ($A \cap B = \emptyset$), alors $\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B)$.
- **Produit cartésien :** $\text{Card}(A \times B) = \text{Card}(A) \times \text{Card}(B)$.

### 2. $p$-listes (ou $p$-uplets)
Une **$p$-liste** d'un ensemble $E$ à $n$ éléments est une suite ordonnée de $p$ éléments de $E$, avec répétition possible (tirage successif **avec remise**).  
Le nombre de $p$-listes de $E$ est :
$$n^{p}$$

### 3. Arrangements et permutations
- Un **arrangement** de $p$ éléments parmi $n$ ($p \le n$) est un choix ordonné de $p$ éléments **distincts** de $E$ (tirage successif **sans remise**). Leur nombre, noté $A_n^{p}$, vaut :
  $$A_n^{p} = n(n - 1)(n - 2)\cdots(n - p + 1) = \dfrac{n!}{(n - p)!}$$
- **Factorielle :** Pour $n \ge 1$, $n! = n \times (n - 1) \times \dots \times 2 \times 1$, et par convention $0! = 1$.
- **Permutation :** Un arrangement de $n$ éléments parmi $n$ est une permutation de $E$. Le nombre de permutations d'un ensemble à $n$ éléments est :
  $$A_n^{n} = n!$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dans une classe de $30$ élèves, $18$ pratiquent le football, $14$ le basketball et $6$ pratiquent les deux sports. Combien d'élèves pratiquent au moins l'un des deux sports ?  
**Corrigé :** $\text{Card}(F \cup B) = \text{Card}(F) + \text{Card}(B) - \text{Card}(F \cap B) = 18 + 14 - 6 = 26$ élèves.

**Exercice 2 :** $8$ athlètes participent à une finale du $100\text{ m}$. Combien y a-t-il de podiums possibles (or, argent, bronze) sans ex æquo ?  
**Corrigé :** L'ordre compte et un athlète ne peut pas occuper deux places : c'est un arrangement de $3$ éléments parmi $8$ :
$$A_8^{3} = 8 \times 7 \times 6 = 336\text{ podiums possibles.}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $5!$ ?  
A. $25$  
B. $60$  
C. $120$  
D. $720$  
*Réponse correcte :* C — $5 \times 4 \times 3 \times 2 \times 1 = 120$.

**Question 2 :** Par convention, $0!$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. N'existe pas  
*Réponse correcte :* B — Par convention $0! = 1$.

**Question 3 :** Combien de codes à $4$ chiffres (de $0$ à $9$, répétitions autorisées) peut-on former ?  
A. $10^{4} = 10\,000$  
B. $A_{10}^{4} = 5\,040$  
C. $4^{10}$  
D. $40$  
*Réponse correcte :* A — Tirage avec ordre et avec remise : $10^{4} = 10\,000$.

**Question 4 :** Combien d'anagrammes (avec ou sans sens) peut-on former avec les lettres du mot « MATHS » ?  
A. $25$  
B. $60$  
C. $120$  
D. $720$  
*Réponse correcte :* C — $5$ lettres distinctes, donc $5! = 120$ permutations.

**Question 5 :** Que vaut $A_6^{2}$ ?  
A. $12$  
B. $15$  
C. $30$  
D. $36$  
*Réponse correcte :* C — $A_6^{2} = 6 \times 5 = 30$.

**Question 6 :** Si $\text{Card}(A) = 12$, $\text{Card}(B) = 9$ et $\text{Card}(A \cap B) = 4$, alors $\text{Card}(A \cup B)$ vaut :  
A. $21$  
B. $17$  
C. $25$  
D. $16$  
*Réponse correcte :* B — $12 + 9 - 4 = 17$.

**Question 7 :** On tire successivement et sans remise $3$ boules d'une urne contenant $7$ boules numérotées. Le nombre de tirages possibles est :  
A. $7^{3}$  
B. $3^{7}$  
C. $A_7^{3} = 210$  
D. $7!$  
*Réponse correcte :* C — Ordre et sans remise : $7 \times 6 \times 5 = 210$.

**Question 8 :** Combien de menus (Entrée + Plat + Dessert) peut-on composer avec $3$ entrées, $4$ plats et $2$ desserts ?  
A. $9$  
B. $14$  
C. $24$  
D. $12$  
*Réponse correcte :* C — Principe multiplicatif : $3 \times 4 \times 2 = 24$.
