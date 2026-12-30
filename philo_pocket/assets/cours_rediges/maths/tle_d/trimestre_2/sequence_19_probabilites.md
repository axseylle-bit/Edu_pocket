# SÉQUENCE 19 : PROBABILITÉS (ÉQUIPROBABILITÉ, INDÉPENDANCE, PROBABILITÉ CONDITIONNELLE, PROBABILITÉS TOTALES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer des probabilités** en situation d'équiprobabilité à l'aide du dénombrement ($p$-listes, arrangements, combinaisons).
2. **Utiliser les probabilités conditionnelles** $P_A(B) = \dfrac{P(A \cap B)}{P(A)}$, construire un **arbre pondéré** et appliquer la **formule des probabilités totales**.
3. **Caractériser l'indépendance** de deux événements ($P(A \cap B) = P(A) \times P(B)$).

---

## I. Activité préparatoire
Dans une entreprise de **Port-Gentil**, $70\,\%$ des employés parlent anglais ($A$). Parmi ceux qui parlent anglais, $30\,\%$ occupent un poste de cadre ($C$), contre $10\,\%$ parmi ceux qui ne parlent pas anglais ($\overline{A}$).
1. Représenter la situation par un arbre pondéré.
2. Calculer $P(C)$, probabilité qu'un employé choisi au hasard soit cadre.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Probabilités et équiprobabilité
- $0 \le P(A) \le 1$, $P(\overline{A}) = 1 - P(A)$, $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
- En cas d'équiprobabilité : $P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$.

### B. Conditionnement, probabilités totales et indépendance
- **Probabilité conditionnelle ($P(A) > 0$) :** $P_A(B) = \dfrac{P(A \cap B)}{P(A)}$, d'où $P(A \cap B) = P(A) \times P_A(B)$.
- **Formule des probabilités totales :** Si $\{A_1 ; \dots ; A_k\}$ est une partition de $\Omega$ :
  $$P(B) = \sum_{i=1}^{k} P(A_i \cap B) = \sum_{i=1}^{k} P(A_i) \times P_{A_i}(B)$$
- **Indépendance :** $A$ et $B$ sont indépendants $\Leftrightarrow P(A \cap B) = P(A) \times P(B)$ (et si $A, B$ indépendants, alors $\overline{A}$ et $B$ le sont aussi).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Probabilités totales et formule de Bayes
Un test médical dépiste une maladie touchant $2\,\%$ d'une population ($M$). Si la personne est malade, le test est positif ($T$) dans $95\,\%$ des cas ; si elle est saine ($\overline{M}$), le test est positif dans $4\,\%$ des cas (faux positif).
1. Calculer $P(T)$.
2. Sachant que le test est positif, quelle est la probabilité que la personne soit réellement malade ? (Arrondir à $10^{-3}$.)

**Corrigé :**
1. $P(M) = 0{,}02$, $P_M(T) = 0{,}95$, $P(\overline{M}) = 0{,}98$, $P_{\overline{M}}(T) = 0{,}04$.
   $$P(T) = 0{,}02 \times 0{,}95 + 0{,}98 \times 0{,}04 = 0{,}019 + 0{,}0392 = 0{,}0582$$
2. $P_T(M) = \dfrac{P(M \cap T)}{P(T)} = \dfrac{0{,}019}{0{,}0582} \approx 0{,}326$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $A$ et $B$ sont indépendants avec $P(A) = 0{,}3$ et $P(B) = 0{,}6$, alors $P(A \cup B)$ vaut :  
A. $0{,}90$  
B. $0{,}72$  
C. $0{,}18$  
D. $0{,}60$  
*Réponse correcte :* B — *Explication :* $P(A \cap B) = 0{,}18$, donc $P(A \cup B) = 0{,}3 + 0{,}6 - 0{,}18 = 0{,}72$.

**Question 2 :** Si $P_A(B) = 0{,}4$ et $P(A) = 0{,}5$, alors $P(A \cap B)$ vaut :  
A. $0{,}8$  
B. $0{,}2$  
C. $0{,}9$  
D. $0{,}1$  
*Réponse correcte :* B — *Explication :* $P(A \cap B) = P(A) \times P_A(B) = 0{,}5 \times 0{,}4 = 0{,}2$.
