# SÉQUENCE 14 : ALGORITHMIQUE (PARTIE C : BOUCLES BORNÉES)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Comprendre et exécuter une boucle bornée** `Pour i allant de 1 à N Faire ... FinPour`.
2. **Calculer une somme ou un produit** itératif avec un accumulateur.

---

## I. Activité préparatoire
Calculer la valeur de `S` après l'exécution de :
`S ← 0` ; `Pour i allant de 1 à 4 Faire S ← S + i FinPour` ; `Afficher(S)`.

---

## II. Cours structuré et Savoirs fondamentaux
```text
Pour i allant de début à fin Faire
    Instruction(s)
FinPour
```
Le corps de la boucle s'exécute exactement `(fin - début + 1)` fois (si `début ≤ fin`).

---

## III. Exercices d'application & Corrigés
**Exercice :** Que calcule `P ← 1 ; Pour k allant de 1 à 5 Faire P ← P * k FinPour` ?  
**Corrigé :** $P = 1 \times 2 \times 3 \times 4 \times 5 = 120$ (factorielle $5!$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Combien de fois s'exécute `Pour i allant de 1 à 10 Faire` ?  
A. $9$ fois  
B. $10$ fois  
C. $11$ fois  
D. $1$ fois  
*Réponse correcte :* B — $10 - 1 + 1 = 10$ itérations.

**Question 2 :** Pour calculer la somme $1 + 2 + \dots + n$, on initialise l'accumulateur `S` à :  
A. $1$  
B. $0$  
C. $n$  
D. $-1$  
*Réponse correcte :* B — Élément neutre de l'addition.

**Question 3 :** Pour calculer un produit itératif, on initialise l'accumulateur `P` à :  
A. $0$  
B. $1$  
C. $10$  
D. $2$  
*Réponse correcte :* B — Élément neutre de la multiplication.

**Question 4 :** Après `S ← 0`, `Pour i de 1 à 3 Faire S ← S + 2 FinPour`, `S` vaut :  
A. $3$  
B. $6$  
C. $2$  
D. $5$  
*Réponse correcte :* B — On ajoute $2$ trois fois : $2 + 2 + 2 = 6$.

**Question 5 :** Le mot-clé qui ferme une boucle `Pour` est :  
A. `FinSi`  
B. `FinPour`  
C. `Fin`  
D. `Sinon`  
*Réponse correcte :* B — Fermeture du bloc `Pour`.

**Question 6 :** Une boucle `Pour` est dite « bornée » car :  
A. Elle ne s'arrête jamais  
B. Le nombre de répétitions est connu à l'avance  
C. Elle n'a pas de variable  
D. Elle ne contient que des `Si`  
*Réponse correcte :* B — De `début` à `fin`.

**Question 7 :** Après `S ← 10`, `Pour i de 1 à 2 Faire S ← S - 3 FinPour`, `S` vaut :  
A. $7$  
B. $4$  
C. $10$  
D. $1$  
*Réponse correcte :* B — $10 - 3 - 3 = 4$.

**Question 8 :** Combien de fois s'exécute `Pour k allant de 0 à 4 Faire` ?  
A. $4$ fois  
B. $5$ fois  
C. $3$ fois  
D. $0$ fois  
*Réponse correcte :* B — $0, 1, 2, 3, 4$ : $5$ valeurs.
