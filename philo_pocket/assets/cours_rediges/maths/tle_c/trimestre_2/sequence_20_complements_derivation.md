# SÉQUENCE 20 : COMPLÉMENTS SUR LA DÉRIVATION (RÉCIPROQUE ET IAF)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Démontrer et appliquer la formule de dérivation de la fonction réciproque** : $(f^{-1})'(y_0) = \dfrac{1}{f'(f^{-1}(y_0))}$.
2. **Appliquer l'inégalité des accroissements finis (IAF)** pour encadrer des fonctions, prouver des inégalités et étudier la convergence de suites récurrentes.

---

## I. Activité préparatoire
Soit $f(x) = x + \cos(x)$ sur $\mathbb{R}$.
1. Montrer que $f$ réalise une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
2. Calculer $(f^{-1})'(1)$ sachant que $f(0) = 1$ et $f'(0) = 1$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivée de la fonction réciproque
Soit $f$ continue et strictement monotone sur un intervalle $I$, et $f^{-1}$ sa bijection réciproque sur $J = f(I)$.
- Si $f$ est dérivable en $x_0 \in I$ et **$f'(x_0) \neq 0$**, alors $f^{-1}$ est dérivable en $y_0 = f(x_0)$ et :
  $$(f^{-1})'(y_0) = \dfrac{1}{f'(x_0)} = \dfrac{1}{f'(f^{-1}(y_0))}$$
- Si $f'(x_0) = 0$, $\mathcal{C}_{f^{-1}}$ admet une **tangente verticale** au point $(y_0 ; x_0)$.

### B. Inégalité des accroissements finis (IAF)
- Soit $f$ dérivable sur $I$ contenant $a < b$. Si $\forall x \in [a ; b],\; m \le f'(x) \le M$, alors :
  $$m(b - a) \le f(b) - f(a) \le M(b - a)$$
- Si $\forall x \in I,\; |f'(x)| \le k$, alors $\forall x, y \in I,\; |f(x) - f(y)| \le k\,|x - y|$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Réciproque et IAF
1. Soit $f(x) = \sin(x)$ sur $\left[-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right]$, de réciproque $\arcsin : [-1 ; 1] \to \left[-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right]$.
   Montrer que $\arcsin$ est dérivable sur $]-1 ; 1[$ et calculer $(\arcsin)'(y)$.
2. À l'aide de l'IAF appliquée à $\ln$ sur $[n ; n + 1]$ ($n \ge 1$), montrer que $\dfrac{1}{n + 1} \le \ln(n + 1) - \ln(n) \le \dfrac{1}{n}$.

**Corrigé :**
1. Pour $y \in ]-1 ; 1[$, $x = \arcsin(y) \in \left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$, où $f'(x) = \cos(x) > 0$.
   Ainsi $\cos(x) = \sqrt{1 - \sin^{2}(x)} = \sqrt{1 - y^{2}}$, d'où :
   $$(\arcsin)'(y) = \dfrac{1}{\cos(x)} = \dfrac{1}{\sqrt{1 - y^{2}}}$$
2. Sur $[n ; n + 1]$, $(\ln t)' = \dfrac{1}{t}$ vérifie $\dfrac{1}{n + 1} \le \dfrac{1}{t} \le \dfrac{1}{n}$. Par l'IAF sur $[n ; n + 1]$ (longueur $1$) :
   $$\dfrac{1}{n + 1} \le \ln(n + 1) - \ln(n) \le \dfrac{1}{n}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f(x) = x^{3} - 1$, au point $y_0 = -1$ ($x_0 = 0$), la courbe de $f^{-1}$ admet :  
A. Une tangente horizontale  
B. Une tangente verticale ($x = -1$)  
C. Une asymptote  
D. Un point anguleux  
*Réponse correcte :* B — *Explication :* $f'(0) = 0$, donc la tangente à $\mathcal{C}_{f^{-1}}$ en $(-1 ; 0)$ est verticale.

**Question 2 :** Par l'IAF sur $[0 ; x]$ ($x > 0$) avec $\sin'(t) = \cos(t) \le 1$, on obtient :  
A. $\sin(x) \ge x$  
B. $\sin(x) \le x$  
C. $\sin(x) = x$  
D. $\cos(x) \le x$  
*Réponse correcte :* B — *Explication :* $\sin(x) - \sin(0) \le 1(x - 0) \Rightarrow \sin(x) \le x$.
