# SÉQUENCE 10 : FONCTIONS (PARTIE E : ÉTUDE DE FONCTIONS POLYNÔMES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Conduire l'étude complète d'une fonction polynôme** (degré $2$ ou $3$) : domaine $\mathbb{R}$, limites en $-\infty$ et $+\infty$, dérivée, signe de $f'$, tableau de variation.
2. **Déterminer les points d'intersection avec les axes**, les tangentes remarquables et **tracer la courbe représentative $\mathcal{C}_f$**.

---

## I. Activité préparatoire
Soit $f(x) = x^{3} - 3x + 2$ définie sur $\mathbb{R}$.
1. Quelles sont les limites de $f$ en $-\infty$ et $+\infty$ ?
2. Calculer $f'(x)$, dresser le tableau de variation de $f$ et trouver les coordonnées des deux extrémums.

---

## II. Méthode d'étude d'une fonction polynôme

Pour un polynôme $f$ défini sur $D_f = \mathbb{R}$ :
1. **Limites aux bornes :** $\lim\limits_{x \to \pm\infty} f(x)$ est la limite du **terme de plus haut degré** (pas d'asymptote pour un polynôme de degré $\ge 2$).
2. **Dérivée $f'(x)$ et signe :** Si $\deg(f) = 3$, alors $f'$ est un trinôme du 2nd degré dont on étudie le signe via $\Delta$ ou factorisation.
3. **Tableau de variation :** reporter les valeurs des extrémums et les limites aux bornes.
4. **Points particuliers et tracé :**
   - Intersection avec $(Oy)$ : point $(0 ; f(0))$.
   - Intersections éventuelles avec $(Ox)$ : résoudre $f(x) = 0$.
   - Tangentes horizontales aux extrémums.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude complète d'un polynôme de degré 3
Soit $f(x) = -x^{3} + 3x^{2} - 2$ définie sur $\mathbb{R}$.
1. Calculer $\lim\limits_{x \to -\infty} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$, étudier son signe et dresser le tableau de variation de $f$.
3. Déterminer l'équation de la tangente $(T)$ à $\mathcal{C}_f$ au point d'abscisse $1$.

**Corrigé :**
1. $\lim\limits_{x \to -\infty} f(x) = \lim\limits_{x \to -\infty} (-x^{3}) = +\infty$, et $\lim\limits_{x \to +\infty} f(x) = \lim\limits_{x \to +\infty} (-x^{3}) = -\infty$.
2. $f'(x) = -3x^{2} + 6x = 3x(-x + 2)$.
   $f'(x) = 0 \Leftrightarrow x = 0$ ou $x = 2$.
   - Sur $]-\infty ; 0]$, $f'(x) \le 0$ : $f$ est décroissante ($f(0) = -2$, minimum local).
   - Sur $[0 ; 2]$, $f'(x) \ge 0$ : $f$ est croissante ($f(2) = -8 + 12 - 2 = 2$, maximum local).
   - Sur $[2 ; +\infty[$, $f'(x) \le 0$ : $f$ est décroissante.
3. $f(1) = -1 + 3 - 2 = 0$ et $f'(1) = -3 + 6 = 3$.
   Tangente $(T)$ : $y = 3(x - 1) + 0$, soit $y = 3x - 3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $f(x) = 2x^{3} - 5x + 1$, $\lim\limits_{x \to -\infty} f(x)$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $2$  
D. $1$  
*Réponse correcte :* B — *Explication :* $\lim\limits_{x \to -\infty} (2x^{3}) = -\infty$.

**Question 2 :** L'intersection de $\mathcal{C}_f$ avec l'axe des ordonnées $(Oy)$ a pour coordonnées :  
A. $(f(0) ; 0)$  
B. $(0 ; f(0))$  
C. $(1 ; f(1))$  
D. $(0 ; 0)$ toujours  
*Réponse correcte :* B — *Explication :* Sur $(Oy)$, l'abscisse $x$ vaut $0$, donc $y = f(0)$.
