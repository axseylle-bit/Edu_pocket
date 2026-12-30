# SÉQUENCE 10 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE B : FONCTION COMPOSÉE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir la fonction composée** $g \circ f$ de deux fonctions $f$ et $g$ et déterminer son ensemble de définition.
2. **Décomposer une fonction** en un enchaînement de fonctions de référence.
3. **Déterminer le sens de variation** d'une fonction composée sur un intervalle donné.

---

## I. Activité préparatoire
On considère les fonctions $f(x) = x - 3$ et $g(x) = \sqrt{x}$.
1. Pour quelles valeurs de $x$ peut-on calculer $g(f(x))$ ?
2. Exprimer $h(x) = g(f(x))$ en fonction de $x$, puis comparer avec $k(x) = f(g(x))$.
3. La composition des fonctions est-elle commutative ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et domaine de définition
Soient $f : D_f \to \mathbb{R}$ et $g : D_g \to \mathbb{R}$ deux fonctions.  
La **fonction composée** de $f$ suivie de $g$, notée $g \circ f$ (lire « $g$ rond $f$ »), est définie par :
$$(g \circ f)(x) = g(f(x))$$
Son ensemble de définition est :
$$D_{g \circ f} = \{x \in D_f \mid f(x) \in D_g\}$$
**Attention :** En général, $g \circ f \neq f \circ g$.

### 2. Décomposition d'une fonction
De nombreuses fonctions s'écrivent comme composées de fonctions de référence ($x \mapsto ax + b$, $x \mapsto x^{2}$, $x \mapsto \dfrac{1}{x}$, $x \mapsto \sqrt{x}$, $\sin$, $\cos$).  
*Exemple :* $h(x) = \dfrac{1}{x^{2} + 1}$ est la composée $g \circ f$ avec $f(x) = x^{2} + 1$ suivie de $g(X) = \dfrac{1}{X}$.

### 3. Sens de variation d'une fonction composée
Soit $f$ monotone sur un intervalle $I$ telle que $f(I) \subset J$, et $g$ monotone sur $J$ :
- Si $f$ et $g$ ont **le même sens de variation** (toutes deux croissantes ou toutes deux décroissantes), alors $g \circ f$ est **croissante** sur $I$.
- Si $f$ et $g$ ont **des sens de variation contraires** (l'une croissante, l'autre décroissante), alors $g \circ f$ est **décroissante** sur $I$.

*(Règle pratique des signes : $+ \times + = +$, $- \times - = +$, $+ \times - = -$.)*

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soient $f(x) = 2x - 1$ et $g(x) = \dfrac{1}{x}$. Déterminer $D_{g \circ f}$, $(g \circ f)(x)$, $D_{f \circ g}$ et $(f \circ g)(x)$.  
**Corrigé :**  
- $D_f = \mathbb{R}$ et $D_g = \mathbb{R}^{*}$.  
- $x \in D_{g \circ f} \Leftrightarrow f(x) \neq 0 \Leftrightarrow 2x - 1 \neq 0 \Leftrightarrow x \neq \dfrac{1}{2}$. Donc $D_{g \circ f} = \mathbb{R} \setminus \left\{\dfrac{1}{2}\right\}$ et $(g \circ f)(x) = \dfrac{1}{2x - 1}$.  
- $x \in D_{f \circ g} \Leftrightarrow x \in D_g$ et $g(x) \in \mathbb{R} \Leftrightarrow x \neq 0$. Donc $D_{f \circ g} = \mathbb{R}^{*}$ et $(f \circ g)(x) = \dfrac{2}{x} - 1$.

