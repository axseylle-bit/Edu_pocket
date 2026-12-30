# SÉQUENCE 44 : COURBES PARAMÉTRÉES PLANES (PARTIE B : ÉTUDE COMPLÈTE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Réduire le domaine d'étude** d'une courbe paramétrée par périodicité, parité et symétries (axes, origine, droite $y = x$).
2. **Dresser le tableau de variations conjointes** de $x(t)$ et $y(t)$, étudier les **points remarquables** (tangentes horizontales, verticales, **points stationnaires** où $x'(t_0) = y'(t_0) = 0$) et les **branches infinies**.
3. **Tracer avec précision** la courbe paramétrée.

---

## I. Activité préparatoire
Soit la courbe $(C)$ définie sur $\mathbb{R}$ par $x(t) = \cos(t)$ et $y(t) = \sin(2t)$ (courbe de Lissajous).
1. Quelle est la période commune de $x$ et $y$ ? Comparer $M(-t)$ et $M(t)$, puis $M(\pi - t)$ et $M(t)$.
2. Sur quel intervalle réduit suffit-il d'étudier $(C)$ ?

---

## II. Plan complet d'étude d'une courbe paramétrée

1. **Domaine de définition $D$ et réduction :**
   - Périodicité $T$ commune à $x$ et $y$.
   - Symétries : $M(-t) = (x(t) ; -y(t)) \Rightarrow$ symétrie par rapport à $(Ox)$ ; $M(-t) = (-x(t) ; y(t)) \Rightarrow$ symétrie par rapport à $(Oy)$ ; $M(-t) = (-x(t) ; -y(t)) \Rightarrow$ symétrie par rapport à $O$ ; $M(\alpha - t) = (y(t) ; x(t)) \Rightarrow$ symétrie par rapport à $y = x$.
2. **Variations conjointes :** calculer $x'(t)$ et $y'(t)$ et regrouper leurs signes et variations dans un même tableau.
3. **Tangentes et points stationnaires :**
   - Si $x'(t_0) = 0$ et $y'(t_0) \neq 0$ : tangente verticale.
   - Si $y'(t_0) = 0$ et $x'(t_0) \neq 0$ : tangente horizontale.
   - Si $x'(t_0) = y'(t_0) = 0$ (point stationnaire) : chercher la limite de $\dfrac{y(t) - y(t_0)}{x(t) - x(t_0)}$ quand $t \to t_0$ pour trouver la pente de la tangente (point de rebroussement ou d'inflexion).
4. **Branches infinies et tracé** (intersections avec $(Ox)$ et $(Oy)$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude complète d'une courbe de Lissajous
Reprenons $x(t) = \cos(t)$ et $y(t) = \sin(2t)$ pour $t \in \mathbb{R}$.
1. Justifier la réduction à $\left[0 ; \dfrac{\pi}{2}\right]$.
2. Dresser le tableau de variations conjointes sur $\left[0 ; \dfrac{\pi}{2}\right]$ et préciser les tangentes en $t = 0$, $t = \dfrac{\pi}{4}$ et $t = \dfrac{\pi}{2}$.

**Corrigé :**
1. $2\pi$-périodique (intervalle $[-\pi ; \pi]$). $x(-t) = x(t)$ et $y(-t) = -y(t)$ : symétrie par rapport à $(Ox)$, on réduit à $[0 ; \pi]$.
   De plus, $x(\pi - t) = -\cos(t) = -x(t)$ et $y(\pi - t) = \sin(2\pi - 2t) = -\sin(2t) = -y(t)$ : symétrie par rapport à $O$, on réduit à $\left[0 ; \dfrac{\pi}{2}\right]$.
2. Sur $\left[0 ; \dfrac{\pi}{2}\right]$ : $x'(t) = -\sin(t) \le 0$ ($x$ décroît de $1$ à $0$), et $y'(t) = 2\cos(2t)$ s'annule en $t = \dfrac{\pi}{4}$ ($y$ croît de $0$ à $1$ sur $\left[0 ; \dfrac{\pi}{4}\right]$, puis décroît de $1$ à $0$ sur $\left[\dfrac{\pi}{4} ; \dfrac{\pi}{2}\right]$).
   - En $t = 0$ : $M(1 ; 0)$, $\overrightarrow{V}(0) = (0 ; 2)$ : **tangente verticale**.
   - En $t = \dfrac{\pi}{4}$ : $M\left(\dfrac{\sqrt{2}}{2} ; 1\right)$, $\overrightarrow{V}\left(\dfrac{\pi}{4}\right) = \left(-\dfrac{\sqrt{2}}{2} ; 0\right)$ : **tangente horizontale**.
   - En $t = \dfrac{\pi}{2}$ : $M(0 ; 0)$, $\overrightarrow{V}\left(\dfrac{\pi}{2}\right) = (-1 ; -2)$ : pente $\dfrac{-2}{-1} = 2$ (tangente $y = 2x$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** En un point $M(t_0)$ où $x'(t_0) = 0$ et $y'(t_0) = 5$, la tangente à la courbe est :  
A. Horizontale  
B. Verticale  
C. De pente $5$  
D. Inexistante  
*Réponse correcte :* B — *Explication :* Vecteur directeur $(0 ; 5)$ colinéaire à $\vec{j}$ (vertical).

**Question 2 :** Si $x(\pi + t) = x(t)$ et $y(\pi + t) = y(t)$, la courbe est décrite entièrement sur un intervalle de longueur :  
A. $2\pi$  
B. $\pi$  
C. $\dfrac{\pi}{2}$  
D. $4\pi$  
*Réponse correcte :* B — *Explication :* La fonction vectorielle $t \mapsto M(t)$ est $\pi$-périodique.
