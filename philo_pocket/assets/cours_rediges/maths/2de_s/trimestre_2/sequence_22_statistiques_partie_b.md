# SÉQUENCE 22 : STATISTIQUES (PARTIE B : SÉRIES CONTINUES, VARIANCE ET ÉCART-TYPE)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Traiter une série statistique regroupée en classes** (centre de classe, densité, histogramme, polygone des ECC).
2. **Calculer et interpréter la variance $V$ et l'écart-type $\sigma$** pour mesurer la dispersion autour de la moyenne $\bar{x}$.
3. **Comparer deux séries statistiques** à l'aide du couple $(\bar{x}, \sigma)$ et du couple $(M_e, Q_3 - Q_1)$.

---

## I. Activité préparatoire
Deux élèves ont obtenu les notes suivantes :
- Élève A : $10 ; 10 ; 10 ; 10$ (moyenne $10$).
- Élève B : $2 ; 18 ; 4 ; 16$ (moyenne $10$).
1. Les deux élèves ont-ils la même régularité ?
2. Calculer pour chaque élève la moyenne des carrés des écarts à la moyenne : $\dfrac{1}{4}\sum (x_i - 10)^{2}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Séries regroupées en classes
Pour une classe $[a ; b[$ d'effectif $n_i$ :
- **Centre de la classe :** $c_i = \dfrac{a + b}{2}$. On calcule la moyenne avec les centres : $\bar{x} \approx \dfrac{1}{N}\sum n_i c_i$.
- **Histogramme :** les **aires** des rectangles sont proportionnelles aux effectifs (si les classes ont des amplitudes différentes, la hauteur vaut $h_i = \dfrac{n_i}{\text{amplitude}}$).

### B. Variance et écart-type (Paramètres de dispersion)
- **Variance ($V$) :** moyenne des carrés des écarts à la moyenne $\bar{x}$ :
  $$V = \dfrac{1}{N}\sum_{i=1}^{p} n_i (x_i - \bar{x})^{2} = \left(\dfrac{1}{N}\sum_{i=1}^{p} n_i x_i^{2}\right) - \bar{x}^{2}$$
  *(Formule de König-Huygens très pratique pour les calculs.)*
- **Écart-type ($\sigma$) :** racine carrée de la variance :
  $$\sigma = \sqrt{V}$$
  Plus $\sigma$ est petit, plus la série est **homogène** (concentrée autour de $\bar{x}$).

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Calcul de variance et écart-type
On relève les masses (en kg) de $10$ colis : $2 ; 3 ; 3 ; 4 ; 5 ; 5 ; 5 ; 6 ; 8 ; 9$.
1. Calculer la moyenne $\bar{x}$.
2. Calculer la variance $V$ et l'écart-type $\sigma$ (arrondi à $0{,}01$).

---

## Corrigés détaillés

### Exercice 1
1. $\bar{x} = \dfrac{2 + 3 + 3 + 4 + 5 + 5 + 5 + 6 + 8 + 9}{10} = \dfrac{50}{10} = 5\text{ kg}$.
2. $\dfrac{1}{10}\sum x_i^{2} = \dfrac{4 + 9 + 9 + 16 + 25 + 25 + 25 + 36 + 64 + 81}{10} = \dfrac{294}{10} = 29{,}4$.  
   $V = 29{,}4 - 5^{2} = 4{,}4$.  
   $\sigma = \sqrt{4{,}4} \approx 2{,}10\text{ kg}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écart-type $\sigma$ est égal à :  
A. $V^{2}$  
B. $\sqrt{V}$  
C. $\dfrac{V}{N}$  
D. $\bar{x}^{2}$  
*Réponse correcte :* B — La variance $V$ est le carré de l'écart-type.

**Question 2 :** Dans un histogramme, lorsque les amplitudes des classes sont inégales, ce qui est proportionnel à l'effectif est :  
A. La hauteur  
B. L'aire du rectangle  
C. La largeur  
D. Le périmètre  
*Réponse correcte :* B — $\text{Aire} = \text{amplitude} \times \text{densité} = \text{effectif}$.

**Question 3 :** Si toutes les valeurs d'une série sont égales à $12$, alors l'écart-type $\sigma$ vaut :  
A. $12$  
B. $0$  
C. $1$  
D. $\sqrt{12}$  
*Réponse correcte :* B — Aucune dispersion : tous les écarts à la moyenne sont nuls.

**Question 4 :** Quel couple résume le mieux la tendance centrale et la dispersion d'une série sensible aux valeurs extrêmes ?  
A. $(\bar{x}, \sigma)$  
B. $(M_e, Q_3 - Q_1)$  
C. $(\text{Mode}, N)$  
D. $(\text{Min}, \text{Max})$  
*Réponse correcte :* A — $\bar{x}$ et $\sigma$ sont associés ; $(M_e, Q_3 - Q_1)$ est le couple robuste.

**Question 5 :** Le centre de la classe $[10 ; 20[$ est :  
A. $10$  
B. $15$  
C. $20$  
D. $30$  
*Réponse correcte :* B — $\dfrac{10 + 20}{2} = 15$.

**Question 6 :** La variance d'une série statistique est :  
A. Toujours négative  
B. Toujours positive ou nulle  
C. Parfois négative  
D. Toujours supérieure à $\bar{x}$  
*Réponse correcte :* B — C'est une moyenne de carrés.

**Question 7 :** Si $V = 9$, alors $\sigma$ vaut :  
A. $81$  
B. $3$  
C. $4{,}5$  
D. $9$  
*Réponse correcte :* B — $\sqrt{9} = 3$.

**Question 8 :** Si on ajoute $+5$ à toutes les valeurs d'une série, l'écart-type $\sigma$ :  
A. Augmente de $5$  
B. Reste inchangé  
C. Est multiplié par $5$  
D. Diminue de $5$  
*Réponse correcte :* B — Une translation ne modifie pas la dispersion des données.
