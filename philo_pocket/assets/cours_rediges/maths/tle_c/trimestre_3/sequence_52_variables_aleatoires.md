# SÉQUENCE 52 : VARIABLES ALÉATOIRES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer la loi de probabilité et la fonction de répartition $F(x) = P(X \le x)$** d'une variable aléatoire discrète $X$.
2. **Calculer $E(X)$, $V(X)$ et $\sigma(X)$** et utiliser les propriétés de linéarité ($E(aX + b)$, $V(aX + b)$).

---

## I. Activité préparatoire
On tire simultanément $3$ cartes d'un jeu contenant $4$ as et $4$ rois ($8$ cartes). Soit $X$ le nombre d'as tirés.
1. Quelles sont les valeurs prises par $X$ ?
2. Déterminer la loi de probabilité de $X$ et calculer $E(X)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Loi de probabilité :** $p_i = P(X = x_i) \ge 0$ avec $\sum_{i=1}^k p_i = 1$.
- **Fonction de répartition :** $F(x) = P(X \le x)$ (fonction en escalier croissante de $0$ à $1$).
- **Espérance, variance et écart-type :**
  $$E(X) = \sum_{i=1}^{k} x_i p_i, \qquad V(X) = \sum_{i=1}^{k} x_i^{2} p_i - [E(X)]^{2}, \qquad \sigma(X) = \sqrt{V(X)}$$
  - **Propriétés :** $E(aX + b) = a E(X) + b$, $V(aX + b) = a^{2} V(X)$, $\sigma(aX + b) = |a|\sigma(X)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Loi de probabilité et fonction de répartition
Une urne contient $4$ jetons numérotés $1, 2, 3, 4$. On tire successivement avec remise $2$ jetons et on note $X$ le **maximum** des deux numéros obtenus.
1. Déterminer la loi de probabilité de $X$.
2. Calculer $E(X)$ et $V(X)$.

**Corrigé :**
1. $\text{card}(\Omega) = 4^{2} = 16$ couples équiprobables. $X(\Omega) = \{1 ; 2 ; 3 ; 4\}$.
   - $P(X = 1) = \dfrac{1}{16}$ (couple $(1 ; 1)$) ;
   - $P(X = 2) = \dfrac{3}{16}$ (couples $(1 ; 2), (2 ; 1), (2 ; 2)$) ;
   - $P(X = 3) = \dfrac{5}{16}$ ;
   - $P(X = 4) = \dfrac{7}{16}$ (vérification : $\dfrac{1 + 3 + 5 + 7}{16} = 1$).
2. $E(X) = \dfrac{1(1) + 2(3) + 3(5) + 4(7)}{16} = \dfrac{1 + 6 + 15 + 28}{16} = \dfrac{50}{16} = \dfrac{25}{8} = 3{,}125$.
   $E(X^{2}) = \dfrac{1(1) + 4(3) + 9(5) + 16(7)}{16} = \dfrac{1 + 12 + 45 + 112}{16} = \dfrac{170}{16} = 10{,}625$.
   $V(X) = 10{,}625 - (3{,}125)^{2} \approx 0{,}859$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\sigma(X) = 3$, que vaut $\sigma(-2X + 10)$ ?  
A. $-6$  
B. $6$  
C. $16$  
D. $12$  
*Réponse correcte :* B — *Explication :* $\sigma(aX + b) = |a|\,\sigma(X) = |-2| \times 3 = 6$.

**Question 2 :** La fonction de répartition $F(x) = P(X \le x)$ est toujours :  
A. Décroissante  
B. Croissante sur $\mathbb{R}$  
C. Constante  
D. Négative  
*Réponse correcte :* B — *Explication :* Si $x \le y$, $\{X \le x\} \subset \{X \le y\} \Rightarrow F(x) \le F(y)$.
