# TP 15 : ÉTUDE ET CONSTRUCTION DES CONIQUES À CENTRES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Étudier les fonctions explicites associées** à l'ellipse ($y = \pm \dfrac{b}{a}\sqrt{a^{2} - x^{2}}$) et à l'hyperbole ($y = \pm \dfrac{b}{a}\sqrt{x^{2} - a^{2}}$).
2. **Tracer avec précision** une ellipse (rectangle circonscrit, tangentes aux sommets) et une hyperbole (asymptotes, rectangle fondamental, tangentes verticales aux sommets).

---

## I. Activité préparatoire
On considère la fonction $f(x) = \dfrac{3}{4}\sqrt{16 - x^{2}}$ sur $[0 ; 4]$.
1. Étudier la dérivabilité de $f$ en $x = 4^{-}$ et en déduire la tangente à la courbe au point $(4 ; 0)$.
2. Dresser le tableau de variation de $f$ sur $[0 ; 4]$ et compléter la courbe de l'ellipse $\dfrac{x^{2}}{16} + \dfrac{y^{2}}{9} = 1$ par symétries.

---

## II. Méthode d'étude analytique et de tracé

### A. Ellipse : $y = \pm \dfrac{b}{a}\sqrt{a^{2} - x^{2}}$ ($a > 0, b > 0$)
- On étudie $f(x) = \dfrac{b}{a}\sqrt{a^{2} - x^{2}}$ sur $[0 ; a]$ (compléter par symétries par rapport à $(Oy)$ et $(Ox)$).
- $f'(x) = \dfrac{-bx}{a\sqrt{a^{2} - x^{2}}} \le 0$ sur $[0 ; a[$ : $f$ décroît de $b$ à $0$.
- **Tangentes aux sommets :** horizontales en $(0 ; \pm b)$ ($f'(0) = 0$) et **verticales** en $(\pm a ; 0)$ ($\lim\limits_{x \to a^{-}} f'(x) = -\infty$).

### B. Hyperbole : $y = \pm \dfrac{b}{a}\sqrt{x^{2} - a^{2}}$ ($a > 0, b > 0$)
- On étudie $g(x) = \dfrac{b}{a}\sqrt{x^{2} - a^{2}}$ sur $[a ; +\infty[$ (compléter par symétries par rapport à $(Oy)$ et $(Ox)$).
- $g'(x) = \dfrac{bx}{a\sqrt{x^{2} - a^{2}}} > 0$ sur $]a ; +\infty[$ : $g$ croît de $0$ à $+\infty$.
- **Tangentes aux sommets $(\pm a ; 0)$ :** **verticales** ($\lim\limits_{x \to a^{+}} g'(x) = +\infty$).
- **Asymptote en $+\infty$ :** $g(x) - \dfrac{b}{a}x = \dfrac{b}{a}\left(\sqrt{x^{2} - a^{2}} - x\right) = \dfrac{-ab}{\sqrt{x^{2} - a^{2}} + x} \xrightarrow[x \to +\infty]{} 0$. Donc la droite $y = \dfrac{b}{a}x$ est **asymptote oblique** en $+\infty$ (et par symétries, les deux asymptotes sont $y = \pm \dfrac{b}{a}x$).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Tracé d'une hyperbole et aire d'un quart d'ellipse
1. Soit $(H) : \dfrac{x^{2}}{4} - \dfrac{y^{2}}{9} = 1$. Donner les équations de ses asymptotes, les coordonnées de ses sommets et l'allure de son tracé à l'aide de $g(x) = \dfrac{3}{2}\sqrt{x^{2} - 4}$.
2. Montrer que l'aire du domaine compris entre $y = \dfrac{b}{a}\sqrt{a^{2} - x^{2}}$, $(Ox)$, $x = 0$ et $x = a$ vaut $\dfrac{\pi ab}{4}$ (en utilisant $\int_0^a \sqrt{a^{2} - x^{2}}\,dx = \dfrac{\pi a^{2}}{4}$, aire d'un quart de disque de rayon $a$).

**Corrigé :**
1. $a = 2, b = 3$. Sommets : $A(2 ; 0)$ et $A'(-2 ; 0)$ (tangentes verticales $x = 2$ et $x = -2$). Asymptotes : $y = \dfrac{3}{2}x$ et $y = -\dfrac{3}{2}x$.
   Pour $x \ge 2$, $g(x) = \dfrac{3}{2}\sqrt{x^{2} - 4} < \dfrac{3}{2}x$ : la branche supérieure est **sous** son asymptote $y = \dfrac{3}{2}x$.
2. $\mathcal{A}_1 = \displaystyle\int_{0}^{a} \dfrac{b}{a}\sqrt{a^{2} - x^{2}}\,dx = \dfrac{b}{a} \times \dfrac{\pi a^{2}}{4} = \dfrac{\pi ab}{4}$. Par symétrie des $4$ quadrants, l'aire totale de l'ellipse vaut $4 \times \dfrac{\pi ab}{4} = \pi ab$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Aux sommets $(\pm a ; 0)$ de l'ellipse $\dfrac{x^{2}}{a^{2}} + \dfrac{y^{2}}{b^{2}} = 1$, les tangentes sont :  
A. Horizontales  
B. Verticales  
C. Obliques de pente $\pm\dfrac{b}{a}$  
D. Inexistantes  
*Réponse correcte :* B — *Explication :* La dérivée de $\sqrt{a^{2} - x^{2}}$ tend vers $-\infty$ en $a^{-}$.

**Question 2 :** Pour $x > a$, la courbe $y = \dfrac{b}{a}\sqrt{x^{2} - a^{2}}$ est située par rapport à son asymptote $y = \dfrac{b}{a}x$ :  
A. Au-dessus  
B. En dessous  
C. Confondue  
D. Tantôt au-dessus, tantôt en dessous  
*Réponse correcte :* B — *Explication :* $\sqrt{x^{2} - a^{2}} < \sqrt{x^{2}} = x$ pour tout $x > a > 0$.
