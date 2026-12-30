# SÉQUENCE 41 : STATISTIQUES (PARTIE A : MOYENNE, VARIANCE, ÉCART-TYPE ET QUARTILES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer la moyenne, la variance et l'écart-type** d'une série statistique (discrète ou regroupée en classes).
2. **Déterminer les paramètres de position** (médiane, quartiles $Q_1, Q_3$) et l'écart interquartile.
3. **Interpréter la dispersion** d'une série à l'aide du couple $(\overline{x} ; \sigma)$ ou du diagramme en boîte.

---

## I. Activité préparatoire
Deux classes de 1ère S ont obtenu la même moyenne de $12/20$ en mathématiques. Dans la classe A, toutes les notes sont entre $10$ et $14$. Dans la classe B, elles s'étalent de $3$ à $19$.
1. La moyenne suffit-elle à comparer les deux classes ?
2. Comment mesurer l'écart moyen des notes autour de $12$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Paramètres de position
Soit une série statistique d'effectif total $N = \sum_{i=1}^{p} n_i$ :
- **Moyenne :** $\overline{x} = \dfrac{1}{N}\sum_{i=1}^{p} n_i x_i = \sum_{i=1}^{p} f_i x_i$ (pour des classes, $x_i$ est le centre de la classe).
- **Médiane $M_e$ :** valeur qui partage la série ordonnée en deux sous-séries de même effectif ($50\,\%$ au moins de chaque côté).
- **Quartiles $Q_1$ et $Q_3$ :** au moins $25\,\%$ des valeurs sont $\le Q_1$ et au moins $75\,\%$ sont $\le Q_3$. L'**écart interquartile** est $Q_3 - Q_1$.

### 2. Paramètres de dispersion : variance et écart-type
- **Variance :** moyenne des carrés des écarts à la moyenne :
  $$V = \dfrac{1}{N}\sum_{i=1}^{p} n_i (x_i - \overline{x})^{2} = \left(\dfrac{1}{N}\sum_{i=1}^{p} n_i x_i^{2}\right) - \overline{x}^{2} \quad \text{(formule de König-Huygens)}$$
- **Écart-type :** $\sigma = \sqrt{V}$ (s'exprime dans la même unité que les valeurs $x_i$).
- **Propriété affine :** Si $y_i = a x_i + b$, alors $\overline{y} = a\overline{x} + b$, $V(y) = a^{2} V(x)$ et $\sigma(y) = |a|\sigma(x)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer la moyenne, la variance et l'écart-type de la série : valeurs $\{2 ; 4 ; 6 ; 8\}$ d'effectifs respectifs $\{1 ; 2 ; 1 ; 1\}$.  
**Corrigé :** Effectif total $N = 1 + 2 + 1 + 1 = 5$.  
$$\overline{x} = \dfrac{1(2) + 2(4) + 1(6) + 1(8)}{5} = \dfrac{24}{5} = 4{,}8$$
Calculons $\dfrac{1}{N}\sum n_i x_i^{2} = \dfrac{1(4) + 2(16) + 1(36) + 1(64)}{5} = \dfrac{136}{5} = 27{,}2$.  
Par König-Huygens : $V = 27{,}2 - 4{,}8^{2} = 27{,}2 - 23{,}04 = 4{,}16$.  
Écart-type : $\sigma = \sqrt{4{,}16} \approx 2{,}04$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écart-type $\sigma$ est égal à :  
A. $V^{2}$  
B. $\sqrt{V}$  
C. $\dfrac{V}{N}$  
D. $2V$  
*Réponse correcte :* B — L'écart-type est la racine carrée de la variance.

**Question 2 :** Si on ajoute $+3$ à toutes les valeurs d'une série, comment évolue l'écart-type $\sigma$ ?  
A. Il augmente de $3$  
B. Il est multiplié par $3$  
C. Il reste inchangé  
D. Il diminue de $3$  
*Réponse correcte :* C — $\sigma(x + b) = |1|\sigma(x) = \sigma(x)$ : une translation ne change pas la dispersion.

**Question 3 :** Si on multiplie toutes les valeurs d'une série par $2$, la variance $V$ est multipliée par :  
A. $2$  
B. $4$  
C. $\sqrt{2}$  
D. $1$  
*Réponse correcte :* B — $V(ax) = a^{2} V(x) = 4V(x)$.

**Question 4 :** L'écart interquartile d'une série est :  
A. $Q_3 + Q_1$  
B. $Q_3 - Q_1$  
C. $\text{Max} - \text{Min}$  
D. $Q_2 - Q_1$  
*Réponse correcte :* B — Différence entre le troisième et le premier quartile.

**Question 5 :** Pour une série regroupée en classes $[10 ; 20[$, on utilise pour calculer la moyenne :  
A. La borne inférieure $10$  
B. La borne supérieure $20$  
C. Le centre de classe $15$  
D. L'amplitude $10$  
*Réponse correcte :* C — Chaque classe est représentée par son centre $\dfrac{10 + 20}{2} = 15$.

**Question 6 :** La variance d'une série statistique est toujours :  
A. Négative  
B. Positive ou nulle  
C. Strictement supérieure à $1$  
D. Comprise entre $0$ et $1$  
*Réponse correcte :* B — C'est une moyenne de carrés.

**Question 7 :** Si toutes les valeurs d'une série sont égales à $10$, alors son écart-type vaut :  
A. $10$  
B. $1$  
C. $0$  
D. $100$  
*Réponse correcte :* C — Aucune dispersion autour de la moyenne.

**Question 8 :** La formule de König-Huygens donne la variance $V$ par :  
A. $\overline{x^{2}} + \overline{x}^{2}$  
B. $\overline{x^{2}} - \overline{x}^{2}$  
C. $(\overline{x} - x_i)^{2}$  
D. $\sqrt{\overline{x^{2}}}$  
*Réponse correcte :* B — Moyenne des carrés moins carré de la moyenne.
