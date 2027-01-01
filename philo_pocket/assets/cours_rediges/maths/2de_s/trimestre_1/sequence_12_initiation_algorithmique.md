# SÉQUENCE 12 : INITIATION À L'ALGORITHMIQUE

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 (Semaine 10 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir un algorithme** et identifier ses trois phases : **entrée**, **traitement**, **sortie**.
2. **Déclarer et manipuler des variables** (entier, réel, booléen, chaîne de caractères) et comprendre l'instruction d'**affectation** ($\leftarrow$).
3. **Utiliser les instructions conditionnelles** (`Si ... Alors ... Sinon ... FinSi`) pour résoudre des problèmes mathématiques simples.

---

## I. Activité préparatoire
Un distributeur automatique de tickets de transport à **Libreville** applique deux tarifs selon l'âge $a$ du passager :
- Si $a < 18$, le billet coûte $500$ FCFA ;
- Sinon, le billet coûte $1\,000$ FCFA.
1. Quelle est la donnée d'entrée ? Quelle est la donnée de sortie ?
2. Écrire en français structuré la suite d'instructions permettant d'afficher le prix du billet.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Notion d'algorithme et de variable
- Un **algorithme** est une suite finie et non ambiguë d'instructions permettant de résoudre un problème à partir de données initiales (**entrées**) pour obtenir un résultat (**sortie**).
- Une **variable** est une zone mémoire nommée qui contient une valeur pouvant évoluer au cours de l'exécution. Les types usuels sont :
  - **Entier** ($\mathbb{Z}$) ; **Réel** ($\mathbb{R}$) ; **Booléen** (`Vrai` ou `Faux`) ; **Chaîne de caractères** (texte).

### B. Affectation, entrées et sorties
- L'**affectation** est notée `X ← expression` : on calcule d'abord la valeur de `expression` à droite, puis on la stocke dans `X`.
  - *Exemple :* Si `A ← 3`, puis `B ← A + 2`, puis `A ← 2 * A`, alors à la fin `B` vaut $5$ et `A` vaut $6$.
  - *Échange de deux variables `A` et `B` :* nécessite une variable temporaire `T` : `T ← A`, `A ← B`, `B ← T`.
- **Entrée :** `Lire(X)` (demande à l'utilisateur de saisir `X`).
- **Sortie :** `Afficher(Y)` (affiche la valeur de `Y`).

### C. Structure conditionnelle (`Si ... Alors ... Sinon`)
Pour exécuter un traitement selon une condition logique $C$ :
```text
Si (condition C) Alors
    Instruction(s) 1
Sinon
    Instruction(s) 2
FinSi
```
- On peut combiner des conditions avec les opérateurs logiques **ET**, **OU** et **NON**.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Suivi de variables (Trace d'exécution)
On considère l'algorithme suivant :
```text
Variables : x, y : réels
Début
    Lire(x)
    y ← 2 * x + 1
    x ← x + y
    Afficher(x, y)
Fin
```
Quelles valeurs affiche cet algorithme si l'utilisateur saisit $x = 3$ ? Puis si $x = -2$ ?

### Exercice 2 : Écrire un algorithme avec conditionnelle
Écrire un algorithme qui lit un nombre réel $x$ et affiche :
- la valeur de $\sqrt{x - 4}$ si $x \ge 4$ ;
- le message `"Calcul impossible dans R"` sinon.

---

## Corrigés détaillés

### Exercice 1
- Pour $x = 3$ : $y \leftarrow 2 \times 3 + 1 = 7$, puis $x \leftarrow 3 + 7 = 10$. Affichage : `10` et `7`.
- Pour $x = -2$ : $y \leftarrow 2 \times (-2) + 1 = -3$, puis $x \leftarrow -2 + (-3) = -5$. Affichage : `-5` et `-3`.

### Exercice 2
```text
Variables : x, res : réels
Début
    Lire(x)
    Si x ≥ 4 Alors
        res ← $\sqrt{x - 4}$
        Afficher(res)
    Sinon
        Afficher("Calcul impossible dans R")
    FinSi
Fin
```

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un algorithme, l'instruction `A ← A + 1` signifie :  
A. Une équation mathématique impossible  
B. On augmente la valeur contenue dans `A` de $1$  
C. On compare `A` à `A + 1`  
D. On efface la variable `A`  
*Réponse correcte :* B — En informatique, `←` est une affectation, pas une égalité algébrique.

**Question 2 :** Après `A ← 5`, `B ← 2`, `A ← B`, `B ← A`, que valent `A` et `B` ?  
A. `A = 2` et `B = 5`  
B. `A = 2` et `B = 2`  
C. `A = 5` et `B = 5`  
D. `A = 5` et `B = 2`  
*Réponse correcte :* B — Sans variable temporaire, l'ancienne valeur de `A` est écrasée.

**Question 3 :** Quel type de variable prend uniquement les valeurs `Vrai` ou `Faux` ?  
A. Entier  
B. Réel  
C. Booléen  
D. Chaîne  
*Réponse correcte :* C — Un booléen représente une valeur de vérité.

**Question 4 :** Si `x = -3`, qu'affiche `Si x > 0 Alors Afficher(x) Sinon Afficher(-x) FinSi` ?  
A. `-3`  
B. `3`  
C. `0`  
D. Rien  
*Réponse correcte :* B — La condition `-3 > 0` est fausse, donc on exécute `-(-3) = 3`.

**Question 5 :** Quelle instruction permet de récupérer une valeur saisie au clavier ?  
A. `Afficher(x)`  
B. `Lire(x)`  
C. `FinSi`  
D. `Variable x`  
*Réponse correcte :* B — `Lire(x)` est l'instruction d'entrée.

**Question 6 :** Pour tester si un entier `n` est pair, on vérifie :  
A. `n / 2 = 0`  
B. Le reste de la division euclidienne de `n` par `2` vaut `0`  
C. `n > 2`  
D. `n * 2 = 0`  
*Réponse correcte :* B — Un entier est pair si son reste modulo $2$ est $0$.

**Question 7 :** La condition `(x ≥ 1) ET (x ≤ 5)` correspond à :  
A. $x \in ]-\infty ; 1] \cup [5 ; +\infty[$  
B. $x \in [1 ; 5]$  
C. $x \in ]1 ; 5[$  
D. $x = 1$ ou $x = 5$  
*Réponse correcte :* B — Les deux inégalités doivent être vraies simultanément.

**Question 8 :** Les trois étapes fondamentales d'un algorithme sont :  
A. Début, Milieu, Fin  
B. Entrée, Traitement, Sortie  
C. Lire, Écrire, Effacer  
D. Si, Alors, Sinon  
*Réponse correcte :* B — On lit les entrées, on effectue le traitement, puis on affiche les sorties.
