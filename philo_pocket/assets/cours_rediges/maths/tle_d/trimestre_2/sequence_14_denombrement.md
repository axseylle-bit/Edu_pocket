# SÉQUENCE 14 : DÉNOMBREMENT ($p$-LISTES, ARRANGEMENTS, COMBINAISONS, BINÔME DE NEWTON)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Choisir l'outil de dénombrement adapté** : arbre, diagramme, tableau, $p$-liste ($n^p$), arrangement ($A_n^p$), permutation ($n!$) ou combinaison ($C_n^p = \dbinom{n}{p}$).
2. **Utiliser les propriétés des combinaisons** (symétrie, formule de Pascal) et développer $(a + b)^n$ par le **binôme de Newton**.
3. **Résoudre des problèmes de dénombrement** (tirages avec contraintes, anagrammes, comités).

---

## I. Activité préparatoire
Un jeu de $32$ cartes contient $4$ couleurs (dont $8$ cœurs) et $4$ rois. On tire simultanément $5$ cartes.
1. Combien de mains de $5$ cartes sont possibles ?
2. Combien de mains contiennent exactement $2$ rois ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Tableau récapitulatif des tirages de $p$ éléments parmi $n$

| Type de tirage | Ordre ? | Répétition ? | Nombre de tirages |
| :--- | :--- | :--- | :--- |
| **Successif avec remise ($p$-liste)** | Oui | Oui | $n^p$ |
| **Successif sans remise (arrangement)** | Oui | Non | $A_n^p = \dfrac{n!}{(n - p)!}$ |
| **Permutation ($p = n$)** | Oui | Non | $n!$ |
| **Simultané (combinaison)** | Non | Non | $\dbinom{n}{p} = \dfrac{n!}{p!(n - p)!}$ |

### B. Propriétés des combinaisons et Binôme de Newton
- **Symétrie :** $\dbinom{n}{p} = \dbinom{n}{n - p}$.
- **Relation de Pascal :** $\dbinom{n}{p} = \dbinom{n - 1}{p - 1} + \dbinom{n - 1}{p}$ ($1 \le p \le n - 1$).
- **Formule du binôme de Newton :**
  $$(a + b)^n = \sum_{k=0}^{n} \dbinom{n}{k} a^{n-k} b^{k}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Contraintes sur tirage simultané
Une urne contient $5$ boules blanches, $4$ boules rouges et $3$ boules vertes ($12$ boules). On tire simultanément $3$ boules.
1. Combien de tirages contiennent $3$ boules de même couleur ?
2. Combien de tirages contiennent $3$ boules de couleurs deux à deux distinctes ?
3. Combien de tirages contiennent au moins une boule blanche ?

**Corrigé :**
Total des tirages : $\dbinom{12}{3} = 220$.
1. $3$ blanches ou $3$ rouges ou $3$ vertes : $\dbinom{5}{3} + \dbinom{4}{3} + \dbinom{3}{3} = 10 + 4 + 1 = 15$.
2. $1$ blanche, $1$ rouge et $1$ verte : $5 \times 4 \times 3 = 60$.
3. Par complémentaire (total moins « aucune blanche », soit $3$ parmi les $7$ non blanches) :
   $$\dbinom{12}{3} - \dbinom{7}{3} = 220 - 35 = 185$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel est le coefficient de $x^{3}$ dans le développement de $(x + 1)^{5}$ ?  
A. $5$  
B. $10$  
C. $15$  
D. $20$  
*Réponse correcte :* B — *Explication :* $\dbinom{5}{3} = \dbinom{5}{2} = 10$.

**Question 2 :** Le nombre d'anagrammes du mot **MATHS** ($5$ lettres distinctes) est :  
A. $25$  
B. $120$  
C. $60$  
D. $3\,125$  
*Réponse correcte :* B — *Explication :* $5! = 120$.
