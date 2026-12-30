# SÉQUENCE 25 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE F : VARIABLES ALÉATOIRES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Modéliser le résultat numérique d'une expérience aléatoire** par une variable aléatoire $X$.
2. **Déterminer les valeurs prises par $X$** et établir sa **loi de probabilité**.
3. **Vérifier la somme des probabilités** ($\sum p_i = 1$) et calculer des probabilités d'événements du type $(X \le k)$ ou $(X \ge k)$.

---

## I. Activité préparatoire
On lance un dé équilibré à $6$ faces : si on obtient $6$, on gagne $500\text{ FCFA}$ ; si on obtient $4$ ou $5$, on gagne $100\text{ FCFA}$ ; sinon on ne gagne rien ($0\text{ FCFA}$). Soit $X$ le gain.
1. Quelles sont les trois valeurs possibles de $X$ ?
2. Calculer la probabilité de chacune et vérifier que leur somme fait $1$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Variable aléatoire
Une **variable aléatoire** $X$ définie sur un univers $\Omega$ associe à chaque issue un nombre réel.  
L'événement « $X$ prend la valeur $x_i$ » est noté $(X = x_i)$.

### 2. Loi de probabilité
Définir la **loi de probabilité** de $X$ consiste à dresser le tableau donnant pour chaque valeur $x_i$ la probabilité $p_i = P(X = x_i)$ :
- $\forall i,\; 0 \le p_i \le 1$
- $\sum_{i=1}^{n} p_i = 1$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On tire au hasard une carte d'un jeu de $32$ cartes. Un As rapporte $10$ points, une figure (Roi, Dame, Valet) rapporte $5$ points, toute autre carte rapporte $0$ point. Soit $X$ le score obtenu. Établir la loi de probabilité de $X$ et calculer $P(X \ge 5)$.  
**Corrigé :** Il y a $4$ As, $12$ figures et $16$ autres cartes.  
- $P(X = 10) = \dfrac{4}{32} = \dfrac{1}{8}$  
- $P(X = 5) = \dfrac{12}{32} = \dfrac{3}{8}$  
- $P(X = 0) = \dfrac{16}{32} = \dfrac{4}{8} = \dfrac{1}{2}$.  
Vérification : $\dfrac{1}{8} + \dfrac{3}{8} + \dfrac{4}{8} = 1$.  
$P(X \ge 5) = P(X = 5) + P(X = 10) = \dfrac{3}{8} + \dfrac{1}{8} = \dfrac{4}{8} = \dfrac{1}{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans la loi de probabilité d'une variable aléatoire $X$, la somme des $P(X = x_i)$ vaut toujours :  
A. $0$  
B. $1$  
C. $0{,}5$  
D. $100$  
*Réponse correcte :* B — Partition de l'univers $\Omega$.

**Question 2 :** Soit la loi : $P(X = 0) = 0{,}3$, $P(X = 1) = 0{,}45$, $P(X = 2) = p$. Que vaut $p$ ?  
A. $0{,}15$  
B. $0{,}25$  
C. $0{,}35$  
D. $0{,}75$  
*Réponse correcte :* B — $1 - (0{,}3 + 0{,}45) = 0{,}25$.

**Question 3 :** Avec la loi de la question 2, que vaut $P(X \ge 1)$ ?  
A. $0{,}45$  
B. $0{,}70$  
C. $0{,}75$  
D. $0{,}25$  
*Réponse correcte :* B — $P(X = 1) + P(X = 2) = 0{,}45 + 0{,}25 = 0{,}70$.

**Question 4 :** On lance $2$ fois une pièce et on note $X$ le nombre de « Face ». Les valeurs prises par $X$ sont :  
A. $\{1 ; 2\}$  
B. $\{0 ; 1 ; 2\}$  
C. $\{0 ; 1\}$  
D. $\{2\}$  
*Réponse correcte :* B — $0, 1$ ou $2$ fois « Face ».

**Question 5 :** Avec les données de la question 4, que vaut $P(X = 1)$ ?  
A. $\dfrac{1}{4}$  
B. $\dfrac{1}{2}$  
C. $\dfrac{3}{4}$  
D. $1$  
*Réponse correcte :* B — Issues $\{PF, FP\}$ sur $4$ issues équiprobables : $\dfrac{2}{4} = \dfrac{1}{2}$.

**Question 6 :** Si $P(X = -2) = \dfrac{1}{3}$, $P(X = 0) = \dfrac{1}{3}$ et $P(X = 4) = \dfrac{1}{3}$, que vaut $P(X > 0)$ ?  
A. $\dfrac{1}{3}$  
B. $\dfrac{2}{3}$  
C. $0$  
D. $1$  
*Réponse correcte :* A — Seul $X = 4$ est strictement positif.

**Question 7 :** Une variable aléatoire $X$ associe à chaque issue d'une expérience aléatoire :  
A. Un ensemble  
B. Un nombre réel  
C. Une probabilité  
D. Un événement impossible  
*Réponse correcte :* B — $X : \Omega \to \mathbb{R}$.

**Question 8 :** Laquelle de ces valeurs est impossible pour $P(X = x_i)$ ?  
A. $0$  
B. $1$  
C. $1{,}2$  
D. $0{,}01$  
*Réponse correcte :* C — Une probabilité ne peut jamais dépasser $1$.
