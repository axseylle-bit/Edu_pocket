# SÉQUENCE 49 : CONIQUES (PARTIE B : ÉQUATIONS RÉDUITES ET TANGENTE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître l'équation cartésienne réduite** d'une parabole ($y^{2} = 2px$), d'une ellipse ($\dfrac{x^{2}}{a^{2}} + \dfrac{y^{2}}{b^{2}} = 1$) et d'une hyperbole ($\dfrac{x^{2}}{a^{2}} - \dfrac{y^{2}}{b^{2}} = 1$).
2. **Déterminer les éléments caractéristiques** (centre, sommets, foyers, directrices, asymptotes, excentricité) à partir d'une équation du 2nd degré.
3. **Écrire l'équation de la tangente** en un point $M_0(x_0 ; y_0)$ d'une conique par la règle de dédoublement.

---

## I. Activité préparatoire
On considère l'ellipse $(E) : \dfrac{x^{2}}{25} + \dfrac{y^{2}}{9} = 1$.
1. Identifier $a$ et $b$, puis calculer $c = \sqrt{a^{2} - b^{2}}$ et l'excentricité $e = \dfrac{c}{a}$.
2. Quelles sont les coordonnées des foyers $F$ et $F'$ ?

---

## II. Cours structuré et Savoirs fondamentaux

| Conique | Équation réduite | Paramètres & Éléments clés | Tangente en $M_0(x_0 ; y_0)$ |
| :--- | :--- | :--- | :--- |
| **Parabole** | $y^{2} = 2px$ ($p > 0$) | Sommet $O$, foyer $F\left(\dfrac{p}{2} ; 0\right)$, directrice $x = -\dfrac{p}{2}$, $e = 1$ | $y y_0 = p(x + x_0)$ |
| **Ellipse** ($a > b$) | $\dfrac{x^{2}}{a^{2}} + \dfrac{y^{2}}{b^{2}} = 1$ | $c = \sqrt{a^{2} - b^{2}}$, $e = \dfrac{c}{a} < 1$, foyers $(\pm c ; 0)$, directrices $x = \pm \dfrac{a^{2}}{c}$ | $\dfrac{x x_0}{a^{2}} + \dfrac{y y_0}{b^{2}} = 1$ |
| **Hyperbole** | $\dfrac{x^{2}}{a^{2}} - \dfrac{y^{2}}{b^{2}} = 1$ | $c = \sqrt{a^{2} + b^{2}}$, $e = \dfrac{c}{a} > 1$, foyers $(\pm c ; 0)$, asymptotes $y = \pm \dfrac{b}{a}x$ | $\dfrac{x x_0}{a^{2}} - \dfrac{y y_0}{b^{2}} = 1$ |

*(Règle de dédoublement : $x^{2} \to x x_0$, $y^{2} \to y y_0$, $2x \to x + x_0$, $2y \to y + y_0$.)*

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Réduction et éléments d'une hyperbole
Soit $(H) : 9x^{2} - 16y^{2} - 18x - 64y - 199 = 0$.
1. Mettre l'équation sous forme réduite et identifier la conique.
2. Donner son centre $\Omega$, ses sommets, ses foyers et ses asymptotes.

**Corrigé :**
1. $9(x^{2} - 2x) - 16(y^{2} + 4y) = 199 \Leftrightarrow 9\left[(x - 1)^{2} - 1\right] - 16\left[(y + 2)^{2} - 4\right] = 199$
   $\Leftrightarrow 9(x - 1)^{2} - 16(y + 2)^{2} = 199 + 9 - 64 = 144 \Leftrightarrow \dfrac{(x - 1)^{2}}{16} - \dfrac{(y + 2)^{2}}{9} = 1$.
   C'est une **hyperbole** avec $a = 4$, $b = 3$ et $c = \sqrt{16 + 9} = 5$ ($e = \dfrac{5}{4}$).
2. Centre $\Omega(1 ; -2)$. Sommets : $A(1 + 4 ; -2) = (5 ; -2)$ et $A'(1 - 4 ; -2) = (-3 ; -2)$.
   Foyers : $F(6 ; -2)$ et $F'(-4 ; -2)$.
   Asymptotes : $y + 2 = \pm \dfrac{3}{4}(x - 1)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation de la tangente à l'ellipse $\dfrac{x^{2}}{4} + \dfrac{y^{2}}{9} = 1$ au point $M_0(0 ; 3)$ est :  
A. $x = 0$  
B. $y = 3$  
C. $y = -3$  
D. $\dfrac{x}{4} + \dfrac{y}{3} = 1$  
*Réponse correcte :* B — *Explication :* $\dfrac{0 \cdot x}{4} + \dfrac{3y}{9} = 1 \Leftrightarrow \dfrac{y}{3} = 1 \Leftrightarrow y = 3$.

**Question 2 :** Les asymptotes de l'hyperbole $\dfrac{x^{2}}{9} - \dfrac{y^{2}}{4} = 1$ ont pour équations :  
A. $y = \pm \dfrac{2}{3}x$  
B. $y = \pm \dfrac{3}{2}x$  
C. $y = \pm \dfrac{4}{9}x$  
D. Aucune asymptote  
*Réponse correcte :* A — *Explication :* $a = 3, b = 2 \Rightarrow y = \pm \dfrac{b}{a}x = \pm \dfrac{2}{3}x$.
