# SÉQUENCE 29 : DÉRIVÉES (PARTIE C : OPÉRATIONS ET FORMULES DE DÉRIVATION)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Dériver une somme, un produit** $u \cdot v$ et un multiple $k \cdot u$.
2. **Dériver un inverse $\dfrac{1}{v}$ et un quotient $\dfrac{u}{v}$**.
3. **Dériver une fonction composée** de la forme $u(ax + b)$, $u^{n}$, $\sqrt{u}$.

---

## I. Activité préparatoire
Soient $u(x) = x^{2}$ et $v(x) = x^{3}$.
1. Calculer $(u \cdot v)(x) = x^{5}$, puis sa dérivée $(u \cdot v)'(x) = 5x^{4}$.
2. Comparer ce résultat avec $u'(x) \cdot v'(x) = 2x \cdot 3x^{2} = 6x^{3}$. La dérivée d'un produit est-elle le produit des dérivées ?
3. Vérifier que $u'(x)v(x) + u(x)v'(x)$ redonne bien $5x^{4}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Opérations algébriques sur les fonctions dérivables
Soient $u$ et $v$ deux fonctions dérivables sur un intervalle $I$ et $k \in \mathbb{R}$ :
- **Somme :** $(u + v)' = u' + v'$
- **Produit par un réel :** $(ku)' = ku'$
- **Produit :** $(uv)' = u'v + uv'$
- **Inverse** (si $v(x) \neq 0$ sur $I$) : $\left(\dfrac{1}{v}\right)' = -\dfrac{v'}{v^{2}}$
- **Quotient** (si $v(x) \neq 0$ sur $I$) : $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^{2}}$

### 2. Dérivées de fonctions composées usuelles
- **Composée affine :** $[u(ax + b)]' = a \cdot u'(ax + b)$.  
  *Exemples :* $[\sin(ax + b)]' = a\cos(ax + b)$ ; $[\cos(ax + b)]' = -a\sin(ax + b)$.
- **Puissance :** $(u^{n})' = n u' u^{n - 1}$ (pour $n \in \mathbb{N}^{*}$).
- **Racine carrée** (si $u(x) > 0$) : $(\sqrt{u})' = \dfrac{u'}{2\sqrt{u}}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer la dérivée de $f(x) = (2x + 1)\sqrt{x}$ sur $]0 ; +\infty[$.  
**Corrigé :** On pose $u(x) = 2x + 1$ ($u'(x) = 2$) et $v(x) = \sqrt{x}$ ($v'(x) = \dfrac{1}{2\sqrt{x}}$).
$$f'(x) = 2\sqrt{x} + (2x + 1)\dfrac{1}{2\sqrt{x}} = \dfrac{4x + 2x + 1}{2\sqrt{x}} = \dfrac{6x + 1}{2\sqrt{x}}$$

**Exercice 2 :** Calculer la dérivée de $g(x) = \dfrac{3x - 1}{x + 2}$ sur $\mathbb{R} \setminus \{-2\}$.  
**Corrigé :** $u(x) = 3x - 1$ ($u' = 3$) et $v(x) = x + 2$ ($v' = 1$).
$$g'(x) = \dfrac{3(x + 2) - (3x - 1)(1)}{(x + 2)^{2}} = \dfrac{3x + 6 - 3x + 1}{(x + 2)^{2}} = \dfrac{7}{(x + 2)^{2}}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée du produit $uv$ est :  
A. $u'v'$  
B. $u'v - uv'$  
C. $u'v + uv'$  
D. $\dfrac{u'}{v'}$  
*Réponse correcte :* C — Formule du produit : $(uv)' = u'v + uv'$.

**Question 2 :** La dérivée du quotient $\dfrac{u}{v}$ ($v \neq 0$) est :  
A. $\dfrac{u'v + uv'}{v^{2}}$  
B. $\dfrac{u'v - uv'}{v^{2}}$  
C. $\dfrac{u'}{v'}$  
D. $\dfrac{uv' - u'v}{v^{2}}$  
*Réponse correcte :* B — Attention à l'ordre au numérateur : $u'v - uv'$.

**Question 3 :** La dérivée de $f(x) = 4x^{3} - 5x^{2} + 2x - 7$ est :  
A. $12x^{2} - 10x + 2$  
B. $4x^{2} - 5x + 2$  
C. $12x^{2} - 5x + 2$  
D. $12x^{3} - 10x^{2} + 2$  
*Réponse correcte :* A — On dérive terme à terme.

**Question 4 :** La dérivée de $f(x) = (3x - 2)^{4}$ est :  
A. $4(3x - 2)^{3}$  
B. $12(3x - 2)^{3}$  
C. $3(3x - 2)^{3}$  
D. $4 \times 3^{3}$  
*Réponse correcte :* B — $(u^{4})' = 4u'u^{3}$ avec $u' = 3$, donc $12(3x - 2)^{3}$.

**Question 5 :** La dérivée de $f(x) = \sin(3x + 1)$ est :  
A. $\cos(3x + 1)$  
B. $3\cos(3x + 1)$  
C. $-3\cos(3x + 1)$  
D. $3\sin(3x + 1)$  
*Réponse correcte :* B — $[\sin(ax + b)]' = a\cos(ax + b)$.

**Question 6 :** La dérivée de $f(x) = \sqrt{x^{2} + 1}$ sur $\mathbb{R}$ est :  
A. $\dfrac{1}{2\sqrt{x^{2} + 1}}$  
B. $\dfrac{x}{\sqrt{x^{2} + 1}}$  
C. $\dfrac{2x}{\sqrt{x^{2} + 1}}$  
D. $\dfrac{1}{2\sqrt{2x}}$  
*Réponse correcte :* B — $\dfrac{u'}{2\sqrt{u}} = \dfrac{2x}{2\sqrt{x^{2} + 1}} = \dfrac{x}{\sqrt{x^{2} + 1}}$.

**Question 7 :** La dérivée de $f(x) = \dfrac{1}{2x + 5}$ est :  
A. $-\dfrac{1}{(2x + 5)^{2}}$  
B. $-\dfrac{2}{(2x + 5)^{2}}$  
C. $\dfrac{2}{(2x + 5)^{2}}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — $\left(\dfrac{1}{v}\right)' = -\dfrac{v'}{v^{2}}$ avec $v' = 2$.

**Question 8 :** La dérivée de $f(x) = \dfrac{x}{x + 1}$ sur $]-1 ; +\infty[$ est :  
A. $\dfrac{1}{(x + 1)^{2}}$  
B. $\dfrac{2x + 1}{(x + 1)^{2}}$  
C. $-\dfrac{1}{(x + 1)^{2}}$  
D. $1$  
*Réponse correcte :* A — $\dfrac{1(x + 1) - x(1)}{(x + 1)^{2}} = \dfrac{1}{(x + 1)^{2}}$.
