# SÉQUENCE 24 : DÉNOMBREMENT (PARTIE A : OUTILS, $p$-LISTES, ARRANGEMENTS, COMBINAISONS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Utiliser les schémas de dénombrement** (arbres, diagrammes, tableaux) et les propriétés du cardinal.
2. **Dénombrer des $p$-listes ($n^p$), des arrangements ($A_n^p$), des permutations ($n!$) et des combinaisons ($C_n^p = \dbinom{n}{p}$)**.

---

## I. Activité préparatoire
On dispose de $8$ livres distincts (dont $3$ de Maths et $5$ de Physique).
1. De combien de façons peut-on les ranger tous sur une étagère ?
2. De combien de façons peut-on les ranger en regroupant les livres de Maths côte à côte ?

---

## II. Cours structuré et Savoirs fondamentaux

- **Cardinal :** $\text{card}(A \cup B) = \text{card}(A) + \text{card}(B) - \text{card}(A \cap B)$ ; $\text{card}(E \times F) = \text{card}(E) \times \text{card}(F)$.
- **$p$-liste :** choix ordonné avec répétition : $n^p$.
- **Arrangement :** choix ordonné sans répétition : $A_n^p = \dfrac{n!}{(n - p)!}$ (pour $p = n$ : $n!$).
- **Combinaison :** sous-ensemble de $p$ éléments parmi $n$ (sans ordre, sans répétition) : $C_n^p = \dbinom{n}{p} = \dfrac{n!}{p!(n - p)!}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Rangement avec contrainte
Reprenons l'activité préparatoire ($3$ livres de Maths et $5$ de Physique distincts) :
1. Nombre total de rangements : $8! = 40\,320$.
2. En regroupant les $3$ livres de Maths en un bloc, on permute $6$ objets ($1$ bloc Maths + $5$ livres Physique), puis on permute les $3$ livres de Maths à l'intérieur du bloc :
   $$6! \times 3! = 720 \times 6 = 4\,320\text{ rangements.}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le nombre de $3$-listes d'un ensemble à $4$ éléments est :  
A. $24$  
B. $64$  
C. $81$  
D. $4$  
*Réponse correcte :* B — *Explication :* $4^{3} = 64$.

**Question 2 :** Que vaut $\dbinom{10}{3}$ ?  
A. $720$  
B. $120$  
C. $30$  
D. $240$  
*Réponse correcte :* B — *Explication :* $\dfrac{10 \times 9 \times 8}{3 \times 2 \times 1} = 120$.
