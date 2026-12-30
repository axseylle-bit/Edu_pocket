# SÉQUENCE 19 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE C : TYPES DE TIRAGES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Distinguer les trois modes de tirage** : successif avec remise, successif sans remise, simultané.
2. **Associer la bonne formule** ($n^{p}$, $A_n^{p}$, $\binom{n}{p}$) à chaque situation.
3. **Résoudre des problèmes de dénombrement** avec contraintes (« au moins un », « même nature »).

---

## I. Activité préparatoire
Dans une boîte contenant $6$ jetons numérotés de $1$ à $6$, on prélève $2$ jetons.
1. Combien de résultats possibles obtient-on si le tirage est successif avec remise ?
2. Combien s'il est successif sans remise ?
3. Combien s'il est simultané ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Synthèse des trois modèles ($p$ éléments parmi $n$)

| Type de tirage | Ordre important ? | Répétition possible ? | Formule |
| :--- | :--- | :--- | :--- |
| **Successif avec remise** | Oui | Oui | $n^{p}$ |
| **Successif sans remise** | Oui | Non | $A_n^{p} = \dfrac{n!}{(n - p)!}$ |
| **Simultané** | Non | Non | $\binom{n}{p} = \dfrac{n!}{p!(n - p)!}$ |

### 2. Règles pratiques
- **Et** (choix successifs / simultanés de catégories) $\implies$ **Multiplication**.
- **Ou** (réunion de cas disjoints) $\implies$ **Addition**.
- **Au moins un** $\implies$ **Total $-$ Aucun** (passage au complémentaire).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une urne contient $4$ boules blanches et $5$ boules rouges. On tire simultanément $3$ boules.
1. Combien de tirages possibles au total ?
2. Combien contiennent au moins une boule blanche ?  
**Corrigé :**  
1. $\binom{9}{3} = \dfrac{9 \times 8 \times 7}{6} = 84$ tirages.
2. Tirages sans boule blanche ($3$ rouges parmi $5$) : $\binom{5}{3} = 10$.  
   Tirages avec au moins une blanche : $84 - 10 = 74$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** On tire **simultanément** $3$ cartes d'un jeu de $32$ cartes. Le nombre de mains est :  
A. $32^{3}$  
B. $A_{32}^{3}$  
C. $\binom{32}{3}$  
D. $3!$  
*Réponse correcte :* C — Tirage simultané = combinaison.

**Question 2 :** On tire **successivement avec remise** $3$ boules d'une urne de $5$ boules. Le nombre de tirages est :  
A. $5^{3} = 125$  
B. $A_5^{3} = 60$  
C. $\binom{5}{3} = 10$  
D. $15$  
*Réponse correcte :* A — Avec remise = $p$-liste ($5^{3}$).

**Question 3 :** On tire **successivement sans remise** $3$ boules d'une urne de $5$ boules. Le nombre de tirages est :  
A. $125$  
B. $60$  
C. $10$  
D. $15$  
*Réponse correcte :* B — Arrangement $A_5^{3} = 5 \times 4 \times 3 = 60$.

**Question 4 :** Dans une classe de $12$ filles et $8$ garçons, combien de couples ($1$ fille, $1$ garçon) peut-on former ?  
A. $20$  
B. $96$  
C. $\binom{20}{2}$  
D. $4$  
*Réponse correcte :* B — $12 \times 8 = 96$.

**Question 5 :** Pour compter les tirages avec « au moins une boule noire », on calcule :  
A. Total $+$ tirages sans noire  
B. Total $-$ tirages sans noire  
C. Tirages avec $1$ noire uniquement  
D. Total $\div 2$  
*Réponse correcte :* B — Complémentaire de « aucune boule noire ».

**Question 6 :** Que vaut $\binom{7}{2}$ ?  
A. $42$  
B. $21$  
C. $14$  
D. $49$  
*Réponse correcte :* B — $\dfrac{7 \times 6}{2} = 21$.

**Question 7 :** On lance $4$ fois de suite une pièce de monnaie. Combien de résultats ordonnés sont possibles ?  
A. $8$  
B. $16$  
C. $4$  
D. $24$  
*Réponse correcte :* B — $2^{4} = 16$.

**Question 8 :** Combien de podiums (1er, 2e) peut-on former avec $10$ coureurs ?  
A. $45$  
B. $90$  
C. $100$  
D. $20$  
*Réponse correcte :* B — L'ordre compte et sans remise : $A_{10}^{2} = 10 \times 9 = 90$.
