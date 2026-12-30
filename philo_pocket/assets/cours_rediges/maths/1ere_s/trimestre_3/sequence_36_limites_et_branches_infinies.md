# SÉQUENCE 36 : LIMITES ET CONTINUITÉ (PARTIE C : ÉTUDE DES BRANCHES INFINIES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître la méthode générale d'étude des branches infinies** lorsque $\lim_{x \to \pm\infty} f(x) = \pm\infty$.
2. **Distinguer asymptote oblique, direction asymptotique et branches paraboliques**.
3. **Interpréter graphiquement** chaque type de branche infinie sur un repère.

---

## I. Activité préparatoire
Comparer le comportement en $+\infty$ des trois fonctions suivantes, qui tendent toutes vers $+\infty$ :
$f(x) = \sqrt{x}$, $g(x) = x^{2}$ et $h(x) = 2x + \dfrac{1}{x}$.
1. Calculer pour chacune $\lim_{x \to +\infty} \dfrac{\text{fonction}(x)}{x}$.
2. Que remarque-t-on pour l'allure de leur courbe lorsque $x$ devient très grand ?

---

## II. Cours structuré et Savoirs fondamentaux

Lorsque $\lim_{x \to +\infty} f(x) = \pm\infty$ (ou en $-\infty$), on étudie $\lim_{x \to \pm\infty} \dfrac{f(x)}{x}$ :

### 1. Cas $\lim_{x \to \pm\infty} \dfrac{f(x)}{x} = 0$
$\mathscr{C}_f$ admet une **branche parabolique de direction l'axe des abscisses $(Ox)$** (la courbe s'aplatit parallèlement à $(Ox)$, comme $x \mapsto \sqrt{x}$).

### 2. Cas $\lim_{x \to \pm\infty} \dfrac{f(x)}{x} = \pm\infty$
$\mathscr{C}_f$ admet une **branche parabolique de direction l'axe des ordonnées $(Oy)$** (la courbe monte ou descend très vite parallèlement à $(Oy)$, comme $x \mapsto x^{2}$).

### 3. Cas $\lim_{x \to \pm\infty} \dfrac{f(x)}{x} = a \in \mathbb{R}^{*}$
On calcule alors $\lim_{x \to \pm\infty} [f(x) - ax]$ :
- Si cette limite est finie égale à $b \in \mathbb{R}$, la droite $y = ax + b$ est **asymptote oblique** à $\mathscr{C}_f$.
- Si cette limite est $\pm\infty$, $\mathscr{C}_f$ admet une **branche parabolique de direction la droite $y = ax$**.
- Si elle n'a pas de limite, il n'y a pas d'asymptote (direction asymptotique $y = ax$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier la branche infinie en $+\infty$ de $f(x) = x + \sqrt{x}$.  
**Corrigé :** $\lim_{x \to +\infty} f(x) = +\infty$.  
$$\lim_{x \to +\infty} \dfrac{f(x)}{x} = \lim_{x \to +\infty} \left(1 + \dfrac{\sqrt{x}}{x}\right) = \lim_{x \to +\infty} \left(1 + \dfrac{1}{\sqrt{x}}\right) = 1 = a$$
Calculons $\lim_{x \to +\infty} [f(x) - 1 \cdot x] = \lim_{x \to +\infty} \sqrt{x} = +\infty$.  
Conclusion : $\mathscr{C}_f$ admet en $+\infty$ une **branche parabolique de direction la droite d'équation $y = x$**.

