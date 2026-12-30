# SÉQUENCE 21 : DÉRIVATION (PARTIE C : DÉRIVÉES USUELLES ET OPÉRATIONS)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître les dérivées des fonctions usuelles** (constante, affine, $x^{2}$, $x^{3}$, $x^{n}$ pour $n \in \mathbb{Z}$, $\dfrac{1}{x}$, $\sqrt{x}$).
2. **Appliquer les formules d'opérations** sur les dérivées (somme, produit $uv$, inverse $\dfrac{1}{v}$, quotient $\dfrac{u}{v}$).
3. **Dériver une fonction composée** du type $x \mapsto f(ax + b)$.

---

## I. Activité préparatoire
On souhaite calculer la dérivée de $f(x) = 3x^{2} - 5x + 4$.
1. Rappeler la dérivée de $x^{2}$, celle de $x$ et celle d'une constante.
2. En appliquant la linéarité, proposer l'expression de $f'(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Dérivées des fonctions de référence

| Fonction $f(x)$ | Domaine de dérivabilité | Dérivée $f'(x)$ |
| :--- | :--- | :--- |
| $k$ (constante) | $\mathbb{R}$ | $0$ |
| $ax + b$ | $\mathbb{R}$ | $a$ |
| $x^{2}$ | $\mathbb{R}$ | $2x$ |
| $x^{3}$ | $\mathbb{R}$ | $3x^{2}$ |
| $x^{n}$ ($n \in \mathbb{Z}^{*}$) | $\mathbb{R}$ (si $n > 0$) ou $\mathbb{R}^{*}$ (si $n < 0$) | $n x^{n - 1}$ |
| $\dfrac{1}{x}$ | $\mathbb{R}^{*}$ | $-\dfrac{1}{x^{2}}$ |
| $\sqrt{x}$ | $]0 ; +\infty[$ | $\dfrac{1}{2\sqrt{x}}$ |

### 2. Opérations sur les fonctions dérivables
Soient $u$ et $v$ deux fonctions dérivables sur $I$ et $k \in \mathbb{R}$ :
- $(u + v)' = u' + v'$ et $(ku)' = ku'$
- $(u \cdot v)' = u'v + uv'$
- $\left(\dfrac{1}{v}\right)' = -\dfrac{v'}{v^{2}}$ et $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^{2}}$ (pour $v(x) \neq 0$)
- **Composée affine :** $[f(ax + b)]' = a \cdot f'(ax + b)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dériver $f(x) = 2x^{3} - 4x^{2} + 7x - 9$ et $g(x) = \dfrac{2x + 3}{x - 1}$ sur $\mathbb{R} \setminus \{1\}$.  
**Corrigé :**  
- $f'(x) = 2(3x^{2}) - 4(2x) + 7 - 0 = 6x^{2} - 8x + 7$.  
- Pour $g$ : $u(x) = 2x + 3$ ($u' = 2$) et $v(x) = x - 1$ ($v' = 1$).  
  $$g'(x) = \dfrac{2(x - 1) - (2x + 3)(1)}{(x - 1)^{2}} = \dfrac{2x - 2 - 2x - 3}{(x - 1)^{2}} = \dfrac{-5}{(x - 1)^{2}}$$

**Exercice 2 :** Dériver $h(x) = \sqrt{4x + 1}$ sur $\left]-\dfrac{1}{4} ; +\infty\right[$.  
**Corrigé :** Avec $f(X) = \sqrt{X}$ ($f'(X) = \dfrac{1}{2\sqrt{X}}$) et $a = 4$ :  
$h'(x) = 4 \times \dfrac{1}{2\sqrt{4x + 1}} = \dfrac{2}{\sqrt{4x + 1}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = 5x^{3} - 2x + 8$ est :  
A. $15x^{2} - 2$  
B. $5x^{2} - 2$  
C. $15x^{2} - 2x + 8$  
D. $15x^{3} - 2$  
*Réponse correcte :* A — $(5x^{3})' = 15x^{2}$, $(-2x)' = -2$, $(8)' = 0$.

**Question 2 :** La dérivée de $f(x) = \dfrac{1}{x}$ sur $]0 ; +\infty[$ est :  
A. $\dfrac{1}{x^{2}}$  
B. $-\dfrac{1}{x^{2}}$  
C. $x^{-2}$  
D. $-\dfrac{2}{x^{3}}$  
*Réponse correcte :* B — Formule usuelle : $-\dfrac{1}{x^{2}}$.

**Question 3 :** La dérivée de $f(x) = \sqrt{x}$ sur $]0 ; +\infty[$ est :  
A. $\dfrac{1}{\sqrt{x}}$  
B. $\dfrac{1}{2\sqrt{x}}$  
C. $2\sqrt{x}$  
D. $-\dfrac{1}{2\sqrt{x}}$  
*Réponse correcte :* B — Formule usuelle : $\dfrac{1}{2\sqrt{x}}$.

**Question 4 :** La dérivée du produit $uv$ est :  
A. $u'v'$  
B. $u'v + uv'$  
C. $u'v - uv'$  
D. $\dfrac{u'}{v'}$  
*Réponse correcte :* B — $(uv)' = u'v + uv'$.

**Question 5 :** La dérivée du quotient $\dfrac{u}{v}$ ($v \neq 0$) est :  
A. $\dfrac{u'v + uv'}{v^{2}}$  
B. $\dfrac{u'v - uv'}{v^{2}}$  
C. $\dfrac{uv' - u'v}{v^{2}}$  
D. $\dfrac{u'}{v'}$  
*Réponse correcte :* B — $\dfrac{u'v - uv'}{v^{2}}$.

**Question 6 :** La dérivée de $f(x) = (2x - 3)^{2}$ est :  
A. $2(2x - 3)$  
B. $4(2x - 3)$  
C. $(2x - 3)$  
D. $4x - 3$  
*Réponse correcte :* B — $[f(ax + b)]' = a f'(ax + b) = 2 \times 2(2x - 3) = 4(2x - 3)$.

**Question 7 :** La dérivée de $f(x) = x^{-3}$ sur $\mathbb{R}^{*}$ est :  
A. $-3x^{-2}$  
B. $-3x^{-4}$  
C. $3x^{-4}$  
D. $-\dfrac{1}{3x^{2}}$  
*Réponse correcte :* B — $n x^{n - 1} = -3 x^{-3 - 1} = -3x^{-4}$.

**Question 8 :** La dérivée de $f(x) = \dfrac{1}{3x + 2}$ est :  
A. $-\dfrac{1}{(3x + 2)^{2}}$  
B. $-\dfrac{3}{(3x + 2)^{2}}$  
C. $\dfrac{3}{(3x + 2)^{2}}$  
D. $\dfrac{1}{3}$  
*Réponse correcte :* B — $-\dfrac{v'}{v^{2}}$ avec $v' = 3$.
