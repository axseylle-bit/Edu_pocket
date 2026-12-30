# SÉQUENCE 18 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE D : SYNTHÈSE DES TIRAGES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Identifier le modèle de tirage** adapté à une situation concrète (avec remise, sans remise, simultané).
2. **Dénombrer des événements composés** (« au moins un », « exactement $k$ », passage au contraire).
3. **Maîtriser les formules** $n^{p}$, $A_n^{p}$ et $\binom{n}{p}$ sans confusion.

---

## I. Activité préparatoire
Une urne contient $8$ boules numérotées de $1$ à $8$. On en prélève $3$.
Combien y a-t-il de prélèvements possibles selon que le tirage est :
1. Successif avec remise ;
2. Successif sans remise ;
3. Simultané ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Tableau récapitulatif des trois types de tirages ($p$ objets parmi $n$)

| Type de tirage | L'ordre compte ? | Répétition possible ? | Outil mathématique | Formule |
| :--- | :--- | :--- | :--- | :--- |
| **Successif avec remise** | Oui | Oui | $p$-liste | $n^{p}$ |
| **Successif sans remise** | Oui | Non | Arrangement | $A_n^{p} = \dfrac{n!}{(n - p)!}$ |
| **Simultané** | Non | Non | Combinaison | $\binom{n}{p} = \dfrac{n!}{p!(n - p)!}$ |

### 2. Stratégies de dénombrement
- **« Et » (étapes successives ou choix conjoints) :** On **multiplie** les nombres de possibilités.
- **« Ou » (cas incompatibles / disjoints) :** On **additionne** les nombres de possibilités.
- **« Au moins un » :** Il est souvent plus rapide de calculer le total moins le cas contraire (« aucun ») :
  $$\text{Card}(\text{au moins un}) = \text{Card}(\Omega) - \text{Card}(\text{aucun})$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une boîte contient $5$ stylos bleus et $3$ stylos noirs. On tire **simultanément** $3$ stylos.
1. Combien y a-t-il de tirages possibles ?
2. Combien contiennent **au moins un** stylo noir ?  
**Corrigé :**  
1. Tirage simultané de $3$ parmi $8$ : $\binom{8}{3} = \dfrac{8 \times 7 \times 6}{6} = 56$.
2. Le contraire d'« au moins un noir » est « aucun noir » (donc $3$ bleus parmi $5$) : $\binom{5}{3} = 10$.  
   Nombre de tirages avec au moins un noir : $56 - 10 = 46$.

**Exercice 2 :** Avec les mêmes $8$ stylos, on tire **successivement et sans remise** $2$ stylos. Combien de tirages donnent deux stylos de **même couleur** ?  
**Corrigé :** Deux bleus **ou** deux noirs : $A_5^{2} + A_3^{2} = (5 \times 4) + (3 \times 2) = 20 + 6 = 26$ tirages.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour un tirage **simultané** de $p$ boules parmi $n$, on utilise :  
A. $n^{p}$  
B. $A_n^{p}$  
C. $\binom{n}{p}$  
D. $p!$  
*Réponse correcte :* C — Dans un tirage simultané, l'ordre n'intervient pas : combinaison.

**Question 2 :** Pour un tirage **successif avec remise** de $p$ boules parmi $n$, on utilise :  
A. $n^{p}$  
B. $A_n^{p}$  
C. $\binom{n}{p}$  
D. $n!$  
*Réponse correcte :* A — Chaque tirage offre $n$ choix indépendants : $n^{p}$.

**Question 3 :** Pour un tirage **successif sans remise** de $p$ boules parmi $n$, on utilise :  
A. $n^{p}$  
B. $A_n^{p}$  
C. $\binom{n}{p}$  
D. $p^{n}$  
*Réponse correcte :* B — L'ordre compte et sans répétition : arrangement $A_n^{p}$.

**Question 4 :** Une urne contient $4$ boules rouges et $6$ vertes. Le nombre de tirages simultanés de $2$ boules rouges est :  
A. $16$  
B. $12$  
C. $6$  
D. $4$  
*Réponse correcte :* C — $\binom{4}{2} = \dfrac{4 \times 3}{2} = 6$.

**Question 5 :** Pour compter les tirages contenant « au moins une boule blanche », on peut calculer :  
A. Total $+$ nombre de tirages sans blanche  
B. Total $-$ nombre de tirages sans blanche  
C. Nombre de blanches $\times$ total  
D. Total $\div$ nombre de blanches  
*Réponse correcte :* B — Passage par l'événement complémentaire (« aucune blanche »).

**Question 6 :** On tire successivement avec remise $2$ cartes d'un jeu de $32$ cartes. Combien de tirages possibles ?  
A. $\binom{32}{2} = 496$  
B. $A_{32}^{2} = 992$  
C. $32^{2} = 1\,024$  
D. $64$  
*Réponse correcte :* C — Successif avec remise : $32^{2} = 1\,024$.

**Question 7 :** On tire simultanément $2$ cartes d'un jeu de $32$ cartes. Combien de tirages possibles ?  
A. $496$  
B. $992$  
C. $1\,024$  
D. $64$  
*Réponse correcte :* A — $\binom{32}{2} = \dfrac{32 \times 31}{2} = 496$.

**Question 8 :** Dans un groupe de $5$ filles et $4$ garçons, combien de binômes mixtes ($1$ fille et $1$ garçon) peut-on former ?  
A. $9$  
B. $20$  
C. $36$  
D. $72$  
*Réponse correcte :* B — $\binom{5}{1} \times \binom{4}{1} = 5 \times 4 = 20$.
