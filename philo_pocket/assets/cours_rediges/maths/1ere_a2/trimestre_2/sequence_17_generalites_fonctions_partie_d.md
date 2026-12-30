# SÉQUENCE 17 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE D : LIMITES À L'INFINI ET ASYMPTOTES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer les limites en $+\infty$ et $-\infty$** d'une fonction polynôme et d'une fonction rationnelle.
2. **Identifier une asymptote horizontale** ($y = b$) à partir des limites à l'infini.
3. **Identifier une asymptote verticale** ($x = a$) à partir des limites en un point exclu.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{4x - 1}{2x + 6}$ sur $\mathbb{R} \setminus \{-3\}$.
1. Simplifier $\dfrac{4x}{2x}$. Vers quelle valeur tend $f(x)$ quand $x \to +\infty$ et $x \to -\infty$ ?
2. Que se passe-t-il pour $f(x)$ lorsque $x$ se rapproche de $-3$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Limites à l'infini
- **Polynôme :** $\lim_{x \to \pm\infty} (a_n x^{n} + \dots + a_0) = \lim_{x \to \pm\infty} a_n x^{n}$ (terme de plus haut degré).
- **Fonction rationnelle :** $\lim_{x \to \pm\infty} \dfrac{a_n x^{n} + \dots}{b_m x^{m} + \dots} = \lim_{x \to \pm\infty} \dfrac{a_n x^{n}}{b_m x^{m}}$ (quotient des termes de plus haut degré).

### 2. Asymptotes horizontales et verticales
- **Asymptote horizontale :** Si $\lim_{x \to +\infty} f(x) = b$ (ou en $-\infty$), alors la droite **$y = b$** est asymptote horizontale à $\mathscr{C}_f$.
- **Asymptote verticale :** Si $\lim_{x \to a^{+}} f(x) = \pm\infty$ ou $\lim_{x \to a^{-}} f(x) = \pm\infty$, alors la droite **$x = a$** est asymptote verticale à $\mathscr{C}_f$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer les asymptotes de $f(x) = \dfrac{3x + 2}{x - 4}$ sur $\mathbb{R} \setminus \{4\}$.  
**Corrigé :**  
- $\lim_{x \to \pm\infty} \dfrac{3x + 2}{x - 4} = \lim_{x \to \pm\infty} \dfrac{3x}{x} = 3$ : asymptote horizontale **$y = 3$**.  
- En $4$ : numérateur $= 14 \neq 0$, dénominateur $\to 0$, donc $\lim_{x \to 4^{\pm}} f(x) = \pm\infty$ : asymptote verticale **$x = 4$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\lim_{x \to +\infty} (-5x^{2} + 3x - 1)$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $-5$  
D. $-1$  
*Réponse correcte :* B — Terme de plus haut degré : $-5x^{2} \to -\infty$.

**Question 2 :** $\lim_{x \to -\infty} \dfrac{6x + 1}{3x - 2}$ vaut :  
A. $2$  
B. $-\dfrac{1}{2}$  
C. $0$  
D. $-\infty$  
*Réponse correcte :* A — $\lim \dfrac{6x}{3x} = 2$.

**Question 3 :** Quelle est l'asymptote horizontale de $f(x) = \dfrac{10x - 3}{2x + 1}$ ?  
A. $y = 5$  
B. $x = 5$  
C. $y = -3$  
D. $x = -\dfrac{1}{2}$  
*Réponse correcte :* A — $\lim_{x \to \pm\infty} \dfrac{10x}{2x} = 5$.

**Question 4 :** Quelle est l'asymptote verticale de $f(x) = \dfrac{2x + 1}{x + 3}$ ?  
A. $x = 2$  
B. $x = -3$  
C. $y = 2$  
D. $y = -3$  
*Réponse correcte :* B — Le dénominateur $x + 3$ s'annule en $-3$.

**Question 5 :** $\lim_{x \to +\infty} \dfrac{3x + 5}{x^{2} - 1}$ vaut :  
A. $3$  
B. $+\infty$  
C. $0$  
D. $-5$  
*Réponse correcte :* C — $\lim \dfrac{3x}{x^{2}} = \lim \dfrac{3}{x} = 0$.

**Question 6 :** Si $\lim_{x \to -\infty} f(x) = 4$, alors $\mathscr{C}_f$ admet en $-\infty$ :  
A. Une asymptote verticale $x = 4$  
B. Une asymptote horizontale $y = 4$  
C. Une asymptote oblique $y = 4x$  
D. Aucune asymptote  
*Réponse correcte :* B — Limite finie à l'infini = asymptote horizontale.

**Question 7 :** $\lim_{x \to -\infty} (2x^{3} - x^{2})$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $2$  
D. $0$  
*Réponse correcte :* B — En $-\infty$, $2x^{3} \to -\infty$.

**Question 8 :** La courbe de $f(x) = 2 - \dfrac{5}{x - 1}$ admet pour asymptotes :  
A. $x = 1$ et $y = 2$  
B. $x = 2$ et $y = 1$  
C. $x = -1$ et $y = -5$  
D. $y = 5$ uniquement  
*Réponse correcte :* A — $\lim_{x \to \pm\infty} f(x) = 2$ et valeur interdite $x = 1$.
