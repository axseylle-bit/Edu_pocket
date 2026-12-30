# SÉQUENCE 3 : STATISTIQUES (PARTIE A : TD SUR LES STATISTIQUES À UNE VARIABLE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Calculer les paramètres de position** d'une série statistique discrète ou regroupée en classes : mode, classe modale, moyenne $\overline{x}$, médiane $M_e$ et quartiles $Q_1, Q_3$.
2. **Calculer les paramètres de dispersion** : étendue, écart interquartile $Q_3 - Q_1$, variance $V$ et écart-type $\sigma$.
3. **Interpréter les résultats** dans une situation concrète (notes, salaires, tailles).

---

## I. Activité préparatoire
Les notes sur $20$ d'un élève de Tle A2 à **Libreville** en Philosophie sont : $10$, $12$, $14$, $12$, $17$.
1. Calculer sa moyenne $\overline{x}$ et déterminer sa note médiane.
2. Quelle est l'étendue de cette série de notes ?

---

## II. Rappels essentiels (Série à une variable)

Soit une série de valeurs $x_i$ (ou centres de classes $c_i$) d'effectifs $n_i$, d'effectif total $N = \sum n_i$ :
- **Moyenne :** $\overline{x} = \dfrac{1}{N} \sum_{i=1}^{p} n_i x_i$.
- **Variance et Écart-type :**
  $$V = \dfrac{1}{N} \sum_{i=1}^{p} n_i (x_i - \overline{x})^{2} = \left(\dfrac{1}{N} \sum_{i=1}^{p} n_i x_i^{2}\right) - \overline{x}^{2}, \qquad \sigma = \sqrt{V}$$
- **Médiane ($M_e$) et Quartiles ($Q_1, Q_3$) :**
  - Dans une série ordonnée, $M_e$ partage l'effectif en deux moitiés ($50\,\%$ au moins de part et d'autre).
  - $Q_1$ correspond à $25\,\%$ des effectifs cumulés croissants, et $Q_3$ à $75\,\%$. L'écart interquartile est $Q_3 - Q_1$.
  - Pour des **classes continues**, on détermine $M_e$, $Q_1$, $Q_3$ par **interpolation linéaire** sur le polygone des fréquences (ou effectifs) cumulées croissantes.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Série regroupée en classes
On relève les âges de $40$ membres d'une association culturelle à **Franceville** :

| Classe d'âges | $[15 ; 25[$ | $[25 ; 35[$ | $[35 ; 45[$ | $[45 ; 55[$ |
| :--- | :--- | :--- | :--- | :--- |
| Effectif $n_i$ | $8$ | $16$ | $10$ | $6$ |
| Centre $c_i$ | $20$ | $30$ | $40$ | $50$ |

1. Déterminer la classe modale et calculer l'âge moyen $\overline{x}$.
2. Calculer la variance $V$ et l'écart-type $\sigma$ (à $0{,}1$ près).
3. Déterminer la médiane $M_e$ par interpolation linéaire.

**Corrigé :**
1. La classe modale (plus grand effectif $16$) est $[25 ; 35[$.
   $\overline{x} = \dfrac{8(20) + 16(30) + 10(40) + 6(50)}{40} = \dfrac{160 + 480 + 400 + 300}{40} = \dfrac{1\,340}{40} = 33{,}5\text{ ans}$.
2. $\dfrac{1}{40}\sum n_i c_i^{2} = \dfrac{8(400) + 16(900) + 10(1\,600) + 6(2\,500)}{40} = \dfrac{3\,200 + 14\,400 + 16\,000 + 15\,000}{40} = \dfrac{48\,600}{40} = 1\,215$.
   $V = 1\,215 - 33{,}5^{2} = 1\,215 - 1\,122{,}25 = 92{,}75$, donc $\sigma = \sqrt{92{,}75} \approx 9{,}6\text{ ans}$.
3. Effectifs cumulés croissants : $8$, $24$, $34$, $40$. La moitié de l'effectif est $\dfrac{40}{2} = 20$, située dans $[25 ; 35[$ (entre $8$ et $24$).
   Par interpolation linéaire :
   $$\dfrac{M_e - 25}{35 - 25} = \dfrac{20 - 8}{24 - 8} \Longleftrightarrow \dfrac{M_e - 25}{10} = \dfrac{12}{16} = 0{,}75 \Longleftrightarrow M_e = 25 + 7{,}5 = 32{,}5\text{ ans}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écart-type $\sigma$ est égal à :  
A. $V^{2}$  
B. $\sqrt{V}$  
C. $\dfrac{V}{N}$  
D. $Q_3 - Q_1$  
*Réponse correcte :* B — *Explication :* Par définition, l'écart-type est la racine carrée de la variance.

**Question 2 :** Pour la série ordonnée $\{2 ; 4 ; 7 ; 9 ; 13\}$, la médiane vaut :  
A. $4$  
B. $7$  
C. $9$  
D. $6$  
*Réponse correcte :* B — *Explication :* Il y a $5$ valeurs, la médiane est la $3^\text{e}$ valeur, soit $7$.
