# SÉQUENCE 46 : PROBABILITÉ (NOTIONS, ÉQUIPROBABILITÉ, INDÉPENDANCE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser le vocabulaire probabiliste** et les axiomes d'une probabilité sur un univers fini $\Omega$.
2. **Calculer des probabilités** en situation d'équiprobabilité à l'aide du dénombrement.
3. **Caractériser et utiliser l'indépendance** de deux ou plusieurs événements ($P(A \cap B) = P(A)P(B)$).

---

## I. Activité préparatoire
On lance deux dés équilibrés à $6$ faces. Soient $A$ « le premier dé donne $6$ » et $B$ « la somme des deux dés vaut $7$ ».
Calculer $P(A)$, $P(B)$ et $P(A \cap B)$. Les événements $A$ et $B$ sont-ils indépendants ?

---

## II. Cours structuré et Savoirs fondamentaux

- **Axiomes et propriétés :** $0 \le P(A) \le 1$, $P(\Omega) = 1$, $P(\varnothing) = 0$, $P(\overline{A}) = 1 - P(A)$, $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
- **Équiprobabilité :** $P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$.
- **Indépendance :** $A$ et $B$ sont indépendants $\Leftrightarrow P(A \cap B) = P(A) \times P(B)$.
  *(Si $A$ et $B$ sont indépendants, alors $(A, \overline{B})$, $(\overline{A}, B)$ et $(\overline{A}, \overline{B})$ le sont également.)*

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Indépendance et système en parallèle
Un circuit électrique comporte deux composants $C_1$ et $C_2$ montés en **parallèle**, dont les pannes sont indépendantes avec $P(\text{panne } C_1) = 0{,}1$ et $P(\text{panne } C_2) = 0{,}2$.
Calculer la probabilité que le circuit fonctionne (au moins un composant fonctionne).

**Corrigé :**
Le circuit tombe en panne ssi $C_1$ **et** $C_2$ tombent en panne :
$$P(\text{panne circuit}) = P(P_1 \cap P_2) = P(P_1) \times P(P_2) = 0{,}1 \times 0{,}2 = 0{,}02$$
Donc $P(\text{fonctionnement}) = 1 - 0{,}02 = 0{,}98$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $A$ et $B$ sont indépendants avec $P(A) = 0{,}4$ et $P(B) = 0{,}5$, alors $P(A \cap \overline{B})$ vaut :  
A. $0{,}2$  
B. $0{,}3$  
C. $0{,}1$  
D. $0{,}9$  
*Réponse correcte :* A — *Explication :* $A$ et $\overline{B}$ sont indépendants : $0{,}4 \times (1 - 0{,}5) = 0{,}2$.

**Question 2 :** Deux événements incompatibles ($A \cap B = \varnothing$) de probabilités non nulles sont-ils indépendants ?  
A. Oui toujours  
B. Non jamais  
C. Parfois  
D. Seulement si $P(A) = P(B)$  
*Réponse correcte :* B — *Explication :* $P(A \cap B) = 0 \neq P(A)P(B) > 0$.
