# SÉQUENCE 9 : ALGORITHMIQUE (PARTIE B : DÉCLARATION, AFFECTATION)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde LE/STMG doit être capable de :
1. **Déclarer des variables** (entier, réel, chaîne, booléen).
2. **Suivre l'évolution des variables** après une suite d'affectations (`←`).
3. **Écrire un algorithme simple** de calcul de prix, de moyenne ou de remise commerciale.

---

## I. Activité préparatoire
Un magasin applique une remise de $15\,\%$ sur un article de prix initial $P$.
Écrire les instructions permettant de lire $P$, calculer le nouveau prix $N$ et l'afficher.

---

## II. Cours structuré et Savoirs fondamentaux
- **Variables :** boîtes mémoire nommées et typées (`Réel`, `Entier`, `Chaîne`, `Booléen`).
- **Affectation (`X ← expr`) :** évalue `expr` puis remplace le contenu de `X`.
- **Échange de deux valeurs :** nécessite une variable tampon `T` (`T ← A`, `A ← B`, `B ← T`).

---

## III. Exercices d'application & Corrigés

### Exercice
Que vaut `A` et `B` à la fin de :
`A ← 4` ; `B ← 7` ; `A ← A + B` ; `B ← A - B` ; `A ← A - B` ?

**Corrigé :**  
`A = 11`, puis `B = 11 - 7 = 4`, puis `A = 11 - 4 = 7`. Les valeurs de `A` et `B` ont été échangées (`A = 7`, `B = 4`).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Après `X ← 10`, `X ← X - 3`, que vaut `X` ?  
A. $10$  
B. $7$  
C. $3$  
D. $-3$  
*Réponse correcte :* B — $10 - 3 = 7$.

**Question 2 :** Quel symbole désigne l'affectation en pseudo-code ?  
A. `=`  
B. `←`  
C. `→`  
D. `≠`  
*Réponse correcte :* B — Flèche vers la gauche.

**Question 3 :** Pour échanger deux variables `A` et `B` de manière générale, on utilise :  
A. Une instruction `Lire`  
B. Une variable temporaire `T`  
C. Une boucle  
D. `A ← B` puis `B ← A`  
*Réponse correcte :* B — Sans `T`, la première valeur est perdue.

**Question 4 :** L'instruction `Afficher(M)` sert à :  
A. Lire une donnée au clavier  
B. Montrer le résultat à l'utilisateur  
C. Déclarer `M`  
D. Effacer `M`  
*Réponse correcte :* B — Instruction de sortie.

**Question 5 :** Le type d'une variable contenant `"Libreville"` est :  
A. Entier  
B. Réel  
C. Chaîne de caractères  
D. Booléen  
*Réponse correcte :* C — Texte entre guillemets.

**Question 6 :** Après `A ← 2`, `B ← 3 * A`, `A ← 5`, que vaut `B` ?  
A. $15$  
B. $6$  
C. $5$  
D. $2$  
*Réponse correcte :* B — `B` a été calculé quand `A` valait $2$.

**Question 7 :** L'instruction `Lire(n)` est une étape :  
A. D'entrée  
B. De sortie  
C. Conditionnelle  
D. De fin  
*Réponse correcte :* A — Saisie de donnée.

**Question 8 :** Le type adapté pour un nombre de billets vendus est :  
A. Entier  
B. Booléen  
C. Chaîne  
D. Réel négatif  
*Réponse correcte :* A — Quantité entière.
