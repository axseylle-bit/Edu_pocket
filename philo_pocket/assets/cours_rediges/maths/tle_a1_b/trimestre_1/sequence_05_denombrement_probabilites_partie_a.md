# SÉQUENCE 5 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE A : ARRANGEMENTS, PERMUTATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 (Semaine 7 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Calculer des factorielles $n!$** et utiliser la notation $A_n^p$ (arrangements) et $n^p$ ($p$-listes).
2. **Distinguer les situations avec ordre** : tirages successifs **avec remise** ($n^p$) et tirages successifs **sans remise** ($A_n^p$).
3. **Calculer le nombre de permutations** d'un ensemble de $n$ éléments ($n!$), y compris avec répétitions simples (anagrammes).

---

## I. Activité préparatoire
Quatre élèves de Terminale B à **Lambaréné** ($A$, $B$, $C$, $D$) participent à une course.
1. Combien de podiums ordonnés (1er, 2ème, 3ème) différents peut-on former ?
2. De combien de façons différentes les $4$ élèves peuvent-ils franchir la ligne d'arrivée (classement complet) ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Factorielle d'un entier naturel
Pour tout entier naturel $n \ge 1$, on appelle **factorielle $n$**, notée $n!$, le produit :
$$n! = n \times (n - 1) \times \dots \times 2 \times 1$$
Par convention : $0! = 1$. *Exemples :* $3! = 6$, $4! = 24$, $5! = 120$.

### B. $p$-listes (Tirages successifs avec remise)
Une **$p$-liste** (ou $p$-uplet) d'éléments d'un ensemble $E$ à $n$ éléments est un choix **ordonné** de $p$ éléments de $E$, **avec répétition possible**.
- Le nombre de $p$-listes d'un ensemble à $n$ éléments est :
  $$n^p$$
- *Modèle type :* Code PIN à $4$ chiffres ($10^4 = 10\,000$), tirages successifs avec remise.

### C. Arrangements (Tirages successifs sans remise)
Un **arrangement** de $p$ éléments parmi $n$ ($0 \le p \le n$) est un choix **ordonné** de $p$ éléments **distincts** (sans répétition) pris parmi $n$.
- Le nombre d'arrangements de $p$ éléments parmi $n$, noté $A_n^p$, vaut :
  $$A_n^p = n(n - 1)(n - 2)\cdots(n - p + 1) = \dfrac{n!}{(n - p)!}$$
- *Cas particulier ($p = n$) :* Une **permutation** de $n$ éléments est un arrangement de tous les $n$ éléments. Son nombre est :
  $$A_n^n = n!$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Codes et podiums
1. Combien de codes à $3$ chiffres distincts peut-on former avec les chiffres $\{1 ; 2 ; 3 ; 4 ; 5\}$ ?
2. Combien de codes à $3$ chiffres (répétition autorisée) peut-on former avec ces mêmes $5$ chiffres ?
3. Combien d'anagrammes (avec ou sans sens) peut-on former avec les lettres du mot **GABON** ?

**Corrigé :**
1. L'ordre compte et les chiffres sont distincts : il s'agit d'arrangements de $3$ éléments parmi $5$ :
   $$A_5^3 = 5 \times 4 \times 3 = 60\text{ codes.}$$
2. L'ordre compte et les répétitions sont autorisées : c'est le nombre de $3$-listes d'un ensemble à $5$ éléments :
   $$5^3 = 125\text{ codes.}$$
3. Le mot **GABON** comporte $5$ lettres toutes distinctes : le nombre d'anagrammes est le nombre de permutations de $5$ éléments :
   $$5! = 120\text{ anagrammes.}$$

### Exercice 2 : Anagrammes avec lettres répétées
Combien d'anagrammes distinctes peut-on former avec les lettres du mot **MAMAN** ?

**Corrigé :**
Le mot **MAMAN** a $5$ lettres : $2$ lettres M, $2$ lettres A et $1$ lettre N. On divise $5!$ par les permutations des lettres identiques :
$$\dfrac{5!}{2! \times 2!} = \dfrac{120}{4} = 30\text{ anagrammes.}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $A_6^2$ ?  
A. $15$  
B. $30$  
C. $36$  
D. $12$  
*Réponse correcte :* B — *Explication :* $A_6^2 = 6 \times 5 = 30$.

**Question 2 :** Un bureau d'association (1 président, 1 trésorier, 1 secrétaire, sans cumul) est élu parmi $10$ membres. Le nombre de bureaux possibles est :  
A. $10^3$  
B. $A_{10}^3$  
C. $3!$  
D. $10!$  
*Réponse correcte :* B — *Explication :* Les postes sont distincts (l'ordre compte) et sans cumul (sans répétition) : $A_{10}^3 = 10 \times 9 \times 8 = 720$.
