# SÉQUENCE 14 : STATISTIQUES (PARTIE A : SÉRIES DISCRÈTES, PARAMÈTRES DE POSITION)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer les effectifs cumulés croissants (ECC) et fréquences cumulées croissantes (FCC)** d'une série statistique discrète.
2. **Calculer et interpréter la moyenne** $\bar{x}$, le **mode**, la **médiane** ($M_e$) et les **quartiles** ($Q_1, Q_3$).
3. **Construire un diagramme en bâtons** ou un **diagramme en boîte** (boîte à moustaches).

---

## I. Activité préparatoire
Les notes sur $20$ obtenues par $15$ élèves d'une classe de 2nde S à Libreville sont :
$$8 ; 9 ; 10 ; 10 ; 11 ; 12 ; 12 ; 12 ; 13 ; 14 ; 14 ; 15 ; 16 ; 17 ; 18$$
1. Calculer la moyenne $\bar{x}$ de la classe.
2. Quelle note sépare le groupe en deux moitiés égales (au moins $50\,\%$ en dessous, au moins $50\,\%$ au-dessus) ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Effectifs, fréquences et paramètres de position
Soit une série discrète de modalités ordonnées $x_1 < x_2 < \dots < x_p$ d'effectifs $n_1, n_2, \dots, n_p$ et d'effectif total $N = \sum_{i=1}^{p} n_i$.
- **Fréquence :** $f_i = \dfrac{n_i}{N}$ (toujours $\sum f_i = 1$, ou $100\,\%$).
- **Moyenne arithmétique :**
  $$\bar{x} = \dfrac{n_1 x_1 + n_2 x_2 + \dots + n_p x_p}{N} = \dfrac{1}{N} \sum_{i=1}^{p} n_i x_i$$
- **Linéarité de la moyenne :** Si $y_i = a x_i + b$, alors $\bar{y} = a\bar{x} + b$.
- **Mode :** valeur du caractère correspondant au plus grand effectif.

### B. Médiane et quartiles
- **Médiane ($M_e$) :** valeur qui partage la série ordonnée en deux groupes de même effectif :
  - Si $N = 2k + 1$ (impair), $M_e$ est la $(k + 1)$-ième valeur.
  - Si $N = 2k$ (pair), $M_e$ est la demi-somme de la $k$-ième et de la $(k + 1)$-ième valeur.
- **Premier quartile ($Q_1$) :** plus petite valeur de la série telle qu'au moins $25\,\%$ (soit $\dfrac{N}{4}$) des valeurs lui soient inférieures ou égales.
- **Troisième quartile ($Q_3$) :** plus petite valeur de la série telle qu'au moins $75\,\%$ (soit $\dfrac{3N}{4}$) des valeurs lui soient inférieures ou égales.
- **Écart interquartile :** $Q_3 - Q_1$ (mesure la dispersion des $50\,\%$ centraux).

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Tableau statistique complet
Le nombre d'absences par trimestre relevé sur $40$ élèves est résumé ci-dessous :

| Nombre d'absences ($x_i$) | $0$ | $1$ | $2$ | $3$ | $4$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Effectif ($n_i$)** | $12$ | $10$ | $8$ | $6$ | $4$ |

1. Calculer les effectifs cumulés croissants (ECC).
2. Calculer la moyenne $\bar{x}$, le mode, la médiane $M_e$, $Q_1$ et $Q_3$.

---

## Corrigés détaillés

### Exercice 1
1. ECC : $12$ ($x_i=0$) ; $22$ ($x_i=1$) ; $30$ ($x_i=2$) ; $36$ ($x_i=3$) ; $40$ ($x_i=4$).
2. - $\bar{x} = \dfrac{12(0) + 10(1) + 8(2) + 6(3) + 4(4)}{40} = \dfrac{0 + 10 + 16 + 18 + 16}{40} = \dfrac{60}{40} = 1{,}5$ absence.
   - **Mode :** $0$ (effectif maximal $12$).
   - **Médiane :** $N = 40$ (pair) $\Rightarrow$ moyenne entre la $20$-ième et la $21$-ième valeur. Comme $\text{ECC}(0) = 12 < 20$ et $\text{ECC}(1) = 22 \ge 21$, la $20$-ième et la $21$-ième valeur valent $1$, donc $M_e = 1$.
   - **$Q_1$ :** $\dfrac{40}{4} = 10$-ième valeur $\Rightarrow Q_1 = 0$ (car $\text{ECC}(0) = 12 \ge 10$).
   - **$Q_3$ :** $\dfrac{3 \times 40}{4} = 30$-ième valeur $\Rightarrow Q_3 = 2$ (car $\text{ECC}(2) = 30 \ge 30$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La somme des fréquences d'une série statistique vaut toujours :  
A. $N$  
B. $1$ (ou $100\,\%$)  
C. $\bar{x}$  
D. $0$  
*Réponse correcte :* B — Par définition, $\sum \dfrac{n_i}{N} = \dfrac{N}{N} = 1$.

**Question 2 :** Pour la série ordonnée $\{2 ; 5 ; 7 ; 10 ; 14\}$, la médiane vaut :  
A. $7$  
B. $7{,}6$  
C. $5$  
D. $10$  
*Réponse correcte :* A — $N = 5$, la $3$-ième valeur est $7$.

**Question 3 :** Si toutes les notes d'un devoir augmentent de $2$ points, la moyenne :  
A. Ne change pas  
B. Augmente de $2$ points  
C. Est multipliée par $2$  
D. Diminue de $2$ points  
*Réponse correcte :* B — Linéarité de la moyenne : $\overline{x + 2} = \bar{x} + 2$.

**Question 4 :** Le premier quartile $Q_1$ correspond au rang d'au moins :  
A. $50\,\%$ des données  
B. $25\,\%$ des données  
C. $75\,\%$ des données  
D. $10\,\%$ des données  
*Réponse correcte :* B — Un quart de l'effectif total.

**Question 5 :** Le mode d'une série est :  
A. La plus grande valeur $x_i$  
B. La valeur ayant le plus grand effectif  
C. La moyenne des valeurs extrêmes  
D. Toujours égal à la médiane  
*Réponse correcte :* B — C'est la modalité la plus fréquente.

**Question 6 :** L'écart interquartile est égal à :  
A. $Q_3 + Q_1$  
B. $Q_3 - Q_1$  
C. $\text{Max} - \text{Min}$  
D. $M_e - Q_1$  
*Réponse correcte :* B — Différence entre le $3$-ième et le $1$-er quartile.

**Question 7 :** Pour $N = 28$ valeurs ordonnées, quel est le rang de $Q_3$ ?  
A. $7$  
B. $14$  
C. $21$  
D. $22$  
*Réponse correcte :* C — $\dfrac{3 \times 28}{4} = 21$.

**Question 8 :** La moyenne de $4 ; 8 ; 12$ est :  
A. $6$  
B. $8$  
C. $10$  
D. $24$  
*Réponse correcte :* B — $\dfrac{4 + 8 + 12}{3} = 8$.
