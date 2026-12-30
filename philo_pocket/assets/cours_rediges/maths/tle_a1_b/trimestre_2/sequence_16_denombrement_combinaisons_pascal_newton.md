# SÉQUENCE 16 : DÉNOMBREMENT DE COMBINAISONS (TRIANGLE DE PASCAL, BINÔME DE NEWTON)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Calculer le nombre de combinaisons** $C_n^p = \dbinom{n}{p}$ de $p$ éléments parmi $n$ (tirage simultané, sans ordre et sans remise).
2. **Utiliser les propriétés des coefficients binomiaux** (symétrie, relation de Pascal) et construire le **triangle de Pascal**.
3. **Développer $(a + b)^n$** à l'aide de la **formule du binôme de Newton**.

---

## I. Activité préparatoire
Une délégation de $2$ élèves doit être choisie simultanément parmi $4$ candidats $\{A, B, C, D\}$.
1. Lister toutes les paires possibles sans tenir compte de l'ordre.
2. Comparer ce nombre au quotient $\dfrac{A_4^2}{2!}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Combinaisons de $p$ éléments parmi $n$
Une **combinaison** de $p$ éléments d'un ensemble $E$ à $n$ éléments ($0 \le p \le n$) est une partie (sous-ensemble) de $E$ à $p$ éléments (**sans ordre et sans répétition**, modèle du tirage simultané).
- Le nombre de combinaisons de $p$ éléments parmi $n$, noté $C_n^p$ ou $\dbinom{n}{p}$, est :
  $$C_n^p = \dbinom{n}{p} = \dfrac{A_n^p}{p!} = \dfrac{n!}{p!\,(n - p)!}$$
- **Valeurs particulières :** $\dbinom{n}{0} = 1$, $\dbinom{n}{n} = 1$, $\dbinom{n}{1} = n$.

### B. Propriétés et Triangle de Pascal
- **Symétrie :** $\dbinom{n}{p} = \dbinom{n}{n - p}$.
- **Formule de Pascal :** Pour $1 \le p \le n - 1$ :
  $$\dbinom{n}{p} = \dbinom{n - 1}{p - 1} + \dbinom{n - 1}{p}$$
  Cette relation permet de construire ligne par ligne le **triangle de Pascal** ($1$ ; $1\ 1$ ; $1\ 2\ 1$ ; $1\ 3\ 3\ 1$ ; $1\ 4\ 6\ 4\ 1$ ; $1\ 5\ 10\ 10\ 5\ 1$...).

### C. Formule du binôme de Newton
Pour tous réels $a$, $b$ et tout entier naturel $n \in \mathbb{N}$ :
$$(a + b)^n = \sum_{k=0}^{n} \dbinom{n}{k} a^{n-k} b^{k}$$
En particulier, pour $a = b = 1$ : $\sum_{k=0}^{n} \dbinom{n}{k} = 2^n$ (nombre total de parties d'un ensemble à $n$ éléments).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Tirages simultanés
Une classe compte $10$ filles et $8$ garçons. On choisit simultanément un comité de $4$ élèves.
1. Combien de comités différents peut-on former ?
2. Combien de comités comportent exactement $2$ filles et $2$ garçons ?

**Corrigé :**
1. Choix simultané (sans ordre) de $4$ élèves parmi $18$ :
   $$\dbinom{18}{4} = \dfrac{18 \times 17 \times 16 \times 15}{4 \times 3 \times 2 \times 1} = 3\,060\text{ comités.}$$
2. On choisit $2$ filles parmi $10$ et $2$ garçons parmi $8$ :
   $$\dbinom{10}{2} \times \dbinom{8}{2} = \dfrac{10 \times 9}{2} \times \dfrac{8 \times 7}{2} = 45 \times 28 = 1\,260\text{ comités.}$$

### Exercice 2 : Binôme de Newton
Développer $(x + 2)^{4}$.

**Corrigé :**
Les coefficients de la ligne $n = 4$ du triangle de Pascal sont $1, 4, 6, 4, 1$ :
$$(x + 2)^{4} = x^{4} + 4 x^{3}(2) + 6 x^{2}(2^{2}) + 4 x(2^{3}) + 2^{4} = x^{4} + 8x^{3} + 24x^{2} + 32x + 16$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\dbinom{7}{5}$ ?  
A. $21$  
B. $42$  
C. $35$  
D. $14$  
*Réponse correcte :* A — *Explication :* Par symétrie, $\dbinom{7}{5} = \dbinom{7}{2} = \dfrac{7 \times 6}{2} = 21$.

**Question 2 :** La somme $\dbinom{5}{0} + \dbinom{5}{1} + \dbinom{5}{2} + \dbinom{5}{3} + \dbinom{5}{4} + \dbinom{5}{5}$ vaut :  
A. $16$  
B. $32$  
C. $64$  
D. $25$  
*Réponse correcte :* B — *Explication :* $(1 + 1)^{5} = 2^{5} = 32$.
