# TP 2 : ASYMPTOTES ET RECHERCHE DE BRANCHES INFINIES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Conduire l'étude complète des branches infinies** d'une courbe $\mathcal{C}_f$ (asymptotes verticale, horizontale, oblique ; branches paraboliques de direction $(Ox)$, $(Oy)$ ou $y = ax$).
2. **Déterminer les positions relatives** de $\mathcal{C}_f$ par rapport à ses asymptotes.

---

## I. Activité préparatoire
Soit $f(x) = x + \sqrt{x^{2} + 4x}$ définie sur $]-\infty ; -4] \cup [0 ; +\infty[$.
1. Calculer $\lim\limits_{x \to +\infty} \dfrac{f(x)}{x}$ et $\lim\limits_{x \to +\infty} [f(x) - 2x]$.
2. Calculer $\lim\limits_{x \to -\infty} f(x)$. Que conclure en $-\infty$ et en $+\infty$ ?

---

## II. Organigramme des branches infinies en $\pm\infty$

1. Si $\lim\limits_{x \to \pm\infty} f(x) = b \in \mathbb{R}$ : **asymptote horizontale $y = b$**.
2. Si $\lim\limits_{x \to \pm\infty} f(x) = \pm\infty$, on calcule $\lim\limits_{x \to \pm\infty} \dfrac{f(x)}{x}$ :
   - **$0$** $\Rightarrow$ **branche parabolique de direction $(Ox)$** ;
   - **$\pm\infty$** $\Rightarrow$ **branche parabolique de direction $(Oy)$** ;
   - **$a \in \mathbb{R}^{*}$** $\Rightarrow$ on calcule $\lim\limits_{x \to \pm\infty} [f(x) - ax]$ :
     - **$b \in \mathbb{R}$** $\Rightarrow$ **asymptote oblique $y = ax + b$** ;
     - **$\pm\infty$** $\Rightarrow$ **branche parabolique de direction $y = ax$**.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Asymptotes obliques et branches paraboliques
Étudier les branches infinies de :
1. $f(x) = x - \sqrt{x}$ en $+\infty$.
2. $g(x) = \sqrt{x^{2} - 2x + 3}$ en $+\infty$ et en $-\infty$.

**Corrigé :**
1. $\lim\limits_{x \to +\infty} f(x) = \lim\limits_{x \to +\infty} x\left(1 - \dfrac{1}{\sqrt{x}}\right) = +\infty$.
   $\lim\limits_{x \to +\infty} \dfrac{f(x)}{x} = 1$, mais $\lim\limits_{x \to +\infty} [f(x) - x] = \lim\limits_{x \to +\infty} (-\sqrt{x}) = -\infty$.
   Donc $\mathcal{C}_f$ admet une **branche parabolique de direction la droite $y = x$** en $+\infty$.
2. Pour $x > 0$ : $g(x) - (x - 1) = \sqrt{(x - 1)^{2} + 2} - (x - 1) = \dfrac{2}{\sqrt{(x - 1)^{2} + 2} + (x - 1)} \xrightarrow[x \to +\infty]{} 0$.
   Donc $y = x - 1$ est **asymptote oblique** en $+\infty$ (et par symétrie d'axe $x = 1$, $y = -x + 1$ est asymptote oblique en $-\infty$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim\limits_{x \to +\infty} \dfrac{f(x)}{x} = 3$ et $\lim\limits_{x \to +\infty} [f(x) - 3x] = +\infty$, $\mathcal{C}_f$ présente en $+\infty$ :  
A. Une asymptote oblique $y = 3x$  
B. Une branche parabolique de direction $(Oy)$  
C. Une branche parabolique de direction $y = 3x$  
D. Une asymptote horizontale $y = 3$  
*Réponse correcte :* C — *Explication :* $f(x) - 3x \to +\infty$ donc pas d'asymptote, mais branche parabolique de direction $y = 3x$.

**Question 2 :** Pour $f(x) = \dfrac{x^{3}}{x^{2} + 1}$, l'asymptote oblique en $\pm\infty$ est :  
A. $y = x$  
B. $y = x + 1$  
C. $y = 0$  
D. $y = x - 1$  
*Réponse correcte :* A — *Explication :* $f(x) - x = \dfrac{-x}{x^{2} + 1} \xrightarrow[\pm\infty]{} 0$.
