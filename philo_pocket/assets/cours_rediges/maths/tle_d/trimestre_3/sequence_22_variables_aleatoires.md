# SÉQUENCE 22 : VARIABLES ALÉATOIRES ET LOI BINOMIALE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Déterminer la loi de probabilité et la fonction de répartition $F(x) = P(X \le x)$** d'une variable aléatoire discrète $X$.
2. **Calculer et interpréter $E(X)$, $V(X)$ et $\sigma(X)$**.
3. **Identifier une loi binomiale $\mathcal{B}(n ; p)$**, calculer $P(X = k) = \dbinom{n}{k} p^k (1 - p)^{n-k}$, et utiliser $E(X) = np$, $V(X) = np(1 - p)$.

---

## I. Activité préparatoire
On lance $4$ fois de suite une pièce équilibrée et on note $X$ le nombre de « Face » obtenus.
1. Justifier que $X$ suit la loi binomiale $\mathcal{B}(4 ; 0{,}5)$.
2. Calculer $P(X = 2)$ et l'espérance $E(X)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Variable aléatoire discrète et fonction de répartition
- Une variable aléatoire $X$ associe un réel à chaque issue de $\Omega$. Sa **loi de probabilité** est donnée par $p_i = P(X = x_i)$ avec $\sum_{i=1}^k p_i = 1$.
- **Fonction de répartition :** $F : \mathbb{R} \to [0 ; 1]$ définie par $F(x) = P(X \le x) = \sum_{x_i \le x} p_i$ (fonction en escalier, croissante, valant $0$ avant $x_1$ et $1$ à partir de $x_k$).
- **Espérance, variance, écart-type :**
  $$E(X) = \sum_{i=1}^{k} x_i p_i, \qquad V(X) = \sum_{i=1}^{k} x_i^{2} p_i - [E(X)]^{2}, \qquad \sigma(X) = \sqrt{V(X)}$$
  *(Linéarité : $E(aX + b) = a E(X) + b$ et $V(aX + b) = a^{2} V(X)$.)*

### B. Schéma de Bernoulli et Loi binomiale $\mathcal{B}(n ; p)$
La répétition de $n$ épreuves de Bernoulli identiques et indépendantes (succès de probabilité $p$) définit $X \sim \mathcal{B}(n ; p)$ :
$$P(X = k) = \dbinom{n}{k} p^{k} (1 - p)^{n-k} \quad (0 \le k \le n)$$
$$E(X) = np, \qquad V(X) = np(1 - p), \qquad \sigma(X) = \sqrt{np(1 - p)}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Variable aléatoire et fonction de répartition
Une urne contient $3$ boules rouges et $2$ boules blanches. On tire simultanément $2$ boules. Soit $X$ le nombre de boules blanches tirées.
1. Déterminer la loi de probabilité de $X$ et sa fonction de répartition $F$.
2. Calculer $E(X)$ et $V(X)$.

**Corrigé :**
1. $\text{card}(\Omega) = \dbinom{5}{2} = 10$. $X(\Omega) = \{0 ; 1 ; 2\}$.
   - $P(X = 0) = \dfrac{\dbinom{3}{2}}{10} = \dfrac{3}{10} = 0{,}3$ ;
   - $P(X = 1) = \dfrac{\dbinom{3}{1}\dbinom{2}{1}}{10} = \dfrac{6}{10} = 0{,}6$ ;
   - $P(X = 2) = \dfrac{\dbinom{2}{2}}{10} = \dfrac{1}{10} = 0{,}1$.
   Fonction de répartition $F$ : $F(x) = 0$ si $x < 0$ ; $0{,}3$ si $0 \le x < 1$ ; $0{,}9$ si $1 \le x < 2$ ; $1$ si $x \ge 2$.
2. $E(X) = 0(0{,}3) + 1(0{,}6) + 2(0{,}1) = 0{,}8$.
   $V(X) = [0 + 1(0{,}6) + 4(0{,}1)] - 0{,}8^{2} = 1 - 0{,}64 = 0{,}36$ ($\sigma(X) = 0{,}6$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $X \sim \mathcal{B}(100 ; 0{,}2)$, alors $\sigma(X)$ vaut :  
A. $20$  
B. $16$  
C. $4$  
D. $8$  
*Réponse correcte :* C — *Explication :* $V(X) = 100 \times 0{,}2 \times 0{,}8 = 16$, donc $\sigma(X) = \sqrt{16} = 4$.

**Question 2 :** Si $V(X) = 3$, que vaut $V(2X + 5)$ ?  
A. $6$  
B. $11$  
C. $12$  
D. $17$  
*Réponse correcte :* C — *Explication :* $V(aX + b) = a^{2} V(X) = 2^{2} \times 3 = 12$.
