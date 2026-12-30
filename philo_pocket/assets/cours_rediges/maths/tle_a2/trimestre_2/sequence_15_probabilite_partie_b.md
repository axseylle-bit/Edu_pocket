# SÉQUENCE 15 : PROBABILITÉ (PARTIE B : NOTION DE PROBABILITÉ, VOCABULAIRE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Maîtriser le vocabulaire probabiliste** : expérience aléatoire, issue, univers $\Omega$, événement élémentaire, certain ($\Omega$), impossible ($\varnothing$), contraire ($\overline{A}$), réunion ($A \cup B$), intersection ($A \cap B$), événements incompatibles.
2. **Définir une loi de probabilité** sur un univers fini $\Omega$.

---

## I. Activité préparatoire
On lance un dé équilibré à $6$ faces numérotées de $1$ à $6$.
Soient les événements : $A$ « obtenir un nombre pair » et $B$ « obtenir un multiple de $3$ ».
1. Écrire en extension les ensembles $\Omega$, $A$, $B$, $A \cap B$, $A \cup B$ et $\overline{A}$.
2. Existe-t-il des issues réalisant à la fois $A$ et $B$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Expérience aléatoire et événements
- **Univers ($\Omega$) :** ensemble de toutes les issues (éventualités) possibles d'une expérience aléatoire.
- **Événement :** toute partie $A$ de $\Omega$.
  - **Événement élémentaire :** singleton $\{\omega\}$.
  - **Événement certain :** $\Omega$ (se réalise toujours).
  - **Événement impossible :** $\varnothing$ (ne se réalise jamais).
- **Opérations sur les événements :**
  - **Intersection ($A \cap B$, « $A$ et $B$ ») :** issues réalisant simultanément $A$ et $B$.
  - **Réunion ($A \cup B$, « $A$ ou $B$ ») :** issues réalisant au moins l'un des deux événements.
  - **Événement contraire ($\overline{A}$) :** issues de $\Omega$ qui ne réalisent pas $A$.
  - **Événements incompatibles (disjoints) :** $A \cap B = \varnothing$ (ils ne peuvent pas se réaliser en même temps).

### B. Loi de probabilité
Définir une **loi de probabilité** $P$ sur $\Omega = \{\omega_1 ; \dots ; \omega_n\}$, c'est attribuer à chaque issue $\omega_i$ un nombre $p_i \in [0 ; 1]$ tel que :
$$p_1 + p_2 + \dots + p_n = 1$$
La probabilité d'un événement $A$ est la somme des probabilités des issues qui le composent.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Vocabulaire et loi de probabilité
Une roue de loterie est partagée en $4$ secteurs $1$, $2$, $3$, $4$ tels que $P(\{1\}) = 0{,}2$, $P(\{2\}) = 0{,}35$, $P(\{3\}) = 0{,}15$ et $P(\{4\}) = p$.
1. Calculer $p$.
2. Soit $A = \{2 ; 4\}$ (« obtenir un nombre pair ») et $B = \{3 ; 4\}$ (« obtenir au moins $3$ »). Calculer $P(A)$, $P(B)$, $P(A \cap B)$ et $P(\overline{A})$.

**Corrigé :**
1. $0{,}2 + 0{,}35 + 0{,}15 + p = 1 \Leftrightarrow 0{,}70 + p = 1 \Leftrightarrow p = 0{,}30$.
2. - $P(A) = P(\{2\}) + P(\{4\}) = 0{,}35 + 0{,}30 = 0{,}65$.
   - $P(B) = P(\{3\}) + P(\{4\}) = 0{,}15 + 0{,}30 = 0{,}45$.
   - $A \cap B = \{4\}$, donc $P(A \cap B) = 0{,}30$.
   - $P(\overline{A}) = 1 - P(A) = 1 - 0{,}65 = 0{,}35$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Deux événements $A$ et $B$ sont dits **incompatibles** lorsque :  
A. $A \cup B = \Omega$  
B. $A \cap B = \varnothing$  
C. $P(A) = P(B)$  
D. $P(A \cap B) = 1$  
*Réponse correcte :* B — *Explication :* Ils ne peuvent pas se réaliser simultanément.

**Question 2 :** L'événement contraire de « Obtenir au moins un $6$ » est :  
A. « Obtenir exactement un $6$ »  
B. « N'obtenir aucun $6$ »  
C. « Obtenir tous des $6$ »  
D. « Obtenir au plus un $6$ »  
*Réponse correcte :* B — *Explication :* Le contraire de « au moins un » ($\ge 1$) est « aucun » ($= 0$).
