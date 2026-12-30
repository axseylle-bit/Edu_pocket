# SÉQUENCE 23 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE E : ÉQUIPROBABILITÉ)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Maîtriser le vocabulaire des probabilités** : univers $\Omega$, événement, événement certain, impossible, contraire, incompatible.
2. **Calculer des probabilités en situation d'équiprobabilité** à l'aide des outils de dénombrement.
3. **Utiliser les propriétés fondamentales** : $P(A \cup B) = P(A) + P(B) - P(A \cap B)$ et $P(\overline{A}) = 1 - P(A)$.

---

## I. Activité préparatoire
Une urne contient $4$ boules rouges, $3$ boules vertes et $3$ boules bleues, indiscernables au toucher. On tire simultanément $2$ boules.
1. Combien y a-t-il de tirages possibles au total ?
2. Quelle est la probabilité d'obtenir deux boules rouges ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Propriétés d'une probabilité
Soit $\Omega$ un univers fini muni d'une probabilité $P$ :
- Pour tout événement $A$, $0 \le P(A) \le 1$ ; $P(\emptyset) = 0$ ; $P(\Omega) = 1$.
- **Événement contraire :** $P(\overline{A}) = 1 - P(A)$.
- **Réunion :** $P(A \cup B) = P(A) + P(B) - P(A \cap B)$. Si $A$ et $B$ sont **incompatibles** ($A \cap B = \emptyset$), alors $P(A \cup B) = P(A) + P(B)$.

### 2. Situation d'équiprobabilité
Lorsque toutes les issues élémentaires ont la même probabilité (« dé équilibré », « boules indiscernables au toucher », « tirage au hasard »), on est en situation d'**équiprobabilité** :
$$P(A) = \dfrac{\text{Card}(A)}{\text{Card}(\Omega)} = \dfrac{\text{nombre de cas favorables}}{\text{nombre de cas possibles}}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une urne contient $5$ boules blanches et $3$ boules noires indiscernables au toucher. On tire simultanément $2$ boules. Calculer la probabilité :
1. D'obtenir $2$ boules blanches ($A$) ;
2. D'obtenir au moins $1$ boule noire ($B$).  
**Corrigé :**  
Univers : tirage simultané de $2$ parmi $8$, donc $\text{Card}(\Omega) = \binom{8}{2} = 28$.  
1. $\text{Card}(A) = \binom{5}{2} = 10$, donc $P(A) = \dfrac{10}{28} = \dfrac{5}{14}$.
2. L'événement contraire $\overline{B}$ est « aucune boule noire », soit « $2$ boules blanches » ($A$). Donc $P(B) = 1 - P(A) = 1 - \dfrac{5}{14} = \dfrac{9}{14}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** En situation d'équiprobabilité, la probabilité d'un événement $A$ est :  
A. $\dfrac{\text{Card}(\Omega)}{\text{Card}(A)}$  
B. $\dfrac{\text{Card}(A)}{\text{Card}(\Omega)}$  
C. $\text{Card}(A) \times \text{Card}(\Omega)$  
D. $1 - \text{Card}(A)$  
*Réponse correcte :* B — Rapport du nombre de cas favorables sur le nombre de cas possibles.

**Question 2 :** Si $P(A) = 0{,}35$, alors $P(\overline{A})$ vaut :  
A. $0{,}35$  
B. $0{,}65$  
C. $1{,}35$  
D. $-0{,}35$  
*Réponse correcte :* B — $1 - 0{,}35 = 0{,}65$.

**Question 3 :** Si $P(A) = 0{,}5$, $P(B) = 0{,}4$ et $P(A \cap B) = 0{,}2$, alors $P(A \cup B)$ vaut :  
A. $0{,}9$  
B. $0{,}7$  
C. $1{,}1$  
D. $0{,}3$  
*Réponse correcte :* B — $0{,}5 + 0{,}4 - 0{,}2 = 0{,}7$.

**Question 4 :** On lance un dé équilibré à $6$ faces. Quelle est la probabilité d'obtenir un multiple de $3$ ?  
A. $\dfrac{1}{6}$  
B. $\dfrac{1}{3}$  
C. $\dfrac{1}{2}$  
D. $\dfrac{2}{3}$  
*Réponse correcte :* B — Issues favorables : $\{3, 6\}$, soit $\dfrac{2}{6} = \dfrac{1}{3}$.

**Question 5 :** Deux événements $A$ et $B$ sont dits incompatibles si :  
A. $P(A) + P(B) = 1$  
B. $A \cap B = \emptyset$  
C. $A \cup B = \Omega$  
D. $P(A) = P(B)$  
*Réponse correcte :* B — Ils ne peuvent pas se réaliser simultanément.

**Question 6 :** Une probabilité est toujours comprise entre :  
A. $-1$ et $1$  
B. $0$ et $1$  
C. $0$ et $100$  
D. $1$ et $+\infty$  
*Réponse correcte :* B — $0 \le P(A) \le 1$.

**Question 7 :** On tire au hasard une carte d'un jeu de $32$ cartes. Quelle est la probabilité de tirer un Roi ?  
A. $\dfrac{1}{32}$  
B. $\dfrac{1}{8}$  
C. $\dfrac{1}{4}$  
D. $\dfrac{4}{30}$  
*Réponse correcte :* B — Il y a $4$ Rois sur $32$ cartes : $\dfrac{4}{32} = \dfrac{1}{8}$.

**Question 8 :** La probabilité de l'événement impossible $\emptyset$ vaut :  
A. $1$  
B. $0{,}5$  
C. $0$  
D. $-1$  
*Réponse correcte :* C — $P(\emptyset) = 0$.
