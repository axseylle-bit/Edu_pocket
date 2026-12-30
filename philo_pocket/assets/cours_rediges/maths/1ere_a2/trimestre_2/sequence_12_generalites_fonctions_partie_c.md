# SÉQUENCE 12 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE C : OPÉRATIONS SUR LES LIMITES ET CONTINUITÉ)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer la limite d'une somme, d'un produit ou d'un quotient** de fonctions.
2. **Identifier les quatre formes indéterminées** ($+\infty - \infty$, $0 \times \infty$, $\dfrac{\infty}{\infty}$, $\dfrac{0}{0}$).
3. **Vérifier la continuité d'une fonction** en un point $x_0$ ($\lim_{x \to x_0} f(x) = f(x_0)$).

---

## I. Activité préparatoire
Soit $f(x) = x^{2} + \dfrac{3}{x}$ définie sur $\mathbb{R}^{*}$.
1. Calculer $\lim_{x \to +\infty} x^{2}$ et $\lim_{x \to +\infty} \dfrac{3}{x}$, puis en déduire $\lim_{x \to +\infty} f(x)$.
2. Calculer $\lim_{x \to 1} f(x)$ et comparer avec $f(1)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Opérations sur les limites
Soient $f$ et $g$ admettant des limites en $a$ ($a \in \mathbb{R}$ ou $\pm\infty$) :
- **Somme :** $\lim (f + g) = \lim f + \lim g$ (sauf $+\infty - \infty$).
- **Produit :** $\lim (f \cdot g) = \lim f \times \lim g$ (sauf $0 \times \infty$).
- **Quotient :** $\lim \dfrac{f}{g} = \dfrac{\lim f}{\lim g}$ si $\lim g \neq 0$ (sauf $\dfrac{\infty}{\infty}$ et $\dfrac{0}{0}$).
- Si $\lim f = L \neq 0$ et $\lim g = 0^{+}$ (ou $0^{-}$), $\lim \dfrac{f}{g} = \pm\infty$ selon la règle des signes.

### 2. Continuité en un point
- Une fonction $f$ est **continue en $x_0 \in D_f$** si $\lim_{x \to x_0} f(x) = f(x_0)$.
- Les fonctions polynômes et rationnelles sont continues sur tout intervalle de leur ensemble de définition.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\lim_{x \to -\infty} \left(-3x + \dfrac{4}{x}\right)$ et $\lim_{x \to 5^{+}} \dfrac{2}{x - 5}$.  
**Corrigé :**  
- Quand $x \to -\infty$, $-3x \to +\infty$ et $\dfrac{4}{x} \to 0$, donc la somme tend vers $+\infty$.  
- Quand $x \to 5^{+}$, $x - 5 \to 0^{+}$ et $2 > 0$, donc $\lim_{x \to 5^{+}} \dfrac{2}{x - 5} = +\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim_{x \to +\infty} f(x) = -4$ et $\lim_{x \to +\infty} g(x) = +\infty$, alors $\lim_{x \to +\infty} [f(x) + g(x)]$ vaut :  
A. $-4$  
B. $+\infty$  
C. $-\infty$  
D. Forme indéterminée  
*Réponse correcte :* B — Ajouter $-4$ à $+\infty$ reste $+\infty$.

**Question 2 :** Si $\lim_{x \to +\infty} f(x) = 3$ et $\lim_{x \to +\infty} g(x) = -\infty$, alors $\lim_{x \to +\infty} [f(x) \cdot g(x)]$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. Forme indéterminée  
*Réponse correcte :* B — $3 \times (-\infty) = -\infty$.

**Question 3 :** Laquelle de ces écritures est une forme indéterminée ?  
A. $\dfrac{3}{0^{+}}$  
B. $0 \times \infty$  
C. $(+\infty) \times (+\infty)$  
D. $-\infty - \infty$  
*Réponse correcte :* B — $0 \times \infty$ est une forme indéterminée.

**Question 4 :** $\lim_{x \to 2^{-}} \dfrac{5}{x - 2}$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $5$  
*Réponse correcte :* B — Pour $x < 2$, $x - 2 \to 0^{-}$ et $5 > 0$, donc $-\infty$.

**Question 5 :** Une fonction $f$ est continue en $x_0$ si :  
A. $\lim_{x \to x_0} f(x) = f(x_0)$  
B. $f(x_0) = 0$  
C. $\lim_{x \to x_0} f(x) = +\infty$  
D. $f$ est paire  
*Réponse correcte :* A — Définition de la continuité en $x_0$.

**Question 6 :** Que vaut $\lim_{x \to +\infty} \left(7 + \dfrac{2}{x}\right)$ ?  
A. $0$  
B. $2$  
C. $7$  
D. $+\infty$  
*Réponse correcte :* C — $\dfrac{2}{x} \to 0$, donc la limite vaut $7$.

**Question 7 :** Les fonctions rationnelles sont continues sur :  
A. $\mathbb{R}$ entier toujours  
B. Tout intervalle de leur ensemble de définition  
C. $[0 ; +\infty[$ uniquement  
D. $\mathbb{N}$  
*Réponse correcte :* B — Elles sont continues partout où le dénominateur ne s'annule pas.

**Question 8 :** Si $\lim_{x \to 1} f(x) = 3$ et $f(1) = 0$, alors $f$ en $1$ est :  
A. Continue  
B. Non continue (discontinue)  
C. Dérivable  
D. Constante  
*Réponse correcte :* B — La limite ($3$) est différente de $f(1) = 0$.
