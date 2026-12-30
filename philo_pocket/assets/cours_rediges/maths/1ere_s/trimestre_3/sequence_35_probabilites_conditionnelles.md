# SÉQUENCE 35 : PROBABILITÉS CONDITIONNELLES

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer une probabilité conditionnelle** $P_A(B)$ (probabilité de $B$ sachant $A$).
2. **Construire et exploiter un arbre pondéré** pour calculer des probabilités d'intersections.
3. **Appliquer la formule des probabilités totales** et vérifier l'**indépendance** de deux événements.

---

## I. Activité préparatoire
Dans un lycée de Port-Gentil, $60\,\%$ des élèves sont en série scientifique, et parmi eux $40\,\%$ sont des filles. Parmi les élèves des autres séries, $70\,\%$ sont des filles.
1. On choisit un élève au hasard. Quelle est la probabilité qu'il soit en série scientifique ET que ce soit une fille ?
2. Quelle est la probabilité totale de choisir une fille dans ce lycée ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Probabilité conditionnelle
Soient $A$ et $B$ deux événements d'un univers $\Omega$, avec $P(A) > 0$.  
La **probabilité de $B$ sachant $A$**, notée $P_A(B)$ ou $P(B \mid A)$, est :
$$P_A(B) = \dfrac{P(A \cap B)}{P(A)}$$
On en déduit la formule des probabilités composées :
$$P(A \cap B) = P(A) \times P_A(B) = P(B) \times P_B(A)$$

### 2. Arbre pondéré et probabilités totales
- Dans un arbre pondéré, la somme des probabilités des branches issues d'un même nœud vaut $1$.
- La probabilité d'un chemin est le **produit** des probabilités portées par ses branches.
- **Formule des probabilités totales :** Si $\{A_1, A_2, \dots, A_n\}$ forme une partition de $\Omega$ (événements incompatibles de probabilités non nulles dont la réunion est $\Omega$), alors pour tout événement $B$ :
  $$P(B) = P(A_1 \cap B) + P(A_2 \cap B) + \dots + P(A_n \cap B) = \sum_{i=1}^{n} P(A_i) P_{A_i}(B)$$
  En particulier, pour un événement $A$ et son contraire $\overline{A}$ : $P(B) = P(A)P_A(B) + P(\overline{A})P_{\overline{A}}(B)$.

### 3. Indépendance de deux événements
Deux événements $A$ et $B$ sont **indépendants** si et seulement si :
$$P(A \cap B) = P(A) \times P(B)$$
(Équivalent, si $P(A) > 0$, à $P_A(B) = P(B)$.)

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On donne $P(A) = 0{,}4$, $P_A(B) = 0{,}3$ et $P_{\overline{A}}(B) = 0{,}5$.
1. Calculer $P(A \cap B)$ et $P(B)$.
2. Calculer $P_B(A)$.  
**Corrigé :**  
1. $P(A \cap B) = P(A) \times P_A(B) = 0{,}4 \times 0{,}3 = 0{,}12$.  
   $P(\overline{A}) = 1 - 0{,}4 = 0{,}6$, donc $P(\overline{A} \cap B) = 0{,}6 \times 0{,}5 = 0{,}30$.  
   Par la formule des probabilités totales : $P(B) = 0{,}12 + 0{,}30 = 0{,}42$.
2. $P_B(A) = \dfrac{P(A \cap B)}{P(B)} = \dfrac{0{,}12}{0{,}42} = \dfrac{2}{7} \approx 0{,}286$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}5$ et $P(A \cap B) = 0{,}2$, alors $P_A(B)$ vaut :  
A. $0{,}1$  
B. $0{,}4$  
C. $0{,}3$  
D. $0{,}7$  
*Réponse correcte :* B — $P_A(B) = \dfrac{0{,}2}{0{,}5} = 0{,}4$.

**Question 2 :** Deux événements $A$ et $B$ sont indépendants si :  
A. $P(A \cap B) = 0$  
B. $P(A \cap B) = P(A) \times P(B)$  
C. $P(A) + P(B) = 1$  
D. $P(A \cup B) = P(A) + P(B)$  
*Réponse correcte :* B — Définition de l'indépendance stochastique.

**Question 3 :** Dans un arbre pondéré, la probabilité d'un chemin complet est obtenue en :  
A. Additionnant les probabilités des branches  
B. Multipliant les probabilités des branches  
C. Divisant les probabilités des branches  
D. Prenant le maximum  
*Réponse correcte :* B — Principe multiplicatif le long d'un chemin.

**Question 4 :** La somme des probabilités des branches partant d'un même nœud d'un arbre vaut toujours :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. Dépend de l'événement  
*Réponse correcte :* C — Les branches issues d'un nœud forment une partition des issues possibles.

**Question 5 :** Si $A$ et $B$ sont indépendants avec $P(A) = 0{,}3$ et $P(B) = 0{,}6$, alors $P_A(B)$ vaut :  
A. $0{,}18$  
B. $0{,}3$  
C. $0{,}6$  
D. $0{,}9$  
*Réponse correcte :* C — La réalisation de $A$ n'influence pas $B$, donc $P_A(B) = P(B) = 0{,}6$.

**Question 6 :** Avec les données de la question 5, $P(A \cap B)$ vaut :  
A. $0{,}9$  
B. $0{,}18$  
C. $0{,}3$  
D. $0{,}5$  
*Réponse correcte :* B — $0{,}3 \times 0{,}6 = 0{,}18$.

**Question 7 :** La formule des probabilités totales pour une partition $\{A ; \overline{A}\}$ donne :  
A. $P(B) = P(A) + P(\overline{A})$  
B. $P(B) = P(A \cap B) + P(\overline{A} \cap B)$  
C. $P(B) = P_A(B) + P_{\overline{A}}(B)$  
D. $P(B) = P(A) \times P(\overline{A})$  
*Réponse correcte :* B — $B$ est la réunion disjointe de $A \cap B$ et $\overline{A} \cap B$.

**Question 8 :** Si $P_A(B) = 0{,}75$, alors $P_A(\overline{B})$ vaut :  
A. $0{,}75$  
B. $0{,}25$  
C. $1$  
D. Impossible à savoir  
*Réponse correcte :* B — $P_A(\overline{B}) = 1 - P_A(B) = 1 - 0{,}75 = 0{,}25$.
