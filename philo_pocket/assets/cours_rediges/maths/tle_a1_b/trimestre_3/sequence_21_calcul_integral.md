# SÉQUENCE 21 : CALCUL INTÉGRAL (INTÉGRALE, CALCUL D'AIRE, INTÉGRATION PAR PARTIES)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Calculer une intégrale définie** $\displaystyle\int_{a}^{b} f(x)\,dx = F(b) - F(a)$ à l'aide d'une primitive $F$ de $f$.
2. **Appliquer les propriétés de l'intégrale** (linéarité, relation de Chasles, positivité, valeur moyenne).
3. **Calculer l'aire d'un domaine plan** délimité par une courbe (ou entre deux courbes) en unités d'aire (u.a.) et réaliser une **intégration par parties**.

---

## I. Activité préparatoire
Soit $f(x) = 2x$ sur $[1 ; 3]$.
1. Trouver une primitive $F$ de $f$ et calculer $F(3) - F(1)$.
2. Tracer la droite $y = 2x$ sur $[1 ; 3]$ et vérifier que l'aire du trapèze sous la droite vaut aussi $F(3) - F(1)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et propriétés de l'intégrale
Soit $f$ une fonction continue sur un intervalle $I$ et $F$ une primitive quelconque de $f$ sur $I$. Pour tous réels $a, b \in I$ :
$$\int_{a}^{b} f(x)\,dx = \Big[F(x)\Big]_{a}^{b} = F(b) - F(a)$$
- **Propriétés :**
  - $\displaystyle\int_{a}^{a} f(x)\,dx = 0$ et $\displaystyle\int_{b}^{a} f(x)\,dx = -\displaystyle\int_{a}^{b} f(x)\,dx$.
  - **Linéarité :** $\displaystyle\int_{a}^{b} (\alpha f(x) + \beta g(x))\,dx = \alpha \displaystyle\int_{a}^{b} f(x)\,dx + \beta \displaystyle\int_{a}^{b} g(x)\,dx$.
  - **Relation de Chasles :** $\displaystyle\int_{a}^{c} f(x)\,dx + \displaystyle\int_{c}^{b} f(x)\,dx = \displaystyle\int_{a}^{b} f(x)\,dx$.
  - **Positivité :** Si $a \le b$ et $f \ge 0$ sur $[a ; b]$, alors $\displaystyle\int_{a}^{b} f(x)\,dx \ge 0$.
  - **Valeur moyenne** sur $[a ; b]$ ($a < b$) : $\mu = \dfrac{1}{b - a}\displaystyle\int_{a}^{b} f(x)\,dx$.

### B. Calcul d'aire et Intégration par parties (IPP)
- **Aire géométrique :**
  - Si $f \ge 0$ sur $[a ; b]$, l'aire du domaine compris entre $\mathcal{C}_f$, l'axe $(Ox)$ et les droites $x = a$, $x = b$ est $\mathcal{A} = \displaystyle\int_{a}^{b} f(x)\,dx$ (en unités d'aire, $1\text{ u.a.} = \|\vec{i}\| \times \|\vec{j}\|$).
  - Si $f(x) \ge g(x)$ sur $[a ; b]$, l'aire comprise entre $\mathcal{C}_f$ et $\mathcal{C}_g$ vaut $\mathcal{A} = \displaystyle\int_{a}^{b} (f(x) - g(x))\,dx$ (en u.a.).
- **Intégration par parties (IPP) :** Si $u$ et $v$ sont dérivables à dérivées continues sur $[a ; b]$ :
  $$\int_{a}^{b} u(x)\,v'(x)\,dx = \Big[u(x)\,v(x)\Big]_{a}^{b} - \int_{a}^{b} u'(x)\,v(x)\,dx$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs d'intégrales et aire
1. Calculer $I = \displaystyle\int_{1}^{e} \dfrac{2}{x}\,dx$ et $J = \displaystyle\int_{0}^{1} (3x^{2} + e^x)\,dx$.
2. Calculer par intégration par parties $K = \displaystyle\int_{0}^{1} x\,e^x\,dx$.

**Corrigé :**
1. $I = \Big[2\,\ln x\Big]_{1}^{e} = 2\,\ln(e) - 2\,\ln(1) = 2(1) - 0 = 2$.
   $J = \Big[x^{3} + e^x\Big]_{0}^{1} = (1 + e) - (0 + 1) = e$.
2. On pose $u(x) = x \Rightarrow u'(x) = 1$ et $v'(x) = e^x \Rightarrow v(x) = e^x$ :
   $$K = \Big[x\,e^x\Big]_{0}^{1} - \int_{0}^{1} 1 \cdot e^x\,dx = (e - 0) - \Big[e^x\Big]_{0}^{1} = e - (e - 1) = 1$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\displaystyle\int_{0}^{2} (2x + 1)\,dx$ ?  
A. $4$  
B. $5$  
C. $6$  
D. $2$  
*Réponse correcte :* C — *Explication :* $\Big[x^{2} + x\Big]_{0}^{2} = (4 + 2) - 0 = 6$.

**Question 2 :** Si $f(x) \le 0$ sur $[1 ; 4]$, l'aire entre $\mathcal{C}_f$ et l'axe des abscisses sur $[1 ; 4]$ vaut (en u.a.) :  
A. $\displaystyle\int_{1}^{4} f(x)\,dx$  
B. $-\displaystyle\int_{1}^{4} f(x)\,dx$  
C. $0$  
D. $\Big[f(x)\Big]_{1}^{4}$  
*Réponse correcte :* B — *Explication :* Une aire est toujours positive, donc on prend l'opposé lorsque $f \le 0$.
