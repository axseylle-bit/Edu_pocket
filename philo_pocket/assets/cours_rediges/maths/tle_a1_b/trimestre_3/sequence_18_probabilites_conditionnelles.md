# SÉQUENCE 18 : PROBABILITÉS CONDITIONNELLES

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Calculer une probabilité conditionnelle** $P_A(B) = \dfrac{P(A \cap B)}{P(A)}$ (probabilité de $B$ sachant $A$).
2. **Construire et exploiter un arbre pondéré** et appliquer la **formule des probabilités totales**.
3. **Vérifier l'indépendance de deux événements** ($P(A \cap B) = P(A) \times P(B)$).

---

## I. Activité préparatoire
Dans un lycée de **Libreville**, $55\,\%$ des élèves sont des filles ($F$). Parmi les filles, $40\,\%$ pratiquent un sport ($S$), alors que parmi les garçons ($\overline{F}$), $70\,\%$ pratiquent un sport.
1. Traduire ces données par un arbre pondéré à deux niveaux ($F$/$\overline{F}$ puis $S$/$\overline{S}$).
2. Calculer la probabilité qu'un élève choisi au hasard soit une fille qui pratique un sport.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et formule des probabilités composées
Soient $A$ et $B$ deux événements d'un univers $\Omega$, avec $P(A) > 0$.
- La **probabilité conditionnelle de $B$ sachant $A$**, notée $P_A(B)$ (ou $P(B \mid A)$), est :
  $$P_A(B) = \dfrac{P(A \cap B)}{P(A)}$$
- **Formule des probabilités composées :** $P(A \cap B) = P(A) \times P_A(B)$.

### B. Arbre pondéré et probabilités totales
- Dans un arbre pondéré, la somme des probabilités des branches issues d'un même nœud vaut **$1$**.
- La probabilité d'un chemin est le **produit** des probabilités portées sur ses branches.
- **Formule des probabilités totales :** Si $\{A_1 ; A_2 ; \dots ; A_k\}$ forme une partition de $\Omega$ (en particulier $A$ et $\overline{A}$), alors pour tout événement $B$ :
  $$P(B) = P(A \cap B) + P(\overline{A} \cap B) = P(A) \times P_A(B) + P(\overline{A}) \times P_{\overline{A}}(B)$$

### C. Indépendance de deux événements
Deux événements $A$ et $B$ sont **indépendants** si la réalisation de l'un n'influe pas sur la probabilité de l'autre :
$$P(A \cap B) = P(A) \times P(B)$$
*(Si $P(A) > 0$, cela équivaut à $P_A(B) = P(B)$.)*

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Arbre pondéré et probabilités totales
Une usine de **Port-Gentil** utilise deux machines $M_1$ et $M_2$. $M_1$ produit $60\,\%$ des pièces avec $2\,\%$ de défauts ($D$) ; $M_2$ produit $40\,\%$ des pièces avec $5\,\%$ de défauts. On prélève une pièce au hasard.
1. Calculer $P(D)$, probabilité que la pièce soit défectueuse.
2. Sachant que la pièce est défectueuse, quelle est la probabilité qu'elle provienne de $M_1$ ?

**Corrigé :**
1. On a $P(M_1) = 0{,}6$, $P_{M_1}(D) = 0{,}02$, $P(M_2) = 0{,}4$, $P_{M_2}(D) = 0{,}05$.
   D'après la formule des probabilités totales :
   $$P(D) = P(M_1) \times P_{M_1}(D) + P(M_2) \times P_{M_2}(D) = 0{,}6 \times 0{,}02 + 0{,}4 \times 0{,}05 = 0{,}012 + 0{,}020 = 0{,}032$$
2. $P_D(M_1) = \dfrac{P(M_1 \cap D)}{P(D)} = \dfrac{0{,}012}{0{,}032} = \dfrac{12}{32} = \dfrac{3}{8} = 0{,}375$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}5$ et $P(A \cap B) = 0{,}15$, alors $P_A(B)$ vaut :  
A. $0{,}075$  
B. $0{,}30$  
C. $0{,}65$  
D. $0{,}35$  
*Réponse correcte :* B — *Explication :* $P_A(B) = \dfrac{0{,}15}{0{,}5} = 0{,}30$.

**Question 2 :** Deux événements $A$ et $B$ de probabilités $P(A) = 0{,}4$ et $P(B) = 0{,}5$ sont indépendants si et seulement si $P(A \cap B)$ vaut :  
A. $0{,}9$  
B. $0{,}2$  
C. $0{,}1$  
D. $0$  
*Réponse correcte :* B — *Explication :* $P(A \cap B) = 0{,}4 \times 0{,}5 = 0{,}2$.
