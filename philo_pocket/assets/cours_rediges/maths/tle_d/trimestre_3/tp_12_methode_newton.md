# TP 12 : MÉTHODE DE NEWTON (APPROXIMATION D'UN ZÉRO D'UNE FONCTION)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 11 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Comprendre l'interprétation géométrique de la méthode de Newton** (abscisse de l'intersection de la tangente en $x_n$ avec l'axe des abscisses).
2. **Appliquer la formule de récurrence** $x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$ pour approcher rapidement une solution $\alpha$ de $f(x) = 0$.

---

## I. Activité préparatoire
On cherche à approcher $\sqrt{2}$, solution positive de $f(x) = x^{2} - 2 = 0$, en partant de $x_0 = 1{,}5$.
1. Écrire l'équation de la tangente $(T_0)$ à la parabole $y = x^{2} - 2$ au point d'abscisse $x_0$.
2. Calculer l'abscisse $x_1$ du point d'intersection de $(T_0)$ avec l'axe $(Ox)$ ($y = 0$). Comparer $x_1$ à $\sqrt{2} \approx 1{,}4142$.

---

## II. Principe et algorithme de la méthode de Newton

Soit $f$ une fonction dérivable sur $[a ; b]$ telle que $f(\alpha) = 0$ et $f'(x) \neq 0$ au voisinage de $\alpha$.
- Au point $(x_n ; f(x_n))$, la tangente à $\mathcal{C}_f$ a pour équation :
  $$y = f'(x_n)(x - x_n) + f(x_n)$$
- Elle coupe l'axe des abscisses ($y = 0$) au point d'abscisse $x_{n+1}$ telle que :
  $$0 = f'(x_n)(x_{n+1} - x_n) + f(x_n) \Longleftrightarrow x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$$
- Si $x_0$ est suffisamment proche de $\alpha$, la suite $(x_n)$ converge **très rapidement** (convergence quadratique) vers $\alpha$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Calcul approché de $\sqrt{3}$ et d'une racine cubique
1. Appliquer la méthode de Newton à $f(x) = x^{2} - 3$ avec $x_0 = 2$ pour calculer $x_1$ et $x_2$ (fractions exactes, puis valeurs décimales à $10^{-4}$ près).
2. Écrire la relation de récurrence de Newton pour approcher la solution de $x^{3} + x - 3 = 0$.

**Corrigé :**
1. $f(x) = x^{2} - 3$ et $f'(x) = 2x$, donc :
   $$x_{n+1} = x_n - \dfrac{x_n^{2} - 3}{2x_n} = \dfrac{x_n^{2} + 3}{2x_n}$$
   - Pour $x_0 = 2$ : $x_1 = \dfrac{4 + 3}{4} = \dfrac{7}{4} = 1{,}75$.
   - $x_2 = \dfrac{(\dfrac{7}{4})^{2} + 3}{2(\dfrac{7}{4})} = \dfrac{\dfrac{49}{16} + \dfrac{48}{16}}{\dfrac{7}{2}} = \dfrac{97}{16} \times \dfrac{2}{7} = \dfrac{97}{56} \approx 1{,}7321$.
   *(Valeur exacte : $\sqrt{3} \approx 1{,}73205$, déjà précise à $10^{-4}$ en seulement $2$ itérations !)*
2. $g(x) = x^{3} + x - 3$, $g'(x) = 3x^{2} + 1$, d'où :
   $$x_{n+1} = x_n - \dfrac{x_n^{3} + x_n - 3}{3x_n^{2} + 1} = \dfrac{2x_n^{3} + 3}{3x_n^{2} + 1}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Géométriquement, $x_{n+1}$ dans la méthode de Newton est l'abscisse de l'intersection avec $(Ox)$ de :  
A. La sécante passant par $(a ; f(a))$ et $(b ; f(b))$  
B. La tangente à $\mathcal{C}_f$ au point d'abscisse $x_n$  
C. La normale à $\mathcal{C}_f$ en $x_n$  
D. La droite $y = x$  
*Réponse correcte :* B — *Explication :* On remplace localement la courbe par sa tangente en $x_n$.

**Question 2 :** Pour $f(x) = x^{2} - 5$ et $x_0 = 2$, que vaut $x_1$ ?  
A. $2{,}25$  
B. $2{,}5$  
C. $2{,}2$  
D. $1{,}75$  
*Réponse correcte :* A — *Explication :* $x_1 = 2 - \dfrac{4 - 5}{4} = 2 + \dfrac{1}{4} = 2{,}25$.
