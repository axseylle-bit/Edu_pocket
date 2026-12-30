# SÉQUENCE 15 : COMPLÉMENT SUR LA DÉRIVATION (ACCROISSEMENTS FINIS, DÉRIVÉES SUCCESSIVES)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Calculer les dérivées successives** $f'$, $f''$, $f^{(3)}$, $\dots$, $f^{(n)}$ d'une fonction.
2. **Connaître l'inégalité des accroissements finis (IAF)** et l'utiliser pour encadrer $f(b) - f(a)$ ou majorer la distance $|u_{n+1} - \alpha|$ d'une suite récurrente.
3. **Identifier un point d'inflexion** (annulation avec changement de signe de la dérivée seconde $f''$).

---

## I. Activité préparatoire
Soit $f(x) = x^{3} - 3x^{2} + 2x + 1$.
1. Calculer la dérivée première $f'(x)$, puis la dérivée seconde $f''(x) = (f')'(x)$.
2. Pour quelle valeur de $x$ a-t-on $f''(x) = 0$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivées successives et point d'inflexion
Soit $f$ une fonction dérivable sur un intervalle $I$.
- Si $f'$ est dérivable sur $I$, sa dérivée est la **dérivée seconde** de $f$, notée $f''$ (ou $f^{(2)}$). Par récurrence, on définit la **dérivée $n$-ième**, notée $f^{(n)} = (f^{(n-1)})'$.
- **Point d'inflexion :** Si $f''$ s'annule en $x_0$ **en changeant de signe**, le point $A(x_0 ; f(x_0))$ est un **point d'inflexion** de $\mathcal{C}_f$ (la courbe traverse sa tangente en $A$).

### B. Inégalité des accroissements finis (IAF)
Soit $f$ une fonction dérivable sur un intervalle $I$ contenant $a$ et $b$ ($a < b$).
- **Forme 1 (Encadrement) :** S'il existe deux réels $m$ et $M$ tels que pour tout $x \in [a ; b]$, $m \le f'(x) \le M$, alors :
  $$m(b - a) \le f(b) - f(a) \le M(b - a)$$
- **Forme 2 (Majoration en valeur absolue) :** S'il existe un réel $k \ge 0$ tel que pour tout $x \in I$, $|f'(x)| \le k$, alors pour tous $x, y \in I$ :
  $$|f(x) - f(y)| \le k\,|x - y|$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Dérivées successives et point d'inflexion
Soit $f(x) = x^{3} - 6x^{2} + 9x + 1$ sur $\mathbb{R}$.
1. Calculer $f'(x)$, $f''(x)$ et $f^{(3)}(x)$.
2. Montrer que $\mathcal{C}_f$ admet un point d'inflexion et déterminer ses coordonnées.

**Corrigé :**
1. $f'(x) = 3x^{2} - 12x + 9$, $f''(x) = 6x - 12$, $f^{(3)}(x) = 6$.
2. $f''(x) = 0 \Leftrightarrow 6x - 12 = 0 \Leftrightarrow x = 2$. Comme $f''(x) < 0$ pour $x < 2$ et $f''(x) > 0$ pour $x > 2$, $f''$ s'annule en $2$ en changeant de signe.
   $f(2) = 8 - 24 + 18 + 1 = 3$. Le point $I(2 ; 3)$ est un point d'inflexion de $\mathcal{C}_f$.

### Exercice 2 : Application de l'IAF à une suite
Soit $f(x) = \sqrt{x + 2}$ sur $[0 ; +\infty[$.
1. Montrer que pour tout $x \ge 0$, $|f'(x)| \le \dfrac{1}{2\sqrt{2}}$.
2. En déduire que pour tous $x, y \in [0 ; +\infty[$, $|f(x) - f(y)| \le \dfrac{1}{2\sqrt{2}}|x - y|$.

**Corrigé :**
1. Pour $x \ge 0$, $f'(x) = \dfrac{1}{2\sqrt{x + 2}} > 0$. Comme $x + 2 \ge 2$, $\sqrt{x + 2} \ge \sqrt{2}$, donc $0 < f'(x) \le \dfrac{1}{2\sqrt{2}}$.
2. D'après l'inégalité des accroissements finis sur $[0 ; +\infty[$, pour tous $x, y \ge 0$, $|f(x) - f(y)| \le \dfrac{1}{2\sqrt{2}}|x - y|$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $f(x) = x^{4} + 2x^{2}$, que vaut $f''(x)$ ?  
A. $4x^{3} + 4x$  
B. $12x^{2} + 4$  
C. $24x$  
D. $12x^{2}$  
*Réponse correcte :* B — *Explication :* $f'(x) = 4x^{3} + 4x$, puis $f''(x) = 12x^{2} + 4$.

**Question 2 :** Si $|f'(x)| \le 0{,}5$ sur $[1 ; 5]$, alors $|f(5) - f(1)|$ est au plus égal à :  
A. $0{,}5$  
B. $2$  
C. $4$  
D. $2{,}5$  
*Réponse correcte :* B — *Explication :* $|f(5) - f(1)| \le 0{,}5 \times |5 - 1| = 0{,}5 \times 4 = 2$.
