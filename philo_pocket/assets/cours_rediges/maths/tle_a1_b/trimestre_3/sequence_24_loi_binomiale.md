# SÉQUENCE 24 : LOI BINOMIALE (INDÉPENDANCE, SCHÉMA DE BERNOULLI)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Identifier un schéma de Bernoulli** de paramètres $n$ et $p$ (répétition de $n$ épreuves de Bernoulli identiques et indépendantes).
2. **Calculer la probabilité $P(X = k) = \dbinom{n}{k} p^k (1 - p)^{n - k}$** pour une variable aléatoire $X$ suivant la loi binomiale $\mathcal{B}(n ; p)$.
3. **Connaître et utiliser les formules d'espérance et de variance** : $E(X) = np$, $V(X) = np(1 - p)$, $\sigma(X) = \sqrt{np(1 - p)}$.

---

## I. Activité préparatoire
Un tireur à l'arc atteint sa cible à chaque flèche avec une probabilité $p = 0{,}8$, de façon indépendante d'un tir à l'autre. Il tire $3$ flèches.
1. Quelle est la probabilité qu'il atteigne la cible exactement $3$ fois ?
2. Quelle est la probabilité qu'il atteigne la cible exactement $2$ fois ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Épreuve et Schéma de Bernoulli
- Une **épreuve de Bernoulli** de paramètre $p \in [0 ; 1]$ est une expérience aléatoire à exactement **deux issues** : *Succès* ($S$, de probabilité $p$) et *Échec* ($\overline{S}$, de probabilité $q = 1 - p$).
- Un **schéma de Bernoulli** de paramètres $n$ et $p$ consiste à répéter **$n$ fois de manière indépendante** la même épreuve de Bernoulli de paramètre $p$.

### B. Loi binomiale $\mathcal{B}(n ; p)$
Soit $X$ la variable aléatoire comptant le **nombre total de succès** obtenus au cours des $n$ répétitions. On dit que $X$ suit la **loi binomiale de paramètres $n$ et $p$**, notée $X \sim \mathcal{B}(n ; p)$ :
- Pour tout entier $k \in \{0 ; 1 ; \dots ; n\}$ :
  $$P(X = k) = \dbinom{n}{k} p^{k} (1 - p)^{n - k}$$
- **Probabilité d'obtenir au moins un succès :** $P(X \ge 1) = 1 - P(X = 0) = 1 - (1 - p)^{n}$.
- **Espérance, variance et écart-type :**
  $$E(X) = np, \qquad V(X) = np(1 - p), \qquad \sigma(X) = \sqrt{np(1 - p)}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Contrôle de production
Une machine produit des ampoules avec une probabilité de $0{,}1$ qu'une ampoule soit défectueuse, de façon indépendante. On prélève au hasard un lot de $5$ ampoules et on note $X$ le nombre d'ampoules défectueuses.
1. Justifier que $X$ suit une loi binomiale et préciser ses paramètres.
2. Calculer $P(X = 0)$, $P(X = 1)$ et $P(X \ge 1)$ (arrondir à $10^{-3}$ près).
3. Calculer l'espérance $E(X)$ et l'écart-type $\sigma(X)$.

**Corrigé :**
1. On répète $n = 5$ fois de manière indépendante une épreuve de Bernoulli (ampoule défectueuse avec $p = 0{,}1$). Donc $X \sim \mathcal{B}(5 ; 0{,}1)$.
2. $P(X = 0) = \dbinom{5}{0}(0{,}1)^{0}(0{,}9)^{5} = 0{,}9^{5} \approx 0{,}590$.
   $P(X = 1) = \dbinom{5}{1}(0{,}1)^{1}(0{,}9)^{4} = 5 \times 0{,}1 \times 0{,}6561 \approx 0{,}328$.
   $P(X \ge 1) = 1 - P(X = 0) \approx 1 - 0{,}590 = 0{,}410$.
3. $E(X) = 5 \times 0{,}1 = 0{,}5$ et $\sigma(X) = \sqrt{5 \times 0{,}1 \times 0{,}9} = \sqrt{0{,}45} \approx 0{,}671$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $X \sim \mathcal{B}(20 ; 0{,}4)$, alors $E(X)$ vaut :  
A. $4{,}8$  
B. $8$  
C. $12$  
D. $2{,}19$  
*Réponse correcte :* B — *Explication :* $E(X) = np = 20 \times 0{,}4 = 8$.

**Question 2 :** Si $X \sim \mathcal{B}(10 ; 0{,}2)$, alors $V(X)$ vaut :  
A. $2$  
B. $1{,}6$  
C. $8$  
D. $0{,}16$  
*Réponse correcte :* B — *Explication :* $V(X) = np(1 - p) = 10 \times 0{,}2 \times 0{,}8 = 1{,}6$.
