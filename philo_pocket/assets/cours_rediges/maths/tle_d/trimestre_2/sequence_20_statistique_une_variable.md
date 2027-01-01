# SÉQUENCE 20 : STATISTIQUE À UNE VARIABLE (POSITION, DISPERSION, COURBES CUMULATIVES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer les paramètres de position** (mode, classe modale, moyenne $\overline{x}$, médiane $M_e$, quartiles $Q_1, Q_3$) et de **dispersion** (étendue, écart interquartile, variance $V$, écart-type $\sigma$).
2. **Construire et exploiter les courbes cumulatives** (effectifs/fréquences cumulés croissants et décroissants) pour déterminer graphiquement ou par interpolation la médiane et les quartiles.

---

## I. Activité préparatoire
On relève les durées d'appel (en minutes) de $20$ clients : $[0 ; 2[$ ($4$), $[2 ; 4[$ ($8$), $[4 ; 6[$ ($5$), $[6 ; 8[$ ($3$).
1. Dresser le tableau des effectifs cumulés croissants (ECC) et décroissants (ECD).
2. À l'intersection des deux polygones (ou à $\dfrac{N}{2} = 10$), dans quelle classe se situe la médiane ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Paramètres de position et de dispersion
Pour une série regroupée en classes $[a_i ; b_i[$ de centres $c_i = \dfrac{a_i + b_i}{2}$ et d'effectifs $n_i$ ($N = \sum n_i$) :
- **Moyenne :** $\overline{x} = \dfrac{1}{N}\sum n_i c_i$.
- **Variance et Écart-type :**
  $$V = \left(\dfrac{1}{N}\sum n_i c_i^{2}\right) - \overline{x}^{2}, \qquad \sigma = \sqrt{V}$$
- **Classe modale :** classe ayant la plus grande densité d'effectif (ou le plus grand effectif si les amplitudes sont égales).

### B. Courbes cumulatives croissante et décroissante
- **Polygone des ECC (ou FCC) :** on place les points $(b_i ; \text{ECC}_i)$ en partant de $(a_1 ; 0)$ et on relie par des segments.
- **Polygone des ECD (ou FCD) :** on place les points $(a_i ; \text{ECD}_i)$ en terminant à $(b_p ; 0)$.
- **Médiane $M_e$ :** c'est l'abscisse du point d'intersection des courbes cumulatives croissante et décroissante (correspondant à $50\,\%$ de l'effectif total), calculée précisément par **interpolation linéaire**.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs de paramètres et interpolation
Soit la série suivante ($N = 50$) :

| Classe | $[0 ; 10[$ | $[10 ; 20[$ | $[20 ; 30[$ | $[30 ; 40[$ |
| :--- | :--- | :--- | :--- | :--- |
| Effectif $n_i$ | $10$ | $20$ | $15$ | $5$ |
| ECC | $10$ | $30$ | $45$ | $50$ |

1. Calculer la moyenne $\overline{x}$ et l'écart-type $\sigma$ (à $0{,}1$ près).
2. Déterminer la médiane $M_e$ par interpolation linéaire.

**Corrigé :**
1. Centres : $5, 15, 25, 35$.
   $\overline{x} = \dfrac{10(5) + 20(15) + 15(25) + 5(35)}{50} = \dfrac{50 + 300 + 375 + 175}{50} = \dfrac{900}{50} = 18$.
   $\dfrac{1}{50}\sum n_i c_i^{2} = \dfrac{10(25) + 20(225) + 15(625) + 5(1\,225)}{50} = \dfrac{250 + 4\,500 + 9\,375 + 6\,125}{50} = \dfrac{20\,250}{50} = 405$.
   $V = 405 - 18^{2} = 405 - 324 = 81$, d'où $\sigma = \sqrt{81} = 9$.
2. La moitié de l'effectif est $25$, située dans $[10 ; 20[$ (entre $\text{ECC} = 10$ et $\text{ECC} = 30$) :
   $$\dfrac{M_e - 10}{20 - 10} = \dfrac{25 - 10}{30 - 10} \Longleftrightarrow \dfrac{M_e - 10}{10} = \dfrac{15}{20} = 0{,}75 \Longleftrightarrow M_e = 17{,}5$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'abscisse du point d'intersection du polygone des ECC et du polygone des ECD est :  
A. La moyenne $\overline{x}$  
B. Le mode  
C. La médiane $M_e$  
D. L'écart-type $\sigma$  
*Réponse correcte :* C — *Explication :* À l'intersection, $\text{ECC} = \text{ECD} = \dfrac{N}{2}$, ce qui correspond à la médiane.

**Question 2 :** Si l'on ajoute $5$ à toutes les valeurs d'une série statistique, son écart-type $\sigma$ :  
A. Augmente de $5$  
B. Est multiplié par $5$  
C. Reste inchangé  
D. Augmente de $25$  
*Réponse correcte :* C — *Explication :* La dispersion autour de la moyenne ne change pas lors d'une translation des données.
