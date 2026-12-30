# SÉQUENCE 7 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE B : OPÉRATIONS SUR LES LIMITES ET CONTINUITÉ)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer la limite d'une somme, d'un produit ou d'un quotient** de fonctions simples.
2. **Reconnaître les formes indéterminées** et lever les cas simples.
3. **Identifier la continuité d'une fonction** en un point $x_0$ et sur un intervalle.

---

## I. Activité préparatoire
On considère $f(x) = 3x + \dfrac{2}{x}$ définie sur $\mathbb{R}^{*}$.
1. Vers quelle valeur tend $3x$ quand $x \to +\infty$ ? Et $\dfrac{2}{x}$ ? En déduire $\lim_{x \to +\infty} f(x)$.
2. Calculer $\lim_{x \to 1} f(x)$ et comparer avec $f(1)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Opérations sur les limites
Soient $f$ et $g$ deux fonctions admettant des limites en $a$ ($a$ réel ou $\pm\infty$) :
- **Somme :** $\lim (f + g) = \lim f + \lim g$ (sauf forme indéterminée $+\infty - \infty$).
- **Produit :** $\lim (f \cdot g) = \lim f \times \lim g$ (sauf forme indéterminée $0 \times \infty$).
- **Quotient :** $\lim \left(\dfrac{f}{g}\right) = \dfrac{\lim f}{\lim g}$ si $\lim g \neq 0$ (sauf formes indéterminées $\dfrac{\infty}{\infty}$ et $\dfrac{0}{0}$).
- Si $\lim f = L \neq 0$ et $\lim g = 0$ avec signe constant (noté $0^{+}$ ou $0^{-}$), alors $\lim \dfrac{f}{g} = \pm\infty$ selon la règle des signes.

### 2. Continuité en un point
- Une fonction $f$ est **continue en $x_0 \in D_f$** si $\lim_{x \to x_0} f(x) = f(x_0)$.
- Graphiquement, une fonction continue sur un intervalle $I$ se trace **sans lever le crayon** sur $I$.
- Les fonctions polynômes et les fonctions rationnelles (sur leur domaine de définition) sont continues.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\lim_{x \to +\infty} \left(x^{2} + \dfrac{5}{x}\right)$ et $\lim_{x \to 2^{+}} \dfrac{3}{x - 2}$.  
**Corrigé :**  
- $\lim_{x \to +\infty} x^{2} = +\infty$ et $\lim_{x \to +\infty} \dfrac{5}{x} = 0$, donc par somme $\lim_{x \to +\infty} \left(x^{2} + \dfrac{5}{x}\right) = +\infty$.  
- Lorsque $x \to 2^{+}$, $x - 2 \to 0^{+}$ et $3 > 0$, donc $\lim_{x \to 2^{+}} \dfrac{3}{x - 2} = +\infty$.

**Exercice 2 :** La fonction $f(x) = \dfrac{x^{2} - 1}{x + 3}$ est-elle continue en $1$ ? En $-3$ ?  
**Corrigé :** En $1 \in D_f$, $f$ est rationnelle donc continue en $1$ ($\lim_{x \to 1} f(x) = f(1) = 0$). En $-3 \notin D_f$, $f$ n'est pas définie donc non continue en $-3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim_{x \to +\infty} f(x) = 3$ et $\lim_{x \to +\infty} g(x) = -\infty$, alors $\lim_{x \to +\infty} [f(x) + g(x)]$ vaut :  
A. $3$  
B. $+\infty$  
C. $-\infty$  
D. Forme indéterminée  
*Réponse correcte :* C — Ajouter $3$ à $-\infty$ reste $-\infty$.

**Question 2 :** Si $\lim_{x \to +\infty} f(x) = -2$ et $\lim_{x \to +\infty} g(x) = +\infty$, alors $\lim_{x \to +\infty} [f(x) \cdot g(x)]$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. Forme indéterminée  
*Réponse correcte :* B — Produit d'un négatif par $+\infty$ : $-\infty$.

**Question 3 :** Laquelle de ces situations est une forme indéterminée ?  
A. $+\infty + (+\infty)$  
B. $\dfrac{5}{0^{+}}$  
C. $+\infty - \infty$  
D. $2 \times (-\infty)$  
*Réponse correcte :* C — $+\infty - \infty$ ne permet pas de conclure directement.

**Question 4 :** $\lim_{x \to 3^{-}} \dfrac{4}{x - 3}$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $\dfrac{4}{3}$  
*Réponse correcte :* B — Pour $x < 3$, $x - 3 \to 0^{-}$, et $\dfrac{4}{0^{-}} = -\infty$.

**Question 5 :** Une fonction $f$ est continue en $x_0$ si :  
A. $f(x_0) > 0$  
B. $\lim_{x \to x_0} f(x) = f(x_0)$  
C. $\lim_{x \to x_0} f(x) = 0$  
D. $f$ est croissante  
*Réponse correcte :* B — C'est la définition même de la continuité en $x_0$.

**Question 6 :** Que vaut $\lim_{x \to +\infty} \left(4 - \dfrac{3}{x^{2}}\right)$ ?  
A. $0$  
B. $4$  
C. $+\infty$  
D. $1$  
*Réponse correcte :* B — $\dfrac{3}{x^{2}} \to 0$, donc la limite vaut $4 - 0 = 4$.

**Question 7 :** Toute fonction polynôme est continue sur :  
A. $[0 ; +\infty[$ uniquement  
B. $\mathbb{R}^{*}$  
C. $\mathbb{R}$  
D. $\mathbb{N}$  
*Réponse correcte :* C — Les polynômes sont continus sur tout $\mathbb{R}$.

**Question 8 :** Si $\lim_{x \to 0} f(x) = 5$ et $f(0) = 2$, alors en $0$ la fonction $f$ est :  
A. Continue  
B. Discontinue (non continue)  
C. Dérivable  
D. Nulle  
*Réponse correcte :* B — La limite en $0$ ($5$) est différente de l'image $f(0) = 2$.
