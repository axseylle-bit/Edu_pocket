# SÉQUENCE 29 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE H : SCHÉMA DE BERNOULLI ET LOI BINOMIALE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Identifier une épreuve de Bernoulli** (paramètre $p$) et un **schéma de Bernoulli** (paramètres $n$ et $p$).
2. **Calculer des probabilités** $P(X = k)$ pour une variable aléatoire suivant la **loi binomiale $\mathscr{B}(n ; p)$**.
3. **Calculer l'espérance $E(X) = np$** et la variance $V(X) = np(1 - p)$ d'une loi binomiale.

---

## I. Activité préparatoire
Un tireur à l'arc atteint sa cible avec une probabilité $p = 0{,}8$ à chaque tir, de manière indépendante. Il tire $3$ flèches. Soit $X$ le nombre de flèches atteignant la cible.
1. Représenter la situation par un arbre pondéré à $3$ niveaux.
2. Combien de chemins mènent à exactement $2$ succès ? Quelle est la probabilité de chacun ? En déduire $P(X = 2)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Épreuve et schéma de Bernoulli
- Une **épreuve de Bernoulli** est une expérience aléatoire n'ayant que deux issues : **Succès ($S$)** de probabilité $p$, et **Échec ($\overline{S}$)** de probabilité $1 - p$.
- Un **schéma de Bernoulli** de paramètres $n$ et $p$ consiste à répéter **$n$ fois de manière indépendante** une même épreuve de Bernoulli.

### 2. Loi binomiale $\mathscr{B}(n ; p)$
La variable aléatoire $X$ égale au nombre total de succès suit la **loi binomiale $\mathscr{B}(n ; p)$** :
- Pour tout entier $k \in \{0 ; 1 ; \dots ; n\}$ :
  $$P(X = k) = \binom{n}{k} p^{k} (1 - p)^{n - k}$$
- **Espérance :** $E(X) = np$.
- **Variance et écart-type :** $V(X) = np(1 - p)$ et $\sigma(X) = \sqrt{np(1 - p)}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $X \sim \mathscr{B}(5 ; 0{,}4)$. Calculer $P(X = 0)$, $P(X = 2)$, $P(X \ge 1)$ et $E(X)$.  
**Corrigé :**  
- $P(X = 0) = \binom{5}{0}(0{,}4)^{0}(0{,}6)^{5} = 1 \times 1 \times 0{,}07776 = 0{,}07776$.  
- $P(X = 2) = \binom{5}{2}(0{,}4)^{2}(0{,}6)^{3} = 10 \times 0{,}16 \times 0{,}216 = 0{,}3456$.  
- $P(X \ge 1) = 1 - P(X = 0) = 1 - 0{,}07776 = 0{,}92224$.  
- $E(X) = 5 \times 0{,}4 = 2$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une épreuve de Bernoulli comporte :  
A. $2$ issues (Succès et Échec)  
B. $n$ issues  
C. $6$ issues  
D. Une infinité d'issues  
*Réponse correcte :* A — Expérience binaire Succès / Échec.

**Question 2 :** Dans un schéma de Bernoulli, les $n$ épreuves répétées doivent être :  
A. Dépendantes  
B. Identiques et indépendantes  
C. Sans remise  
D. De probabilités toutes égales à $0{,}5$  
*Réponse correcte :* B — Indépendance et même probabilité de succès $p$.

**Question 3 :** Si $X \sim \mathscr{B}(10 ; 0{,}2)$, que vaut $E(X)$ ?  
A. $2$  
B. $8$  
C. $1{,}6$  
D. $5$  
*Réponse correcte :* A — $E(X) = np = 10 \times 0{,}2 = 2$.

**Question 4 :** Si $X \sim \mathscr{B}(10 ; 0{,}2)$, que vaut $V(X)$ ?  
A. $2$  
B. $1{,}6$  
C. $8$  
D. $0{,}16$  
*Réponse correcte :* B — $V(X) = np(1 - p) = 10 \times 0{,}2 \times 0{,}8 = 1{,}6$.

**Question 5 :** Quelle formule donne $P(X = k)$ pour $X \sim \mathscr{B}(n ; p)$ ?  
A. $\binom{n}{k} p^{k} (1 - p)^{n - k}$  
B. $p^{k} (1 - p)^{n - k}$  
C. $\binom{n}{k} p^{n - k} (1 - p)^{k}$  
D. $n p^{k}$  
*Réponse correcte :* A — $\binom{n}{k}$ chemins de probabilité $p^{k}(1 - p)^{n - k}$ chacun.

**Question 6 :** Si $X \sim \mathscr{B}(4 ; 0{,}5)$, que vaut $P(X = 4)$ ?  
A. $\dfrac{1}{2}$  
B. $\dfrac{1}{16}$  
C. $\dfrac{1}{4}$  
D. $\dfrac{4}{16}$  
*Réponse correcte :* B — $\binom{4}{4}(0{,}5)^{4}(0{,}5)^{0} = (0{,}5)^{4} = \dfrac{1}{16}$.

**Question 7 :** Pour calculer $P(X \ge 1)$ dans une loi binomiale, on utilise le plus souvent :  
A. $P(X = 1)$  
B. $1 - P(X = 0)$  
C. $P(X = 0) + P(X = 1)$  
D. $1 - P(X = n)$  
*Réponse correcte :* B — Événement contraire d'« au moins un succès » = « zéro succès ».

**Question 8 :** On lance $12$ fois un dé équilibré et on compte le nombre de $6$ obtenus. $X$ suit la loi :  
A. $\mathscr{B}(6 ; \dfrac{1}{12})$  
B. $\mathscr{B}(12 ; \dfrac{1}{6})$  
C. $\mathscr{B}(12 ; \dfrac{1}{2})$  
D. $\mathscr{B}(1 ; 6)$  
*Réponse correcte :* B — $n = 12$ répétitions indépendantes, succès « obtenir $6$ » de probabilité $p = \dfrac{1}{6}$.