**Exercice 2 :** Étudier le sens de variation de $h(x) = \sqrt{-2x + 6}$ sur $]-\infty ; 3]$.  
**Corrigé :** On pose $u(x) = -2x + 6$ sur $I = ]-\infty ; 3]$ et $v(X) = \sqrt{X}$ sur $J = [0 ; +\infty[$.  
Pour $x \le 3$, $-2x + 6 \ge 0$, donc $u(I) \subset J$.  
$u$ est affine de coefficient directeur $-2 < 0$, donc $u$ est **décroissante** sur $I$.  
$v$ est **croissante** sur $[0 ; +\infty[$.  
Par composition de sens contraires, $h = v \circ u$ est **décroissante** sur $]-\infty ; 3]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f(x) = x + 2$ et $g(x) = x^{2}$, alors $(g \circ f)(x)$ vaut :  
A. $x^{2} + 2$  
B. $(x + 2)^{2}$  
C. $x^{2} + 4$  
D. $2x + 2$  
*Réponse correcte :* B — $(g \circ f)(x) = g(f(x)) = (x + 2)^{2}$.

**Question 2 :** Avec les mêmes fonctions $f(x) = x + 2$ et $g(x) = x^{2}$, $(f \circ g)(x)$ vaut :  
A. $(x + 2)^{2}$  
B. $x^{2} + 2$  
C. $x^{2} + 4x + 4$  
D. $2x^{2}$  
*Réponse correcte :* B — $(f \circ g)(x) = f(x^{2}) = x^{2} + 2$.

**Question 3 :** L'ensemble de définition de $g \circ f$ est :  
A. $D_f \cap D_g$  
B. $\{x \in D_g \mid g(x) \in D_f\}$  
C. $\{x \in D_f \mid f(x) \in D_g\}$  
D. $D_f \cup D_g$  
*Réponse correcte :* C — Il faut que $x \in D_f$ et que son image $f(x)$ appartienne à $D_g$.

**Question 4 :** Si $f$ est décroissante sur $I$ et $g$ est décroissante sur $f(I)$, alors $g \circ f$ est :  
A. Décroissante sur $I$  
B. Constante sur $I$  
C. Croissante sur $I$  
D. Non monotone  
*Réponse correcte :* C — Deux fonctions de même sens de variation donnent une composée croissante.

**Question 5 :** Quel est le domaine de définition de $h(x) = \sqrt{x^{2} - 4}$ ?  
A. $[2 ; +\infty[$  
B. $]-\infty ; -2] \cup [2 ; +\infty[$  
C. $[-2 ; 2]$  
D. $\mathbb{R}$  
*Réponse correcte :* B — Il faut $x^{2} - 4 \ge 0$, soit $|x| \ge 2$.

**Question 6 :** La fonction $h(x) = \dfrac{1}{x - 1}$ sur $]1 ; +\infty[$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Négative  
*Réponse correcte :* B — $x \mapsto x - 1$ est croissante sur $]1 ; +\infty[$ à valeurs dans $]0 ; +\infty[$, et $X \mapsto \dfrac{1}{X}$ est décroissante sur $]0 ; +\infty[$.

**Question 7 :** Si $f(x) = \sin x$ et $g(x) = 3x$, que vaut $(f \circ g)\left(\dfrac{\pi}{6}\right)$ ?  
A. $\dfrac{\sqrt{3}}{2}$  
B. $\dfrac{3}{2}$  
C. $1$  
D. $0$  
*Réponse correcte :* C — $(f \circ g)\left(\dfrac{\pi}{6}\right) = \sin\left(3 \times \dfrac{\pi}{6}\right) = \sin\left(\dfrac{\pi}{2}\right) = 1$.

**Question 8 :** La décomposition de $k(x) = (3x - 5)^{3}$ sous la forme $v \circ u$ correspond à :  
A. $u(x) = x^{3}$ et $v(x) = 3x - 5$  
B. $u(x) = 3x - 5$ et $v(x) = x^{3}$  
C. $u(x) = 3x$ et $v(x) = x^{3} - 5$  
D. $u(x) = x - 5$ et $v(x) = 3x^{3}$  
*Réponse correcte :* B — On applique d'abord $u(x) = 3x - 5$, puis on élève au cube avec $v$.
