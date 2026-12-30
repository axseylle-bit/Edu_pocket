# SÉQUENCE 7 : PROBABILITÉ (PARTIE A : TD SUR LE DÉNOMBREMENT)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Mobiliser les outils de dénombrement vus en 1ère** : diagrammes de Venn, tableaux à double entrée, arbres de choix, principe multiplicatif.
2. **Distinguer les modèles fondamentaux** : tirages successifs avec remise ($n^p$), tirages successifs sans remise ($A_n^p$), permutations ($n!$) et tirages simultanés ($C_n^p = \dbinom{n}{p}$).

---

## I. Activité préparatoire
Un restaurant de **Libreville** propose $3$ entrées, $4$ plats de résistance (dont le poisson braisé et le poulet nyembwe) et $2$ desserts.
1. Combien de menus complets (1 entrée, 1 plat, 1 dessert) différents peut-on composer ?
2. Quel outil permet de visualiser tous ces menus sans en oublier ?

---

## II. Rappels des formules de dénombrement

- **Formule du crible :** $\text{card}(A \cup B) = \text{card}(A) + \text{card}(B) - \text{card}(A \cap B)$.
- **Complémentaire :** $\text{card}(\overline{A}) = \text{card}(E) - \text{card}(A)$.
- **$p$-listes (avec ordre, avec remise) :** $n^p$.
- **Arrangements (avec ordre, sans remise) :** $A_n^p = \dfrac{n!}{(n - p)!}$. Pour $p = n$ (permutations) : $n!$.
- **Combinaisons (sans ordre, sans remise) :** $C_n^p = \dbinom{n}{p} = \dfrac{n!}{p!(n - p)!}$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Diagramme et cardinal
Dans une classe de $35$ élèves de Tle A2, $20$ étudient l'Espagnol, $18$ étudient l'Allemand et $7$ étudient les deux langues.
1. Combien d'élèves étudient au moins l'une des deux langues ?
2. Combien d'élèves n'étudient aucune de ces deux langues ?

**Corrigé :**
1. $\text{card}(E \cup A) = 20 + 18 - 7 = 31$ élèves.
2. $\text{card}(\overline{E \cup A}) = 35 - 31 = 4$ élèves.

### Exercice 2 : Tirages dans une urne
Une urne contient $5$ jetons rouges et $4$ jetons verts ($9$ jetons au total).
1. On tire simultanément $3$ jetons. Combien y a-t-il de tirages possibles ?
2. Parmi ces tirages simultanés, combien contiennent exactement $2$ jetons rouges et $1$ jeton vert ?
3. Si l'on tire successivement et sans remise $2$ jetons, combien de tirages ordonnés sont possibles ?

**Corrigé :**
1. Tirage simultané (combinaison) : $\dbinom{9}{3} = \dfrac{9 \times 8 \times 7}{3 \times 2 \times 1} = 84$ tirages.
2. On choisit $2$ rouges parmi $5$ et $1$ vert parmi $4$ : $\dbinom{5}{2} \times \dbinom{4}{1} = 10 \times 4 = 40$ tirages.
3. Tirage successif sans remise (arrangement) : $A_9^2 = 9 \times 8 = 72$ tirages.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** On tire simultanément $2$ cartes d'un jeu de $32$ cartes. Le nombre de tirages possibles est :  
A. $32^{2}$  
B. $A_{32}^{2}$  
C. $\dbinom{32}{2}$  
D. $32!$  
*Réponse correcte :* C — *Explication :* Tirage simultané = sans ordre et sans remise = combinaison $\dbinom{32}{2} = 496$.

**Question 2 :** Combien de codes à $3$ chiffres (de $0$ à $9$, répétition possible) existe-t-il ?  
A. $1\,000$  
B. $720$  
C. $120$  
D. $30$  
*Réponse correcte :* A — *Explication :* $10^{3} = 1\,000$.
