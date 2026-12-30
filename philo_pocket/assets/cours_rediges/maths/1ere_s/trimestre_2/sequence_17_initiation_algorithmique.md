# SÉQUENCE 17 : INITIATION À L'ALGORITHMIQUE

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Identifier et manipuler les variables** (entier, réel, booléen, chaîne) et l'affectation.
2. **Utiliser les structures conditionnelles** (`Si ... Alors ... Sinon ... FinSi`) pour traduire un raisonnement mathématique.
3. **Concevoir des boucles bornées (`Pour`) et non bornées (`TantQue`)**, notamment pour calculer une somme ou déterminer un seuil d'une suite.

---

## I. Activité préparatoire
On souhaite déterminer le plus petit entier naturel $n$ tel que $2^{n} > 1\,000$.
1. Quelle suite numérique modélise cette recherche ?
2. Comment automatiser les essais successifs sans connaître à l'avance le nombre d'étapes nécessaires ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Variables, entrées, sorties et affectation
Un **algorithme** est une suite finie et ordonnée d'instructions permettant de résoudre un problème.
- **Affectation :** `x ← expression` calcule la valeur de `expression` et la stocke dans la variable `x` (en remplaçant son ancienne valeur).
- **Entrée / Sortie :** `Lire(x)` demande une valeur à l'utilisateur ; `Afficher(x)` restitue le résultat.

### 2. Instruction conditionnelle
```text
Si condition Alors
    bloc d'instructions 1
Sinon
    bloc d'instructions 2
FinSi
```
*Exemple mathématique :* Calcul du discriminant $\Delta = b^{2} - 4ac$ pour résoudre $ax^{2} + bx + c = 0$.

### 3. Boucles itératives
- **Boucle bornée (`Pour`)** lorsque le nombre d'itérations est connu à l'avance :
  ```text
  S ← 0
  Pour k allant de 1 à n Faire
      S ← S + k
  FinPour
  ```
- **Boucle non bornée (`TantQue`)** lorsque la condition d'arrêt dépend d'un seuil :
  ```text
  n ← 0 ; u ← 1
  TantQue u ≤ 1000 Faire
      u ← 2 * u
      n ← n + 1
  FinTantQue
  ```

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Que contient la variable `b` après l'exécution de :
```text
a ← 3
b ← 5
a ← a + b
b ← a - b
a ← a - b
```
**Corrigé :**  
Ligne 1 : $a = 3$. Ligne 2 : $b = 5$.  
Ligne 3 : $a = 3 + 5 = 8$.  
Ligne 4 : $b = 8 - 5 = 3$.  
Ligne 5 : $a = 8 - 3 = 5$.  
Cet algorithme **échange** les valeurs de $a$ et $b$ sans variable auxiliaire. À la fin, $b = 3$.

**Exercice 2 :** Écrire un algorithme calculant le terme $u_n$ de la suite définie par $u_0 = 4$ et $u_{k+1} = 3u_k - 2$ pour un entier $n$ donné.  
**Corrigé :**
```text
Lire(n)
u ← 4
Pour k allant de 1 à n Faire
    u ← 3 * u - 2
FinPour
Afficher(u)
```

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Après `x ← 4 ; y ← x + 2 ; x ← y * 3`, que vaut `x` ?  
A. $4$  
B. $6$  
C. $18$  
D. $12$  
*Réponse correcte :* C — `y` vaut $4 + 2 = 6$, puis `x` prend la valeur $6 \times 3 = 18$.

**Question 2 :** Quelle structure utilise-t-on pour répéter une action exactement $10$ fois ?  
A. `Si ... Alors`  
B. `TantQue` uniquement  
C. `Pour k allant de 1 à 10`  
D. `Lire`  
*Réponse correcte :* C — Une boucle `Pour` est adaptée lorsque le nombre de répétitions est connu.

**Question 3 :** Pour chercher le premier rang $n$ où $u_n > 500$, quelle boucle choisir ?  
A. `Pour`  
B. `TantQue u ≤ 500`  
C. `Si`  
D. Aucune boucle  
*Réponse correcte :* B — On continue tant que le seuil $500$ n'est pas dépassé.

**Question 4 :** Que calcule l'algorithme `S ← 0 ; Pour k de 1 à 4 Faire S ← S + k*k FinPour` ?  
A. $10$  
B. $14$  
C. $30$  
D. $16$  
*Réponse correcte :* C — $1^{2} + 2^{2} + 3^{2} + 4^{2} = 1 + 4 + 9 + 16 = 30$.

**Question 5 :** Quelle condition permet de tester si un entier `n` est pair ?  
A. `n / 2 = 0`  
B. `n mod 2 = 0`  
C. `n * 2 = 0`  
D. `n mod 2 = 1`  
*Réponse correcte :* B — Le reste de la division euclidienne de `n` par $2$ doit être nul.

**Question 6 :** Que se passe-t-il si la condition d'une boucle `TantQue` reste toujours vraie ?  
A. L'algorithme affiche $0$  
B. L'algorithme s'arrête immédiatement  
C. On obtient une boucle infinie  
D. La variable devient négative  
*Réponse correcte :* C — Sans modification menant à la sortie, la boucle ne termine jamais.

**Question 7 :** Dans `Si x ≥ 0 Alors y ← x Sinon y ← -x FinSi`, l'algorithme calcule :  
A. $x^{2}$  
B. $|x|$  
C. $-x$  
D. $\sqrt{x}$  
*Réponse correcte :* B — C'est la définition de la valeur absolue $|x|$.

**Question 8 :** Après `u ← 2 ; Pour k de 1 à 3 Faire u ← 2*u + 1 FinPour`, que vaut `u` ?  
A. $5$  
B. $11$  
C. $23$  
D. $47$  
*Réponse correcte :* C — $k=1 : 5$, $k=2 : 11$, $k=3 : 23$.
