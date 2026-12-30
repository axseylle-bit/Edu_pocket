# SÉQUENCE 21 : ALGORITHMIQUE (PARTIE D : SYNTHÈSE BOUCLES ET CONDITIONS)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Combiner boucles et instructions conditionnelles** (comptage, filtrage, recherche de maximum).
2. **Lire et corriger** un algorithme contenant boucle et test.

---

## I. Activité préparatoire
On saisit $n$ notes d'élèves dans une boucle `Pour`. Comment compter combien de notes sont $\ge 10$ ?

```text
Compteur ← 0
Pour i allant de 1 à n Faire
    Lire(note)
    Si note ≥ 10 Alors
        Compteur ← Compteur + 1
    FinSi
FinPour
Afficher(Compteur)
```

---

## II. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour compter le nombre d'éléments vérifiant une condition dans une boucle, on initialise un compteur à :  
A. $1$  
B. $0$  
C. $n$  
D. $-1$  
*Réponse correcte :* B — Avant tout test, le compteur vaut $0$.

**Question 2 :** L'instruction `Compteur ← Compteur + 1` s'appelle une :  
A. Décrémentation  
B. Incrémentation  
C. Division  
D. Comparaison  
*Réponse correcte :* B — Ajoute $1$ à la variable.

**Question 3 :** Si l'on saisit les notes $8, 12, 15, 9$ dans l'algorithme ci-dessus, il affiche :  
A. $4$  
B. $2$  
C. $27$  
D. $15$  
*Réponse correcte :* B — Seules $12$ et $15$ sont $\ge 10$.

**Question 4 :** Pour trouver le maximum d'une liste de nombres positifs, on peut initialiser `Max` à :  
A. $0$ (ou la première valeur)  
B. $+\infty$  
C. $100$  
D. `n`  
*Réponse correcte :* A — Puis on remplace `Max` dès qu'une valeur est plus grande.

**Question 5 :** Dans une boucle `Pour i de 1 à 5`, combien de tests `Si` sont exécutés ?  
A. $1$  
B. $5$  
C. $4$  
D. $10$  
*Réponse correcte :* B — Un test à chaque passage dans la boucle.

**Question 6 :** Pour calculer la moyenne des notes saisies, on a besoin :  
A. D'un accumulateur `Somme` et du nombre `n`  
B. Uniquement du maximum  
C. Uniquement du minimum  
D. D'un booléen  
*Réponse correcte :* A — $\text{Moyenne} = \dfrac{\text{Somme}}{n}$.

**Question 7 :** Si `x = 7` et `Max = 10`, que fait `Si x > Max Alors Max ← x FinSi` ?  
A. `Max` devient $7$  
B. `Max` reste $10$  
C. `x` devient $10$  
D. `Max` devient $17$  
*Réponse correcte :* B — $7 > 10$ est faux.

**Question 8 :** L'ordre des instructions dans une boucle :  
A. N'a aucune importance  
B. Est essentiel pour obtenir le bon résultat  
C. Est toujours aléatoire  
D. Ne dépend pas des variables  
*Réponse correcte :* B — Un algorithme est séquentiel.
