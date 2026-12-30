# SÉQUENCE 29 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE H : ESPÉRANCE, VARIANCE ET LOI BINOMIALE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer l'espérance mathématique $E(X)$, la variance $V(X)$ et l'écart-type $\sigma(X)$** d'une variable aléatoire.
2. **Reconnaître un schéma de Bernoulli** et une **loi binomiale** $\mathscr{B}(n ; p)$.
3. **Calculer des probabilités** $P(X = k)$ et l'espérance $E(X) = np$ d'une loi binomiale.

---

## I. Activité préparatoire
Un jeu coûte $200\text{ FCFA}$ pour lancer un dé équilibré : on gagne $600\text{ FCFA}$ si le $6$ sort, $0\text{ FCFA}$ sinon. Soit $X$ le gain net ($+400$ ou $-200$).
1. Établir la loi de probabilité de $X$.
2. Calculer le gain moyen espéré sur un grand nombre de parties : $400 \times \dfrac{1}{6} + (-200) \times \dfrac{5}{6}$. Le jeu est-il favorable au joueur ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Espérance, variance et écart-type
Pour une variable aléatoire $X$ prenant les valeurs $x_1, \dots, x_n$ avec les probabilités $p_1, \dots, p_n$ :
- **Espérance mathématique :**
  $$E(X) = \sum_{i=1}^{n} x_i p_i = x_1 p_1 + x_2 p_2 + \dots + x_n p_n$$
  *(Un jeu est **équitable** si $E(X) = 0$.)*
- **Variance et écart-type :**
  $$V(X) = \sum_{i=1}^{n} p_i (x_i - E(X))^{2} = \left(\sum_{i=1}^{n} p_i x_i^{2}\right) - [E(X)]^{2} \quad ; \quad \sigma(X) = \sqrt{V(X)}$$

### 2. Loi binomiale $\mathscr{B}(n ; p)$
Lorsqu'on répète **$n$ fois de manière indépendante** une épreuve de Bernoulli à deux issues (Succès de probabilité $p$, Échec de probabilité $1 - p$), la variable aléatoire $X$ comptant le nombre de succès suit la **loi binomiale $\mathscr{B}(n ; p)$** :
- Pour tout entier $k \in \{0 ; 1 ; \dots ; n\}$ :
  $$P(X = k) = \binom{n}{k} p^{k} (1 - p)^{n - k}$$
- **Paramètres :** $E(X) = np$, $V(X) = np(1 - p)$ et $\sigma(X) = \sqrt{np(1 - p)}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $X$ prenant les valeurs $0, 1, 2$ avec les probabilités $0{,}2$, $0{,}5$, $0{,}3$. Calculer $E(X)$ et $V(X)$.  
**Corrigé :**  
$E(X) = 0(0{,}2) + 1(0{,}5) + 2(0{,}3) = 0 + 0{,}5 + 0{,}6 = 1{,}1$.  
$E(X^{2}) = 0^{2}(0{,}2) + 1^{2}(0{,}5) + 2^{2}(0{,}3) = 0{,}5 + 1{,}2 = 1{,}7$.  
$V(X) = 1{,}7 - 1{,}1^{2} = 1{,}7 - 1{,}21 = 0{,}49$, d'où $\sigma(X) = \sqrt{0{,}49} = 0{,}7$.

**Exercice 2 :** Un QCM comporte $4$ questions indépendantes à $3$ choix chacune ($p = \dfrac{1}{3}$ de répondre juste au hasard). Quelle est la probabilité d'avoir exactement $2$ bonnes réponses ? Quelle est l'espérance ?  
**Corrigé :** $X \sim \mathscr{B}\left(4 ; \dfrac{1}{3}\right)$.  
$P(X = 2) = \binom{4}{2}\left(\dfrac{1}{3}\right)^{2}\left(\dfrac{2}{3}\right)^{2} = 6 \times \dfrac{1}{9} \times \dfrac{4}{9} = \dfrac{24}{81} = \dfrac{8}{27}$.  
Espérance : $E(X) = 4 \times \dfrac{1}{3} = \dfrac{4}{3} \approx 1{,}33$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un jeu est dit équitable lorsque son espérance $E(X)$ vaut :  
A. $1$  
B. $0$  
C. $-1$  
D. $100$  
*Réponse correcte :* B — En moyenne, on ne gagne ni ne perd rien.

**Question 2 :** Si $X$ suit la loi binomiale $\mathscr{B}(20 ; 0{,}3)$, alors $E(X)$ vaut :  
A. $6$  
B. $14$  
C. $0{,}3$  
D. $4{,}2$  
*Réponse correcte :* A — $E(X) = np = 20 \times 0{,}3 = 6$.

**Question 3 :** Si $X \sim \mathscr{B}(20 ; 0{,}3)$, alors la variance $V(X)$ vaut :  
A. $6$  
B. $4{,}2$  
C. $14$  
D. $0{,}21$  
*Réponse correcte :* B — $V(X) = np(1 - p) = 20 \times 0{,}3 \times 0{,}7 = 4{,}2$.

**Question 4 :** Dans une loi binomiale $\mathscr{B}(n ; p)$, la probabilité d'obtenir $k$ succès est :  
A. $\binom{n}{k} p^{n} (1 - p)^{k}$  
B. $\binom{n}{k} p^{k} (1 - p)^{n - k}$  
C. $p^{k} (1 - p)^{n - k}$  
D. $n p^{k}$  
*Réponse correcte :* B — Formule fondamentale de la loi binomiale.

**Question 5 :** Si $X$ suit $\mathscr{B}(5 ; 0{,}2)$, la probabilité de n'obtenir aucun succès ($X = 0$) est :  
A. $0{,}2^{5}$  
B. $0{,}8^{5}$  
C. $5 \times 0{,}8$  
D. $0$  
*Réponse correcte :* B — $\binom{5}{0}(0{,}2)^{0}(0{,}8)^{5} = 0{,}8^{5}$.

**Question 6 :** Une épreuve de Bernoulli est une expérience aléatoire qui possède :  
A. $6$ issues équiprobables  
B. Exactement $2$ issues (Succès et Échec)  
C. Une infinité d'issues  
D. $n$ issues  
*Réponse correcte :* B — Schéma binaire Succès / Échec.

**Question 7 :** Pour une variable aléatoire $X$ telle que $P(X = -2) = 0{,}5$ et $P(X = 6) = 0{,}5$, $E(X)$ vaut :  
A. $4$  
B. $2$  
C. $0$  
D. $8$  
*Réponse correcte :* B — $-2(0{,}5) + 6(0{,}5) = -1 + 3 = 2$.

**Question 8 :** L'écart-type $\sigma(X)$ est lié à la variance $V(X)$ par :  
A. $\sigma(X) = V(X)^{2}$  
B. $\sigma(X) = \sqrt{V(X)}$  
C. $\sigma(X) = \dfrac{V(X)}{2}$  
D. $\sigma(X) = E(X)$  
*Réponse correcte :* B — $\sigma(X) = \sqrt{V(X)}$.
