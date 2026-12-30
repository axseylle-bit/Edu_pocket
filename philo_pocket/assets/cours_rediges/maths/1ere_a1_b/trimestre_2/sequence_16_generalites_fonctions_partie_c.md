# SÉQUENCE 16 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE C : LIMITES À L'INFINI ET ASYMPTOTES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer les limites à l'infini** d'une fonction polynôme et d'une fonction rationnelle.
2. **Reconnaître et justifier une asymptote horizontale** ($y = b$) à partir des limites en $\pm\infty$.
3. **Reconnaître et justifier une asymptote verticale** ($x = a$) à partir des limites en un point.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{2x + 1}{x - 3}$ définie sur $\mathbb{R} \setminus \{3\}$.
1. Calculer $f(100)$ et $f(10\,000)$ : de quel nombre $f(x)$ s'approche-t-il quand $x \to +\infty$ ?
2. Calculer $f(3{,}01)$ et $f(2{,}99)$ : que se passe-t-il près de $x = 3$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Limites à l'infini des polynômes et fractions rationnelles
- **Fonction polynôme :** La limite en $+\infty$ ou $-\infty$ d'un polynôme est égale à la **limite de son terme de plus haut degré**.  
  *Exemple :* $\lim_{x \to -\infty} (3x^{3} - 5x + 2) = \lim_{x \to -\infty} 3x^{3} = -\infty$.
- **Fonction rationnelle :** La limite en $+\infty$ ou $-\infty$ d'un quotient de deux polynômes est égale à la **limite du quotient de leurs termes de plus haut degré** (après simplification).  
  *Exemple :* $\lim_{x \to +\infty} \dfrac{4x^{2} - 1}{2x^{2} + 3x} = \lim_{x \to +\infty} \dfrac{4x^{2}}{2x^{2}} = 2$.

### 2. Asymptotes horizontales et verticales
- **Asymptote horizontale :** Si $\lim_{x \to +\infty} f(x) = b$ (ou en $-\infty$), avec $b \in \mathbb{R}$, alors la droite d'équation **$y = b$** est **asymptote horizontale** à $\mathscr{C}_f$ en $+\infty$ (ou $-\infty$).
- **Asymptote verticale :** Si $\lim_{x \to a^{+}} f(x) = \pm\infty$ ou $\lim_{x \to a^{-}} f(x) = \pm\infty$, alors la droite d'équation **$x = a$** est **asymptote verticale** à $\mathscr{C}_f$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer les asymptotes horizontale et verticale de $f(x) = \dfrac{6x - 5}{2x + 4}$ sur $\mathbb{R} \setminus \{-2\}$.  
**Corrigé :**  
- En $\pm\infty$ : $\lim_{x \to \pm\infty} f(x) = \lim_{x \to \pm\infty} \dfrac{6x}{2x} = 3$. La droite **$y = 3$** est asymptote horizontale en $+\infty$ et en $-\infty$.  
- En $-2$ : le numérateur tend vers $6(-2) - 5 = -17 \neq 0$, et le dénominateur $2x + 4 \to 0$. Donc $\lim_{x \to -2^{+}} f(x) = -\infty$ et $\lim_{x \to -2^{-}} f(x) = +\infty$. La droite **$x = -2$** est asymptote verticale.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\lim_{x \to -\infty} (-2x^{2} + 5x - 1)$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $-2$  
D. $-1$  
*Réponse correcte :* B — Terme de plus haut degré : $-2x^{2} \to -\infty$ quand $x \to -\infty$.

**Question 2 :** $\lim_{x \to +\infty} \dfrac{8x - 3}{4x + 1}$ vaut :  
A. $2$  
B. $-3$  
C. $0$  
D. $+\infty$  
*Réponse correcte :* A — $\lim \dfrac{8x}{4x} = 2$.

**Question 3 :** Si $\lim_{x \to +\infty} f(x) = -5$, la courbe $\mathscr{C}_f$ admet :  
A. Une asymptote verticale $x = -5$  
B. Une asymptote horizontale $y = -5$  
C. Une asymptote oblique $y = -5x$  
D. Aucune asymptote  
*Réponse correcte :* B — Limite finie à l'infini = asymptote horizontale.

**Question 4 :** Si $\lim_{x \to 4^{+}} f(x) = +\infty$, la courbe $\mathscr{C}_f$ admet :  
A. Une asymptote verticale $x = 4$  
B. Une asymptote horizontale $y = 4$  
C. Une asymptote horizontale $y = 0$  
D. Un maximum en $4$  
*Réponse correcte :* A — Limite infinie en $a = 4$ = asymptote verticale $x = 4$.

**Question 5 :** Quelle est l'asymptote verticale de $f(x) = \dfrac{3x + 1}{x - 5}$ ?  
A. $x = 3$  
B. $x = 5$  
C. $y = 3$  
D. $y = 5$  
*Réponse correcte :* B — Le dénominateur s'annule en $x = 5$.

**Question 6 :** $\lim_{x \to +\infty} \dfrac{5x + 2}{x^{2} + 1}$ vaut :  
A. $5$  
B. $+\infty$  
C. $0$  
D. $2$  
*Réponse correcte :* C — $\lim \dfrac{5x}{x^{2}} = \lim \dfrac{5}{x} = 0$.

**Question 7 :** $\lim_{x \to -\infty} (-x^{3} + 4x^{2})$ vaut :  
A. $-\infty$  
B. $+\infty$  
C. $4$  
D. $0$  
*Réponse correcte :* B — En $-\infty$, $x^{3} \to -\infty$, donc $-x^{3} \to +\infty$.

**Question 8 :** L'asymptote horizontale de $f(x) = 4 + \dfrac{1}{x - 2}$ est :  
A. $x = 2$  
B. $y = 4$  
C. $y = 2$  
D. $x = 4$  
*Réponse correcte :* B — $\lim_{x \to \pm\infty} \dfrac{1}{x - 2} = 0$, donc $\lim f(x) = 4$.
