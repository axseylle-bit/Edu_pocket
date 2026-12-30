# SÉQUENCE 10 : PRIMITIVES (DÉFINITION, CALCUL)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Définir une primitive $F$** d'une fonction $f$ sur un intervalle $I$ ($F' = f$) et comprendre que deux primitives diffèrent d'une constante.
2. **Déterminer l'ensemble des primitives** des fonctions usuelles et des formes composées $u'u^n$, $\dfrac{u'}{u^{2}}$, $\dfrac{u'}{2\sqrt{u}}$.
3. **Déterminer l'unique primitive $F$** vérifiant une condition initiale donnée $F(x_0) = y_0$.

---

## I. Activité préparatoire
On donne $f(x) = 3x^{2} + 2$.
1. Trouver une fonction $F_1$ telle que $F_1'(x) = f(x)$.
2. Vérifier que $F_2(x) = x^{3} + 2x + 7$ a aussi pour dérivée $f(x)$. Quelle relation relie $F_1$ et $F_2$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et propriété fondamentale
Soit $f$ une fonction définie sur un intervalle $I$.
- Une fonction $F$ dérivable sur $I$ est une **primitive de $f$ sur $I$** si, pour tout $x \in I$, $F'(x) = f(x)$.
- **Théorème :** Toute fonction continue sur $I$ admet des primitives sur $I$. Si $F_0$ est une primitive de $f$ sur $I$, alors **toutes** les primitives de $f$ sur $I$ sont de la forme $F(x) = F_0(x) + C$ ($C \in \mathbb{R}$).
- **Condition initiale :** Pour tout $x_0 \in I$ et $y_0 \in \mathbb{R}$, il existe une **unique** primitive $F$ de $f$ sur $I$ telle que $F(x_0) = y_0$.

### B. Tableau des primitives usuelles (à constante $C \in \mathbb{R}$ près)

| Fonction $f(x)$ | Primitive $F(x)$ | Intervalle de validité |
| :--- | :--- | :--- |
| $a$ (constante) | $ax + C$ | $\mathbb{R}$ |
| $x^n$ ($n \in \mathbb{N}$) | $\dfrac{x^{n+1}}{n + 1} + C$ | $\mathbb{R}$ |
| $\dfrac{1}{x^{2}}$ | $-\dfrac{1}{x} + C$ | $]-\infty ; 0[$ ou $]0 ; +\infty[$ |
| $\dfrac{1}{\sqrt{x}}$ | $2\sqrt{x} + C$ | $]0 ; +\infty[$ |
| $u'(x)\,[u(x)]^n$ ($n \in \mathbb{N}$) | $\dfrac{[u(x)]^{n+1}}{n + 1} + C$ | $I$ |
| $\dfrac{u'(x)}{[u(x)]^{2}}$ | $-\dfrac{1}{u(x)} + C$ | Là où $u(x) \neq 0$ |
| $\dfrac{u'(x)}{2\sqrt{u(x)}}$ | $\sqrt{u(x)} + C$ | Là où $u(x) > 0$ |

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Recherche de primitives
Déterminer une primitive $F$ de chacune des fonctions suivantes :
1. $f(x) = 4x^{3} - 6x + 5$ sur $\mathbb{R}$.
2. $g(x) = (2x + 1)(x^{2} + x - 3)^{4}$ sur $\mathbb{R}$.
3. $h(x) = \dfrac{3}{(3x - 2)^{2}}$ sur $\left]\dfrac{2}{3} ; +\infty\right[$.

**Corrigé :**
1. $F(x) = 4 \cdot \dfrac{x^{4}}{4} - 6 \cdot \dfrac{x^{2}}{2} + 5x = x^{4} - 3x^{2} + 5x$.
2. On pose $u(x) = x^{2} + x - 3$, donc $u'(x) = 2x + 1$. On reconnaît $u'u^{4}$, donc $G(x) = \dfrac{(x^{2} + x - 3)^{5}}{5}$.
3. Avec $u(x) = 3x - 2$, $u'(x) = 3$, donc $h(x) = \dfrac{u'(x)}{[u(x)]^{2}}$, d'où $H(x) = -\dfrac{1}{3x - 2}$.

### Exercice 2 : Primitive avec condition initiale
Déterminer la primitive $F$ de $f(x) = 6x^{2} - 4x + 1$ sur $\mathbb{R}$ vérifiant $F(1) = 5$.

**Corrigé :**
Les primitives sont $F(x) = 2x^{3} - 2x^{2} + x + C$.
$F(1) = 5 \Leftrightarrow 2(1) - 2(1) + 1 + C = 5 \Leftrightarrow 1 + C = 5 \Leftrightarrow C = 4$.
Donc $F(x) = 2x^{3} - 2x^{2} + x + 4$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une primitive de $f(x) = 5x^{4} + 3$ sur $\mathbb{R}$ est :  
A. $20x^{3}$  
B. $x^{5} + 3x$  
C. $5x^{5} + 3x$  
D. $\dfrac{x^{5}}{5} + 3$  
*Réponse correcte :* B — *Explication :* $(x^{5} + 3x)' = 5x^{4} + 3$.

**Question 2 :** La primitive $F$ de $f(x) = 2x$ telle que $F(3) = 10$ est :  
A. $x^{2}$  
B. $x^{2} + 10$  
C. $x^{2} + 1$  
D. $x^{2} - 1$  
*Réponse correcte :* C — *Explication :* $F(x) = x^{2} + C$ et $3^{2} + C = 10 \Rightarrow C = 1$.