**Exercice 2 :** Étudier la branche infinie en $+\infty$ de $g(x) = \sqrt{x^{2} + 4x}$.  
**Corrigé :** $\lim_{x \to +\infty} \dfrac{g(x)}{x} = \lim_{x \to +\infty} \sqrt{1 + \dfrac{4}{x}} = 1$.  
$g(x) - x = \sqrt{x^{2} + 4x} - x = \dfrac{4x}{\sqrt{x^{2} + 4x} + x} = \dfrac{4}{\sqrt{1 + \dfrac{4}{x}} + 1} \xrightarrow[x \to +\infty]{} \dfrac{4}{2} = 2$.  
Donc la droite $y = x + 2$ est **asymptote oblique** à $\mathscr{C}_g$ en $+\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim_{x \to +\infty} f(x) = +\infty$ et $\lim_{x \to +\infty} \dfrac{f(x)}{x} = 0$, alors $\mathscr{C}_f$ admet en $+\infty$ :  
A. Une asymptote horizontale $y = 0$  
B. Une branche parabolique de direction $(Ox)$  
C. Une branche parabolique de direction $(Oy)$  
D. Une asymptote oblique $y = x$  
*Réponse correcte :* B — $\dfrac{f(x)}{x} \to 0$ indique une croissance lente par rapport à $x$ : branche parabolique selon $(Ox)$.

**Question 2 :** Si $\lim_{x \to +\infty} f(x) = +\infty$ et $\lim_{x \to +\infty} \dfrac{f(x)}{x} = +\infty$, alors $\mathscr{C}_f$ admet :  
A. Une asymptote verticale  
B. Une branche parabolique de direction $(Ox)$  
C. Une branche parabolique de direction $(Oy)$  
D. Une asymptote oblique  
*Réponse correcte :* C — Croissance plus rapide que toute droite non verticale : direction $(Oy)$.

**Question 3 :** Si $\lim_{x \to +\infty} \dfrac{f(x)}{x} = 3$ et $\lim_{x \to +\infty} [f(x) - 3x] = -2$, alors $\mathscr{C}_f$ admet :  
A. Une branche parabolique de direction $y = 3x$  
B. Une asymptote oblique d'équation $y = 3x - 2$  
C. Une asymptote horizontale $y = -2$  
D. Une asymptote verticale $x = 3$  
*Réponse correcte :* B — $f(x) - (3x - 2) \to 0$.

**Question 4 :** Si $\lim_{x \to +\infty} \dfrac{f(x)}{x} = -2$ et $\lim_{x \to +\infty} [f(x) + 2x] = +\infty$, alors $\mathscr{C}_f$ admet :  
A. Une asymptote oblique $y = -2x$  
B. Une branche parabolique de direction $y = -2x$  
C. Une branche parabolique de direction $(Oy)$  
D. Une asymptote horizontale  
*Réponse correcte :* B — La différence tend vers l'infini, donc ce n'est pas une asymptote mais une branche parabolique de direction $y = -2x$.

**Question 5 :** Quelle est la nature de la branche infinie de $f(x) = x^{3}$ en $+\infty$ ?  
A. Branche parabolique de direction $(Ox)$  
B. Branche parabolique de direction $(Oy)$  
C. Asymptote oblique $y = x$  
D. Asymptote horizontale  
*Réponse correcte :* B — $\lim_{x \to +\infty} \dfrac{x^{3}}{x} = \lim_{x \to +\infty} x^{2} = +\infty$.

**Question 6 :** Quelle est la nature de la branche infinie de $f(x) = \sqrt{x} - 1$ en $+\infty$ ?  
A. Branche parabolique de direction $(Ox)$  
B. Branche parabolique de direction $(Oy)$  
C. Asymptote horizontale $y = -1$  
D. Asymptote oblique $y = x - 1$  
*Réponse correcte :* A — $\lim_{x \to +\infty} \dfrac{\sqrt{x} - 1}{x} = 0$.

**Question 7 :** Pour rechercher une asymptote oblique en $+\infty$, on commence par calculer :  
A. $\lim_{x \to +\infty} f'(x)$  
B. $\lim_{x \to +\infty} \dfrac{f(x)}{x}$  
C. $f(0)$  
D. $\lim_{x \to 0} f(x)$  
*Réponse correcte :* B — On détermine d'abord le coefficient directeur éventuel $a = \lim \dfrac{f(x)}{x}$.

**Question 8 :** Une fonction polynôme de degré $2$ admet en $+\infty$ :  
A. Une asymptote oblique  
B. Une branche parabolique de direction $(Oy)$  
C. Une branche parabolique de direction $(Ox)$  
D. Une asymptote horizontale  
*Réponse correcte :* B — $\lim \dfrac{ax^{2} + bx + c}{x} = \pm\infty$.
