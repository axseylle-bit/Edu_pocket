# TP 9 : MÉTHODE DE NEWTON

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Établir et programmer la suite de Newton** $x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$ pour résoudre numériquement $f(x) = 0$.
2. **Justifier la convergence** (cas convexe / concave) et estimer la précision obtenue.

---

## I. Activité préparatoire
On veut approcher $\sqrt[3]{2}$ (solution de $f(x) = x^{3} - 2 = 0$) à partir de $x_0 = 1{,}5$.
1. Écrire la relation liant $x_{n+1}$ à $x_n$.
2. Calculer $x_1$ et $x_2$ à $10^{-4}$ près.

---

## II. Savoir-faire essentiels

- **Formule de récurrence :** $x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$.
- **Justification géométrique :** $x_{n+1}$ est l'abscisse du point d'intersection de la tangente à $\mathcal{C}_f$ en $(x_n ; f(x_n))$ avec l'axe $(Ox)$.
- **Convergence (cas convexe) :** Si $f$ est $\mathcal{C}^{2}$ sur $[a ; b]$, $f(\alpha) = 0$, $f' > 0$ et $f'' \ge 0$ (convexe), alors pour tout $x_0 \in ]\alpha ; b]$, la suite $(x_n)$ est **décroissante, minorée par $\alpha$**, et **converge vers $\alpha$**.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Étude de convergence pour $\sqrt{a}$ (algorithme de Héron)
Soit $a > 0$, $f(x) = x^{2} - a$ sur $]0 ; +\infty[$ et $x_0 > \sqrt{a}$.
1. Écrire $x_{n+1}$ en fonction de $x_n$ et $a$.
2. Montrer que pour tout $n \ge 1$, $x_n \ge \sqrt{a}$ et que $(x_n)$ est décroissante vers $\sqrt{a}$.

**Corrigé :**
1. $x_{n+1} = x_n - \dfrac{x_n^{2} - a}{2x_n} = \dfrac{1}{2}\left(x_n + \dfrac{a}{x_n}\right)$.
2. Pour tout $x > 0$, $x_{n+1} - \sqrt{a} = \dfrac{x_n^{2} - 2\sqrt{a}x_n + a}{2x_n} = \dfrac{(x_n - \sqrt{a})^{2}}{2x_n} \ge 0$, donc $x_n \ge \sqrt{a}$ pour tout $n$.
   De plus, $x_{n+1} - x_n = -\dfrac{x_n^{2} - a}{2x_n} \le 0$ car $x_n \ge \sqrt{a}$.
   $(x_n)$ est décroissante et minorée par $\sqrt{a}$, donc converge vers $\ell \ge \sqrt{a}$ vérifiant $\ell = \dfrac{1}{2}\left(\ell + \dfrac{a}{\ell}\right) \Leftrightarrow \ell^{2} = a \Leftrightarrow \ell = \sqrt{a}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans la méthode de Newton pour $f(x) = e^x - 2$, la formule de récurrence est :  
A. $x_{n+1} = x_n - 1 + 2e^{-x_n}$  
B. $x_{n+1} = x_n + 1 - 2e^{-x_n}$  
C. $x_{n+1} = \ln(2)$  
D. $x_{n+1} = x_n - e^{x_n} + 2$  
*Réponse correcte :* A — *Explication :* $x_n - \dfrac{e^{x_n} - 2}{e^{x_n}} = x_n - 1 + 2e^{-x_n}$.

**Question 2 :** Si $f(x_n) = 0$, alors la méthode de Newton donne $x_{n+1} =$ :  
A. $0$  
B. $x_n$  
C. $1$  
D. $f'(x_n)$  
*Réponse correcte :* B — *Explication :* $x_n - \dfrac{0}{f'(x_n)} = x_n$.
