# SÉQUENCE 12 : FONCTIONS (PARTIE F : ÉTUDE DE FONCTIONS RATIONNELLES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Conduire l'étude complète d'une fonction homographique** $f(x) = \dfrac{ax + b}{cx + d}$ ($c \neq 0$) ou rationnelle simple.
2. **Déterminer les asymptotes** (verticale et horizontale/oblique), dresser le **tableau de variation** et tracer la courbe $\mathcal{C}_f$.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{2x - 3}{x - 1}$ définie sur $\mathbb{R} \setminus \{1\}$.
1. Vérifier que pour tout $x \neq 1$, $f(x) = 2 - \dfrac{1}{x - 1}$.
2. Quelles sont les deux asymptotes à la courbe de $f$ ?

---

## II. Méthode d'étude d'une fonction rationnelle

1. **Ensemble de définition $D_f$ :** exclure les valeurs qui annulent le dénominateur.
2. **Limites aux bornes de $D_f$ et asymptotes :**
   - Aux valeurs interdites $x_0$ : asymptote verticale $x = x_0$.
   - En $\pm\infty$ : quotient des termes de plus haut degré (asymptote horizontale $y = \ell$ si la limite est finie).
3. **Dérivée $f'(x) = \dfrac{u'v - uv'}{v^{2}}$ :** étudier le signe du numérateur (le dénominateur étant un carré strictement positif sur $D_f$).
4. **Tableau de variation et tracé** avec les asymptotes et points d'intersection avec les axes.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude complète d'une fonction homographique
Soit $f(x) = \dfrac{x + 2}{x - 1}$ définie sur $D_f = \mathbb{R} \setminus \{1\}$.
1. Calculer les limites de $f$ aux bornes de $D_f$ et préciser les asymptotes.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.
3. Démontrer que $\Omega(1 ; 1)$ est centre de symétrie de $\mathcal{C}_f$.

**Corrigé :**
1. En $1$ : $\lim\limits_{x \to 1^{-}} (x + 2) = 3 > 0$, donc $\lim\limits_{x \to 1^{-}} f(x) = -\infty$ et $\lim\limits_{x \to 1^{+}} f(x) = +\infty$. Asymptote verticale : $x = 1$.
   En $\pm\infty$ : $\lim\limits_{x \to \pm\infty} f(x) = \lim\limits_{x \to \pm\infty} \dfrac{x}{x} = 1$. Asymptote horizontale : $y = 1$.
2. $f'(x) = \dfrac{1(x - 1) - 1(x + 2)}{(x - 1)^{2}} = -\dfrac{3}{(x - 1)^{2}} < 0$ pour tout $x \neq 1$.
   $f$ est donc strictement décroissante sur $]-\infty ; 1[$ et sur $]1 ; +\infty[$.
3. Pour tout $h \neq 0$ :
   $$f(1 + h) + f(1 - h) = \dfrac{3 + h}{h} + \dfrac{3 - h}{-h} = \dfrac{3 + h - 3 + h}{h} = 2 = 2 \times 1$$
   Donc $\Omega(1 ; 1)$ est centre de symétrie de $\mathcal{C}_f$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'asymptote horizontale à la courbe de $f(x) = \dfrac{4x - 5}{2x + 1}$ en $+\infty$ a pour équation :  
A. $y = 4$  
B. $y = 2$  
C. $x = -\dfrac{1}{2}$  
D. $y = -5$  
*Réponse correcte :* B — *Explication :* $\lim\limits_{x \to +\infty} \dfrac{4x}{2x} = 2$.

**Question 2 :** L'ensemble de définition de $g(x) = \dfrac{x}{x^{2} - 9}$ est :  
A. $\mathbb{R} \setminus \{3\}$  
B. $\mathbb{R} \setminus \{-3 ; 3\}$  
C. $\mathbb{R} \setminus \{0\}$  
D. $\mathbb{R}$  
*Réponse correcte :* B — *Explication :* $x^{2} - 9 = 0 \Leftrightarrow x = -3$ ou $x = 3$.
