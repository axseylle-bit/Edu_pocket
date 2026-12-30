# TP 4 : ASYMPTOTES

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 (Semaine 9 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Identifier et justifier l'existence d'une asymptote verticale** ($x = a$) ou **horizontale** ($y = b$) à partir des calculs de limites.
2. **Démontrer qu'une droite $(D) : y = ax + b$ est asymptote oblique** à la courbe $\mathcal{C}_f$ en $\pm\infty$.
3. **Étudier la position relative** de la courbe $\mathcal{C}_f$ par rapport à son asymptote.

---

## I. Activité préparatoire
Soit $f(x) = 2x + 1 + \dfrac{3}{x - 1}$ définie sur $\mathbb{R} \setminus \{1\}$.
1. Calculer $\lim\limits_{x \to 1^{+}} f(x)$ et $\lim\limits_{x \to 1^{-}} f(x)$.
2. Calculer $\lim\limits_{x \to +\infty} [f(x) - (2x + 1)]$. Que devient l'écart entre la courbe et la droite $y = 2x + 1$ quand $x$ est très grand ?

---

## II. Savoir-faire essentiels : Les trois types d'asymptotes

1. **Asymptote verticale ($x = a$) :**
   Si $\lim\limits_{x \to a^{+}} f(x) = \pm\infty$ ou $\lim\limits_{x \to a^{-}} f(x) = \pm\infty$, alors la droite verticale d'équation **$x = a$** est asymptote à $\mathcal{C}_f$.

2. **Asymptote horizontale ($y = b$) :**
   Si $\lim\limits_{x \to +\infty} f(x) = b$ (ou $\lim\limits_{x \to -\infty} f(x) = b$, avec $b \in \mathbb{R}$), alors la droite horizontale d'équation **$y = b$** est asymptote à $\mathcal{C}_f$ en $+\infty$ (ou en $-\infty$).

3. **Asymptote oblique ($y = ax + b$, avec $a \neq 0$) :**
   La droite $(D) : y = ax + b$ est asymptote oblique à $\mathcal{C}_f$ en $+\infty$ (ou $-\infty$) si et seulement si :
   $$\lim\limits_{x \to \pm\infty} [f(x) - (ax + b)] = 0$$
   - **Position relative de $\mathcal{C}_f$ et $(D)$ :** On étudie le signe de $d(x) = f(x) - (ax + b)$ :
     - Si $d(x) > 0$, $\mathcal{C}_f$ est **au-dessus** de $(D)$.
     - Si $d(x) < 0$, $\mathcal{C}_f$ est **en dessous** de $(D)$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Asymptotes verticale et horizontale
Soit $f(x) = \dfrac{3x + 2}{x - 2}$ définie sur $\mathbb{R} \setminus \{2\}$. Déterminer les asymptotes à $\mathcal{C}_f$.

**Corrigé :**
- En $x = 2$ : $\lim\limits_{x \to 2^{+}} (3x + 2) = 8$ et $\lim\limits_{x \to 2^{+}} (x - 2) = 0^{+}$, donc $\lim\limits_{x \to 2^{+}} f(x) = +\infty$ (et $-\infty$ en $2^{-}$). Ainsi la droite **$x = 2$** est **asymptote verticale** à $\mathcal{C}_f$.
- En $\pm\infty$ : $\lim\limits_{x \to \pm\infty} f(x) = \lim\limits_{x \to \pm\infty} \dfrac{3x}{x} = 3$. Ainsi la droite **$y = 3$** est **asymptote horizontale** à $\mathcal{C}_f$ en $+\infty$ et en $-\infty$.

### Exercice 2 : Asymptote oblique et position relative
Soit $g(x) = \dfrac{x^{2} - x + 2}{x - 1}$ définie sur $\mathbb{R} \setminus \{1\}$.
1. Vérifier que pour tout $x \neq 1$, $g(x) = x + \dfrac{2}{x - 1}$.
2. En déduire que la droite $(D) : y = x$ est asymptote oblique à $\mathcal{C}_g$ en $\pm\infty$ et étudier la position relative de $\mathcal{C}_g$ et $(D)$.

**Corrigé :**
1. $x + \dfrac{2}{x - 1} = \dfrac{x(x - 1) + 2}{x - 1} = \dfrac{x^{2} - x + 2}{x - 1} = g(x)$.
2. $\lim\limits_{x \to \pm\infty} [g(x) - x] = \lim\limits_{x \to \pm\infty} \dfrac{2}{x - 1} = 0$, donc $(D) : y = x$ est asymptote oblique à $\mathcal{C}_g$ en $+\infty$ et $-\infty$.
   Position relative : $g(x) - x = \dfrac{2}{x - 1}$ a le signe de $x - 1$ :
   - Sur $]-\infty ; 1[$, $g(x) - x < 0$ : $\mathcal{C}_g$ est en dessous de $(D)$.
   - Sur $]1 ; +\infty[$, $g(x) - x > 0$ : $\mathcal{C}_g$ est au-dessus de $(D)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim\limits_{x \to +\infty} f(x) = -4$, alors $\mathcal{C}_f$ admet en $+\infty$ :  
A. Une asymptote verticale $x = -4$  
B. Une asymptote horizontale $y = -4$  
C. Une asymptote oblique $y = -4x$  
D. Aucune asymptote  
*Réponse correcte :* B — *Explication :* Une limite finie en $\pm\infty$ correspond à une asymptote horizontale.

**Question 2 :** Si $f(x) - (2x - 1) = -\dfrac{5}{x^{2} + 1}$, alors sur $\mathbb{R}$, $\mathcal{C}_f$ est par rapport à $(D) : y = 2x - 1$ :  
A. Toujours au-dessus  
B. Toujours en dessous  
C. Sécante en $0$  
D. Confondue  
*Réponse correcte :* B — *Explication :* $-\dfrac{5}{x^{2} + 1} < 0$ pour tout $x \in \mathbb{R}$.
