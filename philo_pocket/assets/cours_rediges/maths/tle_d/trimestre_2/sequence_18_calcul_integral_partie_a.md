# SÉQUENCE 18 : CALCUL INTÉGRAL (PARTIE A : PROPRIÉTÉS, CHANGEMENT AFFINE, IPP)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer une intégrale** $\displaystyle\int_{a}^{b} f(x)\,dx = F(b) - F(a)$ et interpréter géométriquement l'intégrale en termes d'aire algébrique.
2. **Appliquer les propriétés de l'intégrale** (relation de Chasles, linéarité, positivité, parité/périodicité).
3. **Maîtriser les techniques d'intégration** : reconnaissance de formes composées, **changement de variable affine** ($u = ax + b$) et **intégration par parties (IPP)**.

---

## I. Activité préparatoire
Soit $I = \displaystyle\int_{0}^{1} x\,e^{2x}\,dx$.
1. En posant $u(x) = x$ et $v'(x) = e^{2x}$, exprimer $u'(x)$ et une primitive $v(x)$ de $v'(x)$.
2. Appliquer la formule $\int_{a}^{b} u v' = [uv]_{a}^{b} - \int_{a}^{b} u'v$ pour calculer $I$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et propriétés
Soit $f$ continue sur $I$, $F$ une primitive de $f$ sur $I$, et $a, b \in I$ :
$$\int_{a}^{b} f(x)\,dx = \Big[F(x)\Big]_{a}^{b} = F(b) - F(a)$$
- **Linéarité :** $\displaystyle\int_{a}^{b} (\alpha f + \beta g) = \alpha\int_{a}^{b} f + \beta\int_{a}^{b} g$.
- **Relation de Chasles :** $\displaystyle\int_{a}^{c} f + \int_{c}^{b} f = \int_{a}^{b} f$.
- **Positivité :** Si $a \le b$ et $f \ge 0$ sur $[a ; b]$, alors $\displaystyle\int_{a}^{b} f(x)\,dx \ge 0$.
- **Parité :** Si $f$ est paire, $\displaystyle\int_{-a}^{a} f = 2\int_{0}^{a} f$ ; si $f$ est impaire, $\displaystyle\int_{-a}^{a} f = 0$.

### B. Techniques de calcul
1. **Intégration par parties (IPP) :** Pour $u, v$ de classe $\mathcal{C}^1$ sur $[a ; b]$ :
   $$\int_{a}^{b} u(x)\,v'(x)\,dx = \Big[u(x)\,v(x)\Big]_{a}^{b} - \int_{a}^{b} u'(x)\,v(x)\,dx$$
2. **Changement de variable affine ($t = ax + b$, $a \neq 0$) :**
   $dt = a\,dx \Leftrightarrow dx = \dfrac{dt}{a}$, et les bornes $x_1, x_2$ deviennent $t_1 = ax_1 + b$ et $t_2 = ax_2 + b$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : IPP et changement de variable affine
1. Calculer $I = \displaystyle\int_{1}^{e} \ln(x)\,dx$ par intégration par parties.
2. Calculer $J = \displaystyle\int_{0}^{1} \dfrac{x}{\sqrt{2x + 1}}\,dx$ en posant $t = 2x + 1$.

**Corrigé :**
1. On écrit $\ln(x) = 1 \cdot \ln(x)$, avec $u(x) = \ln(x) \Rightarrow u'(x) = \dfrac{1}{x}$ et $v'(x) = 1 \Rightarrow v(x) = x$ :
   $$I = \Big[x\,\ln(x)\Big]_{1}^{e} - \int_{1}^{e} x \cdot \dfrac{1}{x}\,dx = (e\,\ln e - 1\,\ln 1) - \int_{1}^{e} 1\,dx = e - (e - 1) = 1$$
2. On pose $t = 2x + 1$, donc $x = \dfrac{t - 1}{2}$ et $dx = \dfrac{dt}{2}$. Quand $x = 0$, $t = 1$ ; quand $x = 1$, $t = 3$ :
   $$J = \int_{1}^{3} \dfrac{(t - 1)/2}{\sqrt{t}} \cdot \dfrac{dt}{2} = \dfrac{1}{4}\int_{1}^{3} \left(t^{\dfrac{1}{2}} - t^{-\dfrac{1}{2}}\right)dt = \dfrac{1}{4}\left[\dfrac{2}{3}t\sqrt{t} - 2\sqrt{t}\right]_{1}^{3} = \dfrac{1}{4}\left((2\sqrt{3} - 2\sqrt{3}) - \left(\dfrac{2}{3} - 2\right)\right) = \dfrac{1}{3}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\displaystyle\int_{-\pi}^{\pi} \sin(x)\,dx$ ?  
A. $2$  
B. $-2$  
C. $0$  
D. $\pi$  
*Réponse correcte :* C — *Explication :* La fonction $\sin$ est impaire sur l'intervalle symétrique $[-\pi ; \pi]$.

**Question 2 :** L'intégrale $\displaystyle\int_{0}^{1} (3x^{2} + 2e^{x})\,dx$ vaut :  
A. $2e - 1$  
B. $2e + 1$  
C. $3 + 2e$  
D. $2e$  
*Réponse correcte :* A — *Explication :* $\Big[x^{3} + 2e^{x}\Big]_{0}^{1} = (1 + 2e) - (0 + 2) = 2e - 1$.
