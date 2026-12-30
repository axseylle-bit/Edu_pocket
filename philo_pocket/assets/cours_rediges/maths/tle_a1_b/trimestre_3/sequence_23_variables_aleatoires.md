# SÉQUENCE 23 : VARIABLES ALÉATOIRES (LOI DE PROBABILITÉ, ESPÉRANCE, VARIANCE, ÉCART-TYPE)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Déterminer la loi de probabilité** d'une variable aléatoire discrète $X$ (valeurs $x_i$ et probabilités $p_i = P(X = x_i)$).
2. **Calculer et interpréter l'espérance mathématique** $E(X)$, la **variance** $V(X)$ et l'**écart-type** $\sigma(X)$.
3. **Utiliser la fonction de répartition** $F(x) = P(X \le x)$ et déterminer si un jeu est équitable ($E(X) = 0$).

---

## I. Activité préparatoire
Lors d'une kermesse à **Libreville**, un joueur paie $500\text{ FCFA}$ pour lancer un dé équilibré à $6$ faces. S'il obtient $6$, il reçoit $2\,000\text{ FCFA}$ ; s'il obtient $4$ ou $5$, il reçoit $500\text{ FCFA}$ ; sinon il ne reçoit rien.
1. Quelles sont les valeurs possibles du gain algébrique $X$ (montant reçu moins mise de $500\text{ FCFA}$) ?
2. Calculer la probabilité de chacune de ces valeurs.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Variable aléatoire et loi de probabilité
Une **variable aléatoire** $X$ est une application qui associe un nombre réel à chaque issue de l'univers $\Omega$.
- Soit $X(\Omega) = \{x_1 ; x_2 ; \dots ; x_k\}$ l'ensemble des valeurs prises par $X$.
- Définir la **loi de probabilité de $X$**, c'est associer à chaque valeur $x_i$ sa probabilité $p_i = P(X = x_i)$, présentée dans un tableau vérifiant :
  $$\sum_{i=1}^{k} p_i = 1$$

### B. Espérance, variance et écart-type
- **Espérance mathématique :** $E(X) = \sum_{i=1}^{k} x_i \, p_i = x_1 p_1 + x_2 p_2 + \dots + x_k p_k$.
  *(C'est le gain moyen espéré sur un grand nombre de parties. Un jeu est **équitable** si $E(X) = 0$.)*
- **Variance :**
  $$V(X) = \sum_{i=1}^{k} (x_i - E(X))^{2} p_i = \left(\sum_{i=1}^{k} x_i^{2} p_i\right) - [E(X)]^{2}$$
- **Écart-type :** $\sigma(X) = \sqrt{V(X)}$ (mesure la dispersion des valeurs autour de $E(X)$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Loi, espérance et variance
Soit $X$ une variable aléatoire dont la loi de probabilité est :

| $x_i$ | $-2$ | $0$ | $3$ | $5$ |
| :--- | :--- | :--- | :--- | :--- |
| $P(X = x_i)$ | $0{,}3$ | $0{,}2$ | $a$ | $0{,}1$ |

1. Déterminer $a$.
2. Calculer $E(X)$, $V(X)$ et $\sigma(X)$ (à $10^{-2}$ près).

**Corrigé :**
1. $0{,}3 + 0{,}2 + a + 0{,}1 = 1 \Leftrightarrow 0{,}6 + a = 1 \Leftrightarrow a = 0{,}4$.
2. $E(X) = (-2)(0{,}3) + 0(0{,}2) + 3(0{,}4) + 5(0{,}1) = -0{,}6 + 0 + 1{,}2 + 0{,}5 = 1{,}1$.
   $E(X^{2}) = (-2)^{2}(0{,}3) + 0^{2}(0{,}2) + 3^{2}(0{,}4) + 5^{2}(0{,}1) = 1{,}2 + 0 + 3{,}6 + 2{,}5 = 7{,}3$.
   $V(X) = 7{,}3 - (1{,}1)^{2} = 7{,}3 - 1{,}21 = 6{,}09$.
   $\sigma(X) = \sqrt{6{,}09} \approx 2{,}47$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un jeu est dit **équitable** lorsque l'espérance du gain algébrique $X$ vérifie :  
A. $E(X) > 0$  
B. $E(X) = 0$  
C. $E(X) = 1$  
D. $V(X) = 0$  
*Réponse correcte :* B — *Explication :* En moyenne, ni le joueur ni l'organisateur ne gagne à long terme.

**Question 2 :** Si $E(X^{2}) = 14$ et $E(X) = 3$, alors $V(X)$ vaut :  
A. $11$  
B. $5$  
C. $17$  
D. $\sqrt{5}$  
*Réponse correcte :* B — *Explication :* $V(X) = E(X^{2}) - [E(X)]^{2} = 14 - 3^{2} = 5$.
