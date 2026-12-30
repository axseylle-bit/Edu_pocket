# SÉQUENCE 8 : ÉTUDE DE FONCTIONS (SYMÉTRIES, BRANCHES INFINIES, FONCTIONS USUELLES ET CIRCULAIRES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Réduire le domaine d'étude** d'une fonction grâce à la parité, la périodicité ($f(x + T) = f(x)$), un axe ou un centre de symétrie.
2. **Déterminer les asymptotes et branches infinies** (asymptote verticale, horizontale, oblique, branche parabolique de direction $(Ox)$ ou $(Oy)$).
3. **Étudier et tracer des fonctions** polynômes, rationnelles, irrationnelles et circulaires ($\sin, \cos, \tan$).

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{x^{2}}{x - 1}$ définie sur $\mathbb{R} \setminus \{1\}$.
1. Calculer $\lim\limits_{x \to +\infty} \dfrac{f(x)}{x}$, puis $\lim\limits_{x \to +\infty} [f(x) - x]$.
2. En déduire l'existence d'une asymptote oblique à $\mathcal{C}_f$ en $+\infty$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Réduction du domaine d'étude
- **Périodicité ($T > 0$) :** $f(x + T) = f(x)$ pour tout $x \in D_f$ (ex. $\sin, \cos$ de période $2\pi$, $\tan$ de période $\pi$). On étudie sur un intervalle de longueur $T$, puis on translate par $kT\vec{i}$.
- **Axe de symétrie $x = a$ :** $f(2a - x) = f(x)$ (ou $f(a + h) = f(a - h)$).
- **Centre de symétrie $\Omega(a ; b)$ :** $f(2a - x) + f(x) = 2b$ (ou $f(a + h) + f(a - h) = 2b$).

### B. Asymptotes et branches infinies en $\pm\infty$
Lorsque $\lim\limits_{x \to \pm\infty} f(x) = \pm\infty$, on étudie $\lim\limits_{x \to \pm\infty} \dfrac{f(x)}{x}$ :
- Si $\lim\limits_{x \to \pm\infty} \dfrac{f(x)}{x} = 0$ : **branche parabolique de direction $(Ox)$** (ex. $\sqrt{x}$).
- Si $\lim\limits_{x \to \pm\infty} \dfrac{f(x)}{x} = \pm\infty$ : **branche parabolique de direction $(Oy)$** (ex. $x^{2}$).
- Si $\lim\limits_{x \to \pm\infty} \dfrac{f(x)}{x} = a \in \mathbb{R}^{*}$ : on calcule $\lim\limits_{x \to \pm\infty} [f(x) - ax]$ :
  - S'il vaut $b \in \mathbb{R}$, la droite $y = ax + b$ est **asymptote oblique**.
  - S'il vaut $\pm\infty$, on a une **branche parabolique de direction $y = ax$**.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Fonction irrationnelle et asymptote oblique
Soit $f(x) = \sqrt{x^{2} + 1}$ définie sur $\mathbb{R}$.
1. Montrer que $f$ est paire.
2. Étudier la branche infinie en $+\infty$ en calculant $\lim\limits_{x \to +\infty} [f(x) - x]$.

**Corrigé :**
1. Pour tout $x \in \mathbb{R}$, $f(-x) = \sqrt{(-x)^{2} + 1} = f(x)$, donc $f$ est paire (symétrie par rapport à $(Oy)$).
2. Pour $x > 0$ :
   $$f(x) - x = \sqrt{x^{2} + 1} - x = \dfrac{(x^{2} + 1) - x^{2}}{\sqrt{x^{2} + 1} + x} = \dfrac{1}{\sqrt{x^{2} + 1} + x} \xrightarrow[x \to +\infty]{} 0$$
   Donc la droite $y = x$ est **asymptote oblique** à $\mathcal{C}_f$ en $+\infty$ (et par parité, $y = -x$ est asymptote oblique en $-\infty$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim\limits_{x \to +\infty} f(x) = +\infty$ et $\lim\limits_{x \to +\infty} \dfrac{f(x)}{x} = 0$, alors $\mathcal{C}_f$ admet en $+\infty$ :  
A. Une asymptote horizontale $y = 0$  
B. Une branche parabolique de direction $(Ox)$  
C. Une branche parabolique de direction $(Oy)$  
D. Une asymptote oblique  
*Réponse correcte :* B — *Explication :* $\dfrac{f(x)}{x} \to 0$ signifie que la courbe s'aplatit parallèlement à $(Ox)$.

**Question 2 :** La période de la fonction $f(x) = \cos(2x)$ est :  
A. $2\pi$  
B. $\pi$  
C. $\dfrac{\pi}{2}$  
D. $4\pi$  
*Réponse correcte :* B — *Explication :* $\cos(2(x + \pi)) = \cos(2x + 2\pi) = \cos(2x)$.
