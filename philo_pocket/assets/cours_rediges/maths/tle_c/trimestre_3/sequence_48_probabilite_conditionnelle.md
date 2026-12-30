# SÉQUENCE 48 : PROBABILITÉ CONDITIONNELLE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer une probabilité conditionnelle** $P_A(B) = \dfrac{P(A \cap B)}{P(A)}$ ($P(A) > 0$).
2. **Construire un arbre pondéré** et appliquer la **formule des probabilités totales** et la **formule de Bayes**.

---

## I. Activité préparatoire
Une urne $U_1$ contient $3$ boules blanches et $2$ noires ; une urne $U_2$ contient $1$ blanche et $4$ noires. On choisit une urne au hasard, puis on tire une boule.
1. Construire l'arbre pondéré de l'expérience.
2. Calculer la probabilité de tirer une boule blanche.

---

## II. Cours structuré et Savoirs fondamentaux

- **Probabilité conditionnelle :** $P_A(B) = \dfrac{P(A \cap B)}{P(A)}$ ($P(A) > 0$) $\Longleftrightarrow P(A \cap B) = P(A) \times P_A(B)$.
- **Probabilités totales :** Si $\{A_1 ; \dots ; A_k\}$ est une partition de $\Omega$, alors pour tout $B$ :
  $$P(B) = \sum_{i=1}^{k} P(A_i) \times P_{A_i}(B)$$
- **Formule de Bayes (inversion) :** $P_B(A_i) = \dfrac{P(A_i) \times P_{A_i}(B)}{P(B)}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Probabilités totales et récurrence probabiliste
Un joueur passe des niveaux successifs : il réussit le niveau $1$ avec probabilité $p_1 = 0{,}8$. S'il réussit le niveau $n$, il réussit le niveau $n + 1$ avec probabilité $0{,}9$ ; s'il échoue au niveau $n$, il réussit le niveau $n + 1$ avec probabilité $0{,}4$. On note $p_n = P(R_n)$.
1. Exprimer $p_{n+1}$ en fonction de $p_n$ par la formule des probabilités totales.
2. En déduire $\lim\limits_{n \to +\infty} p_n$.

**Corrigé :**
1. $\{R_n, \overline{R_n}\}$ forme une partition de $\Omega$ :
   $$p_{n+1} = P(R_n)P_{R_n}(R_{n+1}) + P(\overline{R_n})P_{\overline{R_n}}(R_{n+1}) = 0{,}9\,p_n + 0{,}4(1 - p_n) = 0{,}5\,p_n + 0{,}4$$
2. Suite arithmético-géométrique de raison $a = 0{,}5 \in ]-1 ; 1[$. Point fixe $\ell = 0{,}5\ell + 0{,}4 \Rightarrow 0{,}5\ell = 0{,}4 \Rightarrow \ell = 0{,}8$. Donc $\lim\limits_{n \to +\infty} p_n = 0{,}8$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un arbre pondéré, la probabilité d'un chemin est égale au :  
A. Somme des probabilités des branches  
B. Produit des probabilités des branches  
C. Quotient des probabilités  
D. Carré des probabilités  
*Réponse correcte :* B — *Explication :* $P(A \cap B) = P(A) \times P_A(B)$.

**Question 2 :** Si $P_A(B) = 0{,}7$ et $P(A) = 0{,}5$, alors $P_A(\overline{B})$ vaut :  
A. $0{,}3$  
B. $0{,}5$  
C. $0{,}35$  
D. $0{,}15$  
*Réponse correcte :* A — *Explication :* $P_A(\overline{B}) = 1 - P_A(B) = 1 - 0{,}7 = 0{,}3$.
