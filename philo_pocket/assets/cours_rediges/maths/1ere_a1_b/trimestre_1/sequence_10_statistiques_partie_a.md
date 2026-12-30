# SÉQUENCE 10 : STATISTIQUES ET FLUCTUATION D'ÉCHANTILLONNAGE (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Construire et lire les représentations graphiques** : histogramme, polygone des effectifs/fréquences et courbe cumulative.
2. **Déterminer les classes modales** et les paramètres de position (moyenne, médiane).
3. **Calculer et interpréter les paramètres de dispersion** (variance $V$, écart-type $\sigma$).

---

## I. Activité préparatoire
On relève les notes (sur $20$) de $40$ élèves regroupées en classes : $[0 ; 5[$ ($4$ élèves), $[5 ; 10[$ ($12$ élèves), $[10 ; 15[$ ($18$ élèves), $[15 ; 20]$ ($6$ élèves).
1. Quelle est la classe contenant le plus grand effectif ? Comment l'appelle-t-on ?
2. Calculer le centre de chaque classe, puis estimer la moyenne de la classe.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Représentations graphiques (séries continues en classes)
- **Histogramme :** Chaque classe est représentée par un rectangle dont **l'aire est proportionnelle à l'effectif** (si les amplitudes sont égales, la hauteur est proportionnelle à l'effectif).
- **Polygone des effectifs (ou fréquences) :** ligne brisée joignant les milieux des sommets des rectangles de l'histogramme.
- **Courbe cumulative croissante :** représente les effectifs cumulés croissants (ECC) ou fréquences cumulées croissantes (FCC). Elle permet de lire graphiquement la **médiane** (abscisse correspondant à $50\,\%$ ou $\dfrac{N}{2}$).
- **Classe modale :** classe ayant la plus grande densité d'effectif (ou le plus grand effectif si les amplitudes sont égales).

### 2. Moyenne, variance et écart-type
Pour une série de centres $x_i$ et d'effectifs $n_i$ (effectif total $N = \sum n_i$) :
- **Moyenne :** $\overline{x} = \dfrac{1}{N}\sum_{i=1}^{p} n_i x_i$.
- **Variance :** $V = \dfrac{1}{N}\sum_{i=1}^{p} n_i (x_i - \overline{x})^{2} = \left(\dfrac{1}{N}\sum_{i=1}^{p} n_i x_i^{2}\right) - \overline{x}^{2}$.
- **Écart-type :** $\sigma = \sqrt{V}$ (mesure la dispersion des valeurs autour de la moyenne).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** À partir de la série de l'activité préparatoire : centres $x_i \in \{2{,}5 ; 7{,}5 ; 12{,}5 ; 17{,}5\}$, effectifs $n_i \in \{4 ; 12 ; 18 ; 6\}$ ($N = 40$).
1. Quelle est la classe modale ?
2. Calculer la moyenne $\overline{x}$ et la classe médiane.  
**Corrigé :**  
1. Toutes les classes ont même amplitude ($5$). Le plus grand effectif est $18$ : la classe modale est $[10 ; 15[$.
2. $\overline{x} = \dfrac{4(2{,}5) + 12(7{,}5) + 18(12{,}5) + 6(17{,}5)}{40} = \dfrac{10 + 90 + 225 + 105}{40} = \dfrac{430}{40} = 10{,}75$.  
   Effectifs cumulés : $4, 16, 34, 40$. La médiane ($\dfrac{40}{2} = 20^{\text{e}}$ valeur) se situe dans $[10 ; 15[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un histogramme à classes d'amplitudes **égales**, la hauteur d'un rectangle est proportionnelle à :  
A. La moyenne  
B. L'effectif de la classe  
C. La médiane  
D. L'écart-type  
*Réponse correcte :* B — L'aire étant proportionnelle à l'effectif, à largeur égale la hauteur l'est aussi.

**Question 2 :** La courbe des fréquences cumulées croissantes permet de lire directement :  
A. La moyenne  
B. La médiane (pour $0{,}5$ soit $50\,\%$)  
C. La variance  
D. Le mode  
*Réponse correcte :* B — La médiane correspond à $50\,\%$ des effectifs cumulés.

**Question 3 :** L'écart-type $\sigma$ est égal à :  
A. $V^{2}$  
B. $\sqrt{V}$  
C. $\dfrac{V}{2}$  
D. $\overline{x} - M_e$  
*Réponse correcte :* B — Racine carrée de la variance.

**Question 4 :** Le centre de la classe $[12 ; 18[$ est :  
A. $6$  
B. $15$  
C. $30$  
D. $14$  
*Réponse correcte :* B — $\dfrac{12 + 18}{2} = 15$.

**Question 5 :** Un écart-type faible signifie que les valeurs de la série sont :  
A. Très dispersées autour de la moyenne  
B. Regroupées près de la moyenne  
C. Toutes négatives  
D. Toutes égales à $0$  
*Réponse correcte :* B — Plus $\sigma$ est petit, plus la série est homogène autour de $\overline{x}$.

**Question 6 :** La formule de König-Huygens pour la variance est :  
A. $V = \overline{x^{2}} - \overline{x}^{2}$  
B. $V = \overline{x^{2}} + \overline{x}^{2}$  
C. $V = (\overline{x})^{2}$  
D. $V = \dfrac{\sum x_i}{N}$  
*Réponse correcte :* A — Moyenne des carrés moins carré de la moyenne.

**Question 7 :** La classe modale (à amplitudes égales) est la classe qui possède :  
A. Le plus petit effectif  
B. Le plus grand effectif  
C. La plus grande borne  
D. La moyenne  
*Réponse correcte :* B — Le mode correspond au maximum d'effectif (ou de densité).

**Question 8 :** La variance d'une série statistique peut-elle être négative ?  
A. Oui  
B. Non, jamais ($V \ge 0$)  
C. Seulement si la moyenne est négative  
D. Seulement pour les séries continues  
*Réponse correcte :* B — C'est une moyenne de carrés $(x_i - \overline{x})^{2} \ge 0$.
