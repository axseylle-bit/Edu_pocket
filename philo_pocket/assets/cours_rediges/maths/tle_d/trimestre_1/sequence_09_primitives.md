# SÉQUENCE 9 : PRIMITIVES (FONCTIONS USUELLES ET OPÉRATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Connaître le théorème d'existence des primitives** (toute fonction continue sur un intervalle $I$ admet des primitives sur $I$).
2. **Calculer des primitives** de fonctions usuelles (polynômes, puissances, fractions, radicaux, fonctions trigonométriques $\sin, \cos, \dfrac{1}{\cos^{2}}$) et de formes composées ($u' u^\alpha$, $\dfrac{u'}{\sqrt{u}}$, $u'(g' \circ u)$).
3. **Déterminer l'unique primitive** vérifiant une condition initiale $F(x_0) = y_0$.

---

## I. Activité préparatoire
Soit $f(x) = \cos(2x) + \dfrac{1}{\sqrt{x}}$ sur $]0 ; +\infty[$.
1. Trouver une fonction dont la dérivée est $\cos(2x)$.
2. En déduire une primitive $F$ de $f$ sur $]0 ; +\infty[$ vérifiant $F(1) = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Existence et unicité à une constante près
- Toute fonction **continue** sur un intervalle $I$ admet des primitives sur $I$.
- Si $F$ est une primitive de $f$ sur $I$, toutes les primitives de $f$ sur $I$ sont de la forme $F + C$ ($C \in \mathbb{R}$).
- Il existe une **unique** primitive $F$ de $f$ sur $I$ vérifiant $F(x_0) = y_0$.

### B. Tableau des primitives (avec $C \in \mathbb{R}$)

| Fonction | Primitive | Remarque / Forme composée |
| :--- | :--- | :--- |
| $x^n$ ($n \in \mathbb{Z} \setminus \{-1\}$) | $\dfrac{x^{n+1}}{n + 1} + C$ | $u' u^n \longrightarrow \dfrac{u^{n+1}}{n + 1} + C$ |
| $\dfrac{1}{\sqrt{x}}$ | $2\sqrt{x} + C$ | $\dfrac{u'}{\sqrt{u}} \longrightarrow 2\sqrt{u} + C$ |
| $\cos(x)$ | $\sin(x) + C$ | $u'\cos(u) \longrightarrow \sin(u) + C$ |
| $\sin(x)$ | $-\cos(x) + C$ | $u'\sin(u) \longrightarrow -\cos(u) + C$ |
| $\dfrac{1}{\cos^{2}(x)} = 1 + \tan^{2}(x)$ | $\tan(x) + C$ | $\dfrac{u'}{\cos^{2}(u)} \longrightarrow \tan(u) + C$ |

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs de primitives variées
Déterminer une primitive de :
1. $f(x) = \dfrac{x}{\sqrt{x^{2} + 3}}$ sur $\mathbb{R}$.
2. $g(x) = \sin(3x - 1)$ sur $\mathbb{R}$.
3. $h(x) = \dfrac{x}{(x^{2} + 1)^{3}}$ sur $\mathbb{R}$.

**Corrigé :**
1. On pose $u(x) = x^{2} + 3 > 0$, $u'(x) = 2x$, donc $f(x) = \dfrac{1}{2} \cdot \dfrac{u'(x)}{\sqrt{u(x)}} \Rightarrow F(x) = \sqrt{x^{2} + 3}$.
2. $G(x) = -\dfrac{1}{3}\cos(3x - 1)$.
3. $h(x) = \dfrac{1}{2} \cdot 2x\,(x^{2} + 1)^{-3} \Rightarrow H(x) = \dfrac{1}{2} \cdot \dfrac{(x^{2} + 1)^{-2}}{-2} = -\dfrac{1}{4(x^{2} + 1)^{2}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une primitive de $f(x) = \cos(4x)$ sur $\mathbb{R}$ est :  
A. $4\sin(4x)$  
B. $\dfrac{1}{4}\sin(4x)$  
C. $-\dfrac{1}{4}\sin(4x)$  
D. $\sin(4x)$  
*Réponse correcte :* B — *Explication :* $\left(\dfrac{1}{4}\sin(4x)\right)' = \dfrac{1}{4} \times 4\cos(4x) = \cos(4x)$.

**Question 2 :** Une primitive de $\dfrac{u'}{2\sqrt{u}}$ est :  
A. $\sqrt{u}$  
B. $2\sqrt{u}$  
C. $\dfrac{1}{\sqrt{u}}$  
D. $u\sqrt{u}$  
*Réponse correcte :* A — *Explication :* $(\sqrt{u})' = \dfrac{u'}{2\sqrt{u}}$.
