# SÉQUENCE 51 : CALCUL INTÉGRAL (PARTIE B : LONGUEUR D'ARC, VALEUR MOYENNE, INÉGALITÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer la longueur d'un arc de courbe** ($L = \displaystyle\int_{a}^{b} \sqrt{1 + [f'(x)]^{2}}\,dx$ ou paramétrée).
2. **Encadrer une intégrale** (inégalité de la moyenne, IAF) et calculer la **valeur moyenne** $\mu = \dfrac{1}{b - a}\displaystyle\int_{a}^{b} f(x)\,dx$.

---

## I. Activité préparatoire
Calculer la longueur de l'arc de la courbe paramétrée $x(t) = R\cos(t)$, $y(t) = R\sin(t)$ pour $t \in [0 ; 2\pi]$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Longueur d'un arc :**
  - Cartésienne $y = f(x)$ ($\mathcal{C}^1$ sur $[a ; b]$) : $L = \displaystyle\int_{a}^{b} \sqrt{1 + [f'(x)]^{2}}\,dx$.
  - Paramétrée $t \mapsto (x(t) ; y(t))$ ($\mathcal{C}^1$ sur $[t_1 ; t_2]$) : $L = \displaystyle\int_{t_1}^{t_2} \sqrt{[x'(t)]^{2} + [y'(t)]^{2}}\,dt$.
- **Valeur moyenne :** $\mu = \dfrac{1}{b - a}\displaystyle\int_{a}^{b} f(x)\,dx$.
- **Inégalité de la moyenne :** Si $\forall x \in [a ; b],\; m \le f(x) \le M$, alors $m(b - a) \le \displaystyle\int_{a}^{b} f(x)\,dx \le M(b - a)$ (et si $|f| \le M$, $\left|\displaystyle\int_{a}^{b} f(x)\,dx\right| \le M|b - a|$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Longueur d'une chaînette
Calculer la longueur $L$ de l'arc de courbe $y = \dfrac{e^x + e^{-x}}{2}$ pour $x \in [0 ; \ln 2]$.

**Corrigé :**
$f'(x) = \dfrac{e^x - e^{-x}}{2}$, donc :
$$1 + [f'(x)]^{2} = 1 + \dfrac{e^{2x} - 2 + e^{-2x}}{4} = \dfrac{e^{2x} + 2 + e^{-2x}}{4} = \left(\dfrac{e^x + e^{-x}}{2}\right)^{2}$$
Comme $\dfrac{e^x + e^{-x}}{2} > 0$, $\sqrt{1 + [f'(x)]^{2}} = \dfrac{e^x + e^{-x}}{2}$, d'où :
$$L = \int_{0}^{\ln 2} \dfrac{e^x + e^{-x}}{2}\,dx = \left[\dfrac{e^x - e^{-x}}{2}\right]_{0}^{\ln 2} = \dfrac{2 - \dfrac{1}{2}}{2} - 0 = \dfrac{3}{4}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La valeur moyenne de $f(x) = \sin(x)$ sur $[0 ; \pi]$ est :  
A. $0$  
B. $\dfrac{2}{\pi}$  
C. $\dfrac{1}{\pi}$  
D. $2$  
*Réponse correcte :* B — *Explication :* $\dfrac{1}{\pi}\Big[-\cos(x)\Big]_{0}^{\pi} = \dfrac{1 - (-1)}{\pi} = \dfrac{2}{\pi}$.

**Question 2 :** La longueur de la courbe $y = 3x + 1$ pour $x \in [0 ; 2]$ vaut :  
A. $2\sqrt{10}$  
B. $\sqrt{10}$  
C. $6$  
D. $2\sqrt{3}$  
*Réponse correcte :* A — *Explication :* $\displaystyle\int_{0}^{2} \sqrt{1 + 3^{2}}\,dx = 2\sqrt{10}$.
