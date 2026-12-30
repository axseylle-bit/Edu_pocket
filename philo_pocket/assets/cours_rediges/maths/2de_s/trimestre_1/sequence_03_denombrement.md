# SÉQUENCE 3 : DÉNOMBREMENT

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 (Semaine 2 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer le cardinal d'un ensemble fini** ($\text{card}(A)$), de la réunion ($\text{card}(A \cup B)$) et du complémentaire ($\text{card}(\overline{A})$).
2. **Utiliser le produit cartésien** $E \times F$ et le principe multiplicatif ($\text{card}(E \times F) = \text{card}(E) \times \text{card}(F)$).
3. **Construire et exploiter un arbre de choix** ou un **tableau à double entrée** pour dénombrer sans omission ni répétition.
4. **Dénombrer des $p$-listes (tirages successifs avec remise)** et des **arrangements simples (tirages successifs sans remise)** dans des cas élémentaires.

---

## I. Activité préparatoire
Dans une classe de 2nde S à **Libreville** comptant $40$ élèves :
- $24$ élèves aiment les Mathématiques ;
- $18$ élèves aiment la Physique-Chimie ;
- $10$ élèves aiment les deux disciplines.
1. Combien d'élèves aiment au moins l'une des deux disciplines ?
2. Combien d'élèves n'aiment ni les Mathématiques ni la Physique-Chimie ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Cardinal d'un ensemble fini, réunion et complémentaire
- Le **cardinal** d'un ensemble fini $E$, noté $\text{card}(E)$, est le nombre d'éléments de $E$. Par convention, $\text{card}(\varnothing) = 0$.
- **Formule du crible (pour deux parties $A$ et $B$ de $E$) :**
  $$\text{card}(A \cup B) = \text{card}(A) + \text{card}(B) - \text{card}(A \cap B)$$
  Si $A$ et $B$ sont **disjoints** ($A \cap B = \varnothing$), alors $\text{card}(A \cup B) = \text{card}(A) + \text{card}(B)$.
- **Complémentaire :** Si $\overline{A}$ désigne le complémentaire de $A$ dans $E$, alors :
  $$\text{card}(\overline{A}) = \text{card}(E) - \text{card}(A)$$

#### B. Produit cartésien et principe multiplicatif
- Le **produit cartésien** de deux ensembles $E$ et $F$, noté $E \times F$, est l'ensemble des couples $(x ; y)$ tels que $x \in E$ et $y \in F$.
- **Cardinal du produit cartésien :** $\text{card}(E \times F) = \text{card}(E) \times \text{card}(F)$.
- **Principe multiplicatif :** Si une expérience se décompose en $k$ étapes successives offrant respectivement $n_1, n_2, \dots, n_k$ choix indépendants, le nombre total d'issues est :
  $$N = n_1 \times n_2 \times \dots \times n_k$$

#### C. Outils de dénombrement : tableaux, arbres et tirages
- **Tableau à double entrée :** idéal pour croiser 2 critères (ex. lancer de deux dés : $6 \times 6 = 36$ issues).
- **Arbre de choix :** idéal pour suivre des étapes successives (avec ou sans répétition).
- **Tirages successifs de $p$ éléments parmi $n$ :**
  - *Avec remise ($p$-listes) :* chaque tirage a $n$ choix $\Rightarrow n^{p}$ possibilités.
  - *Sans remise :* le nombre de choix diminue de $1$ à chaque étape $\Rightarrow n \times (n - 1) \times \dots \times (n - p + 1)$ possibilités.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Diagrammes et cardinaux
Dans un club scientifique de $60$ membres, $35$ font de la robotique, $28$ font de l'astronomie et $12$ pratiquent les deux activités.
1. Calculer le nombre de membres pratiquant au moins une de ces deux activités.
2. Combien de membres ne pratiquent aucune des deux ?

### Niveau 2 : Principe multiplicatif et arbres
1. Un restaurant de **Franceville** propose $3$ entrées, $4$ plats principaux et $2$ desserts. Combien de menus complets (entrée + plat + dessert) peut-on composer ?
2. On forme des codes à $3$ chiffres choisis dans $\{1 ; 2 ; 3 ; 4 ; 5\}$.
   a. Combien de codes peut-on former si les répétitions de chiffres sont autorisées ?
   b. Combien de codes peut-on former si les $3$ chiffres sont distincts deux à deux ?

### Niveau 3 : Badges d'accès au port d'Owendo
Un badge d'accès comporte $2$ lettres majuscules choisies parmi $\{A ; B ; C ; D\}$ suivies de $3$ chiffres choisis parmi $\{0 ; 1 ; \dots ; 9\}$.
1. Combien de badges distincts peut-on créer au total ?
2. Combien de badges commencent par la lettre $A$ et se terminent par un chiffre pair ?

---

## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. $\text{card}(R \cup A) = 35 + 28 - 12 = 51$ membres.
2. $\text{card}(\overline{R \cup A}) = 60 - 51 = 9$ membres.

### Niveau 2
1. $3 \times 4 \times 2 = 24$ menus complets.
2. a. Avec répétition : $5^{3} = 125$ codes.  
   b. Chiffres distincts : $5 \times 4 \times 3 = 60$ codes.

### Niveau 3
1. $4 \times 4 \times 10 \times 10 \times 10 = 16\,000$ badges.
2. $1 \times 4 \times 10 \times 10 \times 5 = 2\,000$ badges (le dernier chiffre pair a $5$ choix : $0, 2, 4, 6, 8$).

---

## IV. Évaluation Sommative & Mini-Quiz (8 questions)

**Question 1 :** Si $\text{card}(A) = 15$, $\text{card}(B) = 12$ et $\text{card}(A \cap B) = 4$, que vaut $\text{card}(A \cup B)$ ?  
A. $27$  
B. $23$  
C. $31$  
D. $19$  
*Réponse correcte :* B  
*Explication :* $15 + 12 - 4 = 23$.

**Question 2 :** Combien de couples $(x ; y)$ contient $E \times F$ si $\text{card}(E) = 5$ et $\text{card}(F) = 7$ ?  
A. $12$  
B. $35$  
C. $2$  
D. $7^{5}$  
*Réponse correcte :* B  
*Explication :* $\text{card}(E \times F) = 5 \times 7 = 35$.

**Question 3 :** On lance une pièce de monnaie $4$ fois de suite. Le nombre total d'issues possibles est :  
A. $8$  
B. $16$  
C. $4$  
D. $12$  
*Réponse correcte :* B  
*Explication :* $2^{4} = 16$ issues.

**Question 4 :** Si $A$ et $B$ sont disjoints, alors $\text{card}(A \cup B)$ vaut :  
A. $\text{card}(A) \times \text{card}(B)$  
B. $\text{card}(A) + \text{card}(B)$  
C. $\text{card}(A) - \text{card}(B)$  
D. $0$  
*Réponse correcte :* B  
*Explication :* $\text{card}(A \cap B) = 0$, donc on additionne directement.

**Question 5 :** Combien de nombres de $2$ chiffres distincts peut-on former avec $\{1 ; 2 ; 3 ; 4\}$ ?  
A. $16$  
B. $12$  
C. $8$  
D. $24$  
*Réponse correcte :* B  
*Explication :* $4$ choix pour les dizaines, puis $3$ choix pour les unités : $4 \times 3 = 12$.

**Question 6 :** Dans un ensemble $E$ de $30$ éléments, si $\text{card}(A) = 19$, que vaut $\text{card}(\overline{A})$ ?  
A. $19$  
B. $11$  
C. $49$  
D. $1$  
*Réponse correcte :* B  
*Explication :* $30 - 19 = 11$.

**Question 7 :** On tire successivement avec remise $2$ boules dans une urne contenant $6$ boules numérotées. Le nombre de tirages possibles est :  
A. $12$  
B. $30$  
C. $36$  
D. $64$  
*Réponse correcte :* C  
*Explication :* $6 \times 6 = 36$.

**Question 8 :** Pour deux ensembles $A$ et $B$, si $\text{card}(A \cup B) = 25$, $\text{card}(A) = 14$ et $\text{card}(B) = 16$, alors $\text{card}(A \cap B)$ vaut :  
A. $5$  
B. $2$  
C. $30$  
D. $11$  
*Réponse correcte :* A  
*Explication :* $\text{card}(A \cap B) = 14 + 16 - 25 = 5$.
