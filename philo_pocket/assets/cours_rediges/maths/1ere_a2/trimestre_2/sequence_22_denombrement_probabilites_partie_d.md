# SÉQUENCE 22 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE D : ÉQUIPROBABILITÉ)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 11 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer la probabilité d'un événement** en situation d'équiprobabilité : $P(A) = \dfrac{\text{Card}(A)}{\text{Card}(\Omega)}$.
2. **Utiliser les propriétés des probabilités** : $P(\overline{A}) = 1 - P(A)$ et $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
3. **Modéliser des expériences aléatoires** simples (dés, cartes, urnes).

---

## I. Activité préparatoire
Une urne contient $6$ boules vertes et $4$ boules jaunes indiscernables au toucher. On tire simultanément $2$ boules.
1. Calculer le nombre total de tirages possibles.
2. Quelle est la probabilité de tirer $2$ boules de la même couleur ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Propriétés générales
Soit $\Omega$ un univers fini muni d'une probabilité $P$ :
- $0 \le P(A) \le 1$, $P(\emptyset) = 0$, $P(\Omega) = 1$.
- **Événement contraire :** $P(\overline{A}) = 1 - P(A)$.
- **Réunion :** $P(A \cup B) = P(A) + P(B) - P(A \cap B)$. (Si $A \cap B = \emptyset$, $P(A \cup B) = P(A) + P(B)$.)

### 2. Équiprobabilité
Lorsque toutes les issues élémentaires ont la même chance de se réaliser :
$$P(A) = \dfrac{\text{Card}(A)}{\text{Card}(\Omega)}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dans l'urne de l'activité ($6$ vertes, $4$ jaunes, tirage simultané de $2$ boules) :
1. Probabilité de tirer $2$ boules vertes ($V$) ;
2. Probabilité de tirer au moins $1$ boule jaune ($J$).  
**Corrigé :**  
$\text{Card}(\Omega) = \binom{10}{2} = 45$.  
1. $\text{Card}(V) = \binom{6}{2} = 15$, donc $P(V) = \dfrac{15}{45} = \dfrac{1}{3}$.
2. Le contraire de $J$ est « aucune jaune », c'est-à-dire « $2$ vertes » ($V$). Donc $P(J) = 1 - P(V) = 1 - \dfrac{1}{3} = \dfrac{2}{3}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** En situation d'équiprobabilité, $P(A)$ vaut :  
A. $\dfrac{\text{Card}(\Omega)}{\text{Card}(A)}$  
B. $\dfrac{\text{Card}(A)}{\text{Card}(\Omega)}$  
C. $\text{Card}(A) - \text{Card}(\Omega)$  
D. $\text{Card}(A) \times \text{Card}(\Omega)$  
*Réponse correcte :* B — Nombre de cas favorables divisé par nombre de cas possibles.

**Question 2 :** Si $P(A) = 0{,}28$, alors $P(\overline{A})$ vaut :  
A. $0{,}28$  
B. $0{,}72$  
C. $1{,}28$  
D. $-0{,}28$  
*Réponse correcte :* B — $1 - 0{,}28 = 0{,}72$.

**Question 3 :** Si $P(A) = 0{,}6$, $P(B) = 0{,}3$ et $P(A \cap B) = 0{,}1$, alors $P(A \cup B)$ vaut :  
A. $0{,}9$  
B. $0{,}8$  
C. $1{,}0$  
D. $0{,}2$  
*Réponse correcte :* B — $0{,}6 + 0{,}3 - 0{,}1 = 0{,}8$.

**Question 4 :** On lance un dé équilibré à $6$ faces. La probabilité d'obtenir un nombre $\ge 5$ est :  
A. $\dfrac{1}{6}$  
B. $\dfrac{1}{3}$  
C. $\dfrac{1}{2}$  
D. $\dfrac{2}{3}$  
*Réponse correcte :* B — Issues $\{5, 6\}$, soit $\dfrac{2}{6} = \dfrac{1}{3}$.

**Question 5 :** Si $A$ et $B$ sont incompatibles ($A \cap B = \emptyset$), alors $P(A \cup B)$ vaut :  
A. $P(A) \times P(B)$  
B. $P(A) + P(B)$  
C. $0$  
D. $1$  
*Réponse correcte :* B — $P(A \cap B) = 0$.

**Question 6 :** La probabilité d'un événement certain $\Omega$ vaut :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. $100$  
*Réponse correcte :* C — $P(\Omega) = 1$.

**Question 7 :** On tire une carte au hasard d'un jeu de $32$ cartes. La probabilité de tirer un Cœur est :  
A. $\dfrac{1}{32}$  
B. $\dfrac{1}{4}$  
C. $\dfrac{1}{8}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — Il y a $8$ Cœurs sur $32$ cartes : $\dfrac{8}{32} = \dfrac{1}{4}$.

**Question 8 :** Quelle valeur ne peut JAMAIS être une probabilité ?  
A. $0$  
B. $0{,}99$  
C. $1{,}05$  
D. $\dfrac{3}{7}$  
*Réponse correcte :* C — Une probabilité est toujours $\le 1$.
