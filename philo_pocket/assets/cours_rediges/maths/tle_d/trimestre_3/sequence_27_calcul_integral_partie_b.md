# SÉQUENCE 27 : CALCUL INTÉGRAL (PARTIE B : INÉGALITÉ DE LA MOYENNE, VOLUMES, LONGUEUR D'ARC)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Encadrer une intégrale** grâce à l'**inégalité de la moyenne** et calculer la **valeur moyenne** $\mu = \dfrac{1}{b - a}\displaystyle\int_{a}^{b} f(x)\,dx$.
2. **Calculer des grandeurs géométriques et physiques par intégration** : **volume d'un solide de révolution**, **longueur d'un arc de courbe**, **moment et centre d'inertie**.

---

## I. Activité préparatoire
On fait tourner autour de l'axe $(Ox)$ la portion de parabole $y = \sqrt{x}$ pour $x \in [0 ; 4]$.
1. Chaque tranche d'abscisse $x$ est un disque de rayon $f(x) = \sqrt{x}$ et d'aire $S(x) = \pi [f(x)]^{2}$.
2. Calculer le volume du paraboloïde par $V = \displaystyle\int_{0}^{4} \pi [f(x)]^{2}\,dx$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Valeur moyenne et Inégalité de la moyenne
Soit $f$ une fonction continue sur $[a ; b]$ ($a < b$) :
- **Valeur moyenne :** $\mu = \dfrac{1}{b - a}\displaystyle\int_{a}^{b} f(x)\,dx$.
- **Inégalité de la moyenne :**
  - Si pour tout $x \in [a ; b]$, $m \le f(x) \le M$, alors :
    $$m(b - a) \le \int_{a}^{b} f(x)\,dx \le M(b - a)$$
  - Si $|f(x)| \le M$ sur $[a ; b]$, alors $\left|\displaystyle\int_{a}^{b} f(x)\,dx\right| \le M|b - a|$.

### B. Applications géométriques et physiques
- **Volume d'un solide de révolution** engendré par la rotation de $\mathcal{C}_f$ ($a \le x \le b$) autour de $(Ox)$ :
  $$V = \pi \int_{a}^{b} [f(x)]^{2}\,dx \qquad (\text{en unités de volume})$$
  *(Plus généralement, si $S(z)$ est l'aire de la section par le plan de cote $z$, $V = \displaystyle\int_{z_1}^{z_2} S(z)\,dz$.)*
- **Longueur d'un arc de courbe** $y = f(x)$ ($\mathcal{C}^1$ sur $[a ; b]$) : $L = \displaystyle\int_{a}^{b} \sqrt{1 + [f'(x)]^{2}}\,dx$ (et pour une courbe paramétrée : $\displaystyle\int_{t_1}^{t_2} \sqrt{[x'(t)]^{2} + [y'(t)]^{2}}\,dt$).
- **Centre d'inertie $G(x_G ; y_G)$ d'une plaque homogène** sous $\mathcal{C}_f$ ($f \ge 0$ sur $[a ; b]$, d'aire $\mathcal{A} = \int_a^b f(x)\,dx$) :
  $$x_G = \dfrac{1}{\mathcal{A}}\int_{a}^{b} x\,f(x)\,dx, \qquad y_G = \dfrac{1}{2\mathcal{A}}\int_{a}^{b} [f(x)]^{2}\,dx$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Encadrement et volume d'une sphère
1. Encadrer $I = \displaystyle\int_{0}^{1} \dfrac{1}{1 + x^{2}}\,dx$ à l'aide de l'inégalité de la moyenne.
2. Retrouver le volume d'une boule de rayon $R$ par rotation du demi-cercle $y = \sqrt{R^{2} - x^{2}}$ ($-R \le x \le R$) autour de $(Ox)$.

**Corrigé :**
1. Pour $x \in [0 ; 1]$, $1 \le 1 + x^{2} \le 2 \Rightarrow \dfrac{1}{2} \le \dfrac{1}{1 + x^{2}} \le 1$.
   Par l'inégalité de la moyenne sur $[0 ; 1]$ (longueur $1$) : $\dfrac{1}{2} \le I \le 1$.
2. $V = \pi \displaystyle\int_{-R}^{R} \left(\sqrt{R^{2} - x^{2}}\right)^{2} dx = 2\pi \int_{0}^{R} (R^{2} - x^{2})\,dx = 2\pi \left[R^{2}x - \dfrac{x^{3}}{3}\right]_{0}^{R} = 2\pi\left(R^{3} - \dfrac{R^{3}}{3}\right) = \dfrac{4}{3}\pi R^{3}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La valeur moyenne de $f(x) = x^{2}$ sur $[0 ; 3]$ est :  
A. $9$  
B. $3$  
C. $6$  
D. $27$  
*Réponse correcte :* B — *Explication :* $\mu = \dfrac{1}{3 - 0}\displaystyle\int_{0}^{3} x^{2}\,dx = \dfrac{1}{3}\left[\dfrac{x^{3}}{3}\right]_{0}^{3} = \dfrac{9}{3} = 3$.

**Question 2 :** Si $2 \le f(x) \le 5$ sur $[1 ; 4]$, alors $\displaystyle\int_{1}^{4} f(x)\,dx$ est compris entre :  
A. $2$ et $5$  
B. $6$ et $15$  
C. $3$ et $12$  
D. $8$ et $20$  
*Réponse correcte :* B — *Explication :* $2(4 - 1) \le I \le 5(4 - 1)$, soit $6 \le I \le 15$.
