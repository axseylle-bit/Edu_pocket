# SÉQUENCE 28 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE G : ESPÉRANCE, VARIANCE ET ÉCART-TYPE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer l'espérance mathématique $E(X)$** d'une variable aléatoire $X$ et interpréter sa valeur (jeu équitable).
2. **Calculer la variance $V(X)$ et l'écart-type $\sigma(X)$** d'une variable aléatoire.
3. **Utiliser la linéarité de l'espérance** : $E(aX + b) = aE(X) + b$.

---

## I. Activité préparatoire
Une tombola propose des billets à $500\text{ FCFA}$ : $1$ billet gagne $5\,000\text{ FCFA}$, $4$ billets gagnent $1\,000\text{ FCFA}$, et les $15$ autres ne gagnent rien ($20$ billets au total). Soit $X$ le gain algébrique net.
1. Établir la loi de probabilité de $X$ (valeurs $-500$, $+500$, $+4\,500$).
2. Calculer l'espérance $E(X)$. L'organisateur est-il gagnant ou perdant en moyenne ?

---

## II. Cours structuré et Savoirs fondamentaux

Soit $X$ une variable aléatoire prenant les valeurs $x_1, x_2, \dots, x_n$ avec les probabilités $p_1, p_2, \dots, p_n$ :

### 1. Espérance mathématique
$$E(X) = \sum_{i=1}^{n} x_i p_i = x_1 p_1 + x_2 p_2 + \dots + x_n p_n$$
- L'espérance $E(X)$ représente la **valeur moyenne** attendue sur un grand nombre de répétitions.
- Un jeu est **équitable** si **$E(X) = 0$** ; favorable au joueur si $E(X) > 0$ ; défavorable si $E(X) < 0$.

### 2. Variance et écart-type
- **Variance :**
  $$V(X) = \sum_{i=1}^{n} p_i (x_i - E(X))^{2} = \left(\sum_{i=1}^{n} p_i x_i^{2}\right) - [E(X)]^{2}$$
- **Écart-type :** $\sigma(X) = \sqrt{V(X)}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $X$ prenant les valeurs $-1, 1, 3$ avec les probabilités respectives $0{,}25$, $0{,}50$, $0{,}25$. Calculer $E(X)$, $V(X)$ et $\sigma(X)$.  
**Corrigé :**  
$E(X) = -1(0{,}25) + 1(0{,}50) + 3(0{,}25) = -0{,}25 + 0{,}50 + 0{,}75 = 1$.  
$E(X^{2}) = (-1)^{2}(0{,}25) + 1^{2}(0{,}50) + 3^{2}(0{,}25) = 0{,}25 + 0{,}50 + 2{,}25 = 3$.  
$V(X) = E(X^{2}) - [E(X)]^{2} = 3 - 1^{2} = 2$.  
$\sigma(X) = \sqrt{2} \approx 1{,}41$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un jeu est équitable lorsque :  
A. $P(X > 0) = 1$  
B. $E(X) = 0$  
C. $V(X) = 0$  
D. $E(X) = 1$  
*Réponse correcte :* B — Gain moyen nul sur un grand nombre de parties.

**Question 2 :** Si $X$ prend les valeurs $0$ (probabilité $0{,}4$) et $10$ (probabilité $0{,}6$), alors $E(X)$ vaut :  
A. $5$  
B. $6$  
C. $4$  
D. $10$  
*Réponse correcte :* B — $0(0{,}4) + 10(0{,}6) = 6$.

**Question 3 :** L'écart-type $\sigma(X)$ est égal à :  
A. $V(X)^{2}$  
B. $\sqrt{V(X)}$  
C. $\dfrac{V(X)}{2}$  
D. $E(X)$  
*Réponse correcte :* B — $\sigma(X) = \sqrt{V(X)}$.

**Question 4 :** La variance $V(X)$ est toujours :  
A. Positive ou nulle ($V(X) \ge 0$)  
B. Négative  
C. Comprise entre $0$ et $1$  
D. Égale à $E(X)$  
*Réponse correcte :* A — Somme de carrés pondérés par des probabilités positives.

**Question 5 :** Si $E(X) = 4$, que vaut $E(2X + 3)$ ?  
A. $8$  
B. $11$  
C. $7$  
D. $14$  
*Réponse correcte :* B — $2E(X) + 3 = 2(4) + 3 = 11$.

**Question 6 :** Dans la formule $V(X) = E(X^{2}) - [E(X)]^{2}$, si $E(X) = 3$ et $E(X^{2}) = 13$, alors $V(X)$ vaut :  
A. $10$  
B. $4$  
C. $2$  
D. $16$  
*Réponse correcte :* B — $13 - 3^{2} = 13 - 9 = 4$.

**Question 7 :** Avec $V(X) = 4$ (question 6), que vaut $\sigma(X)$ ?  
A. $16$  
B. $2$  
C. $4$  
D. $1$  
*Réponse correcte :* B — $\sqrt{4} = 2$.

**Question 8 :** L'espérance mathématique d'une variable aléatoire peut-elle être négative ?  
A. Non, jamais  
B. Oui, si certaines valeurs $x_i$ sont négatives  
C. Seulement si $V(X) < 0$  
D. Seulement si $\sum p_i < 1$  
*Réponse correcte :* B — Par exemple un jeu de hasard défavorable au joueur a $E(X) < 0$.
