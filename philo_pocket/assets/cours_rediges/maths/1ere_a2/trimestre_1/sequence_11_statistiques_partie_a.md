# SÉQUENCE 11 : STATISTIQUES ET FLUCTUATION D'ÉCHANTILLONNAGE (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Représenter une série statistique** par un histogramme, un polygone des effectifs/fréquences et une courbe cumulative.
2. **Déterminer la classe modale, la moyenne $\overline{x}$ et la médiane $M_e$**.
3. **Calculer la variance $V$ et l'écart-type $\sigma$** pour mesurer la dispersion d'une série.

---

## I. Activité préparatoire
On relève les temps de trajet (en minutes) de $30$ élèves : $[0 ; 10[$ ($6$ élèves), $[10 ; 20[$ ($15$ élèves), $[20 ; 30[$ ($9$ élèves).
1. Quelle est la classe modale ?
2. Calculer les centres des classes puis estimer le temps moyen $\overline{x}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Représentations graphiques et classe modale
- **Histogramme :** rectangles accolés dont l'**aire** est proportionnelle à l'effectif de chaque classe.
- **Polygone des effectifs :** ligne brisée reliant les milieux des sommets des rectangles.
- **Courbe des effectifs (ou fréquences) cumulés croissants :** permet de lire graphiquement la **médiane $M_e$** (à $\dfrac{N}{2}$ ou $50\,\%$).
- **Classe modale :** classe de plus grande densité d'effectif (ou de plus grand effectif si les amplitudes sont égales).

### 2. Paramètres de position et de dispersion
Pour une série de valeurs (ou centres de classes) $x_i$ et d'effectifs $n_i$ ($N = \sum n_i$) :
- **Moyenne :** $\overline{x} = \dfrac{1}{N}\sum_{i=1}^{p} n_i x_i$.
- **Variance :** $V = \dfrac{1}{N}\sum_{i=1}^{p} n_i (x_i - \overline{x})^{2} = \left(\dfrac{1}{N}\sum_{i=1}^{p} n_i x_i^{2}\right) - \overline{x}^{2}$.
- **Écart-type :** $\sigma = \sqrt{V}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** À partir de la série de l'activité préparatoire : centres $x_i \in \{5 ; 15 ; 25\}$, effectifs $n_i \in \{6 ; 15 ; 9\}$ ($N = 30$). Calculer $\overline{x}$, $V$ et $\sigma$.  
**Corrigé :**  
$\overline{x} = \dfrac{6(5) + 15(15) + 9(25)}{30} = \dfrac{30 + 225 + 225}{30} = \dfrac{480}{30} = 16\text{ min}$.  
$\dfrac{1}{30}\sum n_i x_i^{2} = \dfrac{6(25) + 15(225) + 9(625)}{30} = \dfrac{150 + 3\,375 + 5\,625}{30} = \dfrac{9\,150}{30} = 305$.  
$V = 305 - 16^{2} = 305 - 256 = 49$, d'où $\sigma = \sqrt{49} = 7\text{ min}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Sur la courbe des fréquences cumulées croissantes, on lit la médiane à l'ordonnée :  
A. $0{,}25$  
B. $0{,}50$ ($50\,\%$)  
C. $0{,}75$  
D. $1$  
*Réponse correcte :* B — La médiane partage la population en deux moitiés ($50\,\%$).

**Question 2 :** L'écart-type $\sigma$ est égal à :  
A. $V^{2}$  
B. $\sqrt{V}$  
C. $\dfrac{V}{N}$  
D. $\overline{x}$  
*Réponse correcte :* B — Racine carrée de la variance.

**Question 3 :** Le centre de la classe $[20 ; 30[$ est :  
A. $10$  
B. $25$  
C. $50$  
D. $20$  
*Réponse correcte :* B — $\dfrac{20 + 30}{2} = 25$.

**Question 4 :** Dans un histogramme, l'effectif d'une classe est proportionnel à :  
A. La largeur du rectangle  
B. L'aire du rectangle  
C. L'abscisse du centre  
D. La médiane  
*Réponse correcte :* B — Règle fondamentale de l'histogramme.

**Question 5 :** Si toutes les notes d'une classe sont égales à $14$, alors l'écart-type vaut :  
A. $14$  
B. $1$  
C. $0$  
D. $196$  
*Réponse correcte :* C — Aucun écart par rapport à la moyenne $14$.

**Question 6 :** La formule rapide de König-Huygens pour la variance est :  
A. $\overline{x^{2}} - \overline{x}^{2}$  
B. $\overline{x^{2}} + \overline{x}^{2}$  
C. $(\overline{x} - M_e)^{2}$  
D. $\dfrac{\sum x_i}{N}$  
*Réponse correcte :* A — Moyenne des carrés moins carré de la moyenne.

**Question 7 :** L'écart-type mesure :  
A. La valeur centrale  
B. La dispersion des valeurs autour de la moyenne  
C. L'effectif total  
D. La classe modale  
*Réponse correcte :* B — C'est un paramètre de dispersion.

**Question 8 :** La classe modale (à amplitudes égales) est celle qui a :  
A. Le plus petit effectif  
B. Le plus grand effectif  
C. La plus petite borne  
D. L'effectif moyen  
*Réponse correcte :* B — Le mode correspond au maximum d'effectif.
