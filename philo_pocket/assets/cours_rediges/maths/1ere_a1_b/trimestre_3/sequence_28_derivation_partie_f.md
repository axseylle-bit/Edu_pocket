# SÉQUENCE 28 : DÉRIVATION (PARTIE F : ÉTUDE DE FONCTIONS ET ASYMPTOTES OBLIQUES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Étudier complètement une fonction polynôme** de degré inférieur ou égal à $3$ (limites, dérivée, variations, courbe).
2. **Étudier une fonction rationnelle** du type $f(x) = ax + b + \dfrac{c}{dx + e}$.
3. **Justifier une asymptote oblique** $y = ax + b$ et étudier la position relative de la courbe.

---

## I. Activité préparatoire
Soit $f(x) = 2x - 1 + \dfrac{4}{x - 2}$ définie sur $\mathbb{R} \setminus \{2\}$.
1. Calculer $\lim_{x \to +\infty} [f(x) - (2x - 1)]$ et $\lim_{x \to -\infty} [f(x) - (2x - 1)]$.
2. Calculer $f'(x)$ et étudier son signe sur $]-\infty ; 2[$ et sur $]2 ; +\infty[$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Étude d'un polynôme de degré $3$ : $f(x) = ax^{3} + bx^{2} + cx + d$
1. **Domaine et limites :** $D_f = \mathbb{R}$ ; limites en $\pm\infty$ données par le terme $ax^{3}$.
2. **Dérivée :** $f'(x) = 3ax^{2} + 2bx + c$ (trinôme du second degré dont on étudie le signe via $\Delta$).
3. **Variations et courbe :** Tableau de variations, extremums locaux éventuels et tracé de $\mathscr{C}_f$.

### 2. Fonctions rationnelles et asymptote oblique
Pour $f(x) = ax + b + \dfrac{c}{dx + e}$ ($c \neq 0, d \neq 0$) :
- **Asymptote verticale :** la droite $x = -\dfrac{e}{d}$ (valeur interdite).
- **Asymptote oblique :** Comme $\lim_{x \to \pm\infty} \dfrac{c}{dx + e} = 0$, on a :
  $$\lim_{x \to \pm\infty} [f(x) - (ax + b)] = 0$$
  La droite $(D) : y = ax + b$ est **asymptote oblique** à $\mathscr{C}_f$ en $+\infty$ et en $-\infty$.
- **Position relative :** donnée par le signe de $f(x) - (ax + b) = \dfrac{c}{dx + e}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier $f(x) = x - 3 + \dfrac{1}{x - 1}$ sur $\mathbb{R} \setminus \{1\}$.  
**Corrigé :**  
- **Asymptotes :** $x = 1$ (verticale) et $(D) : y = x - 3$ (oblique car $\lim_{x \to \pm\infty} \dfrac{1}{x - 1} = 0$).  
- **Position :** $f(x) - (x - 3) = \dfrac{1}{x - 1}$ est $> 0$ pour $x > 1$ ($\mathscr{C}_f$ au-dessus de $(D)$) et $< 0$ pour $x < 1$ ($\mathscr{C}_f$ en dessous).  
- **Dérivée :** $f'(x) = 1 - \dfrac{1}{(x - 1)^{2}} = \dfrac{(x - 1)^{2} - 1}{(x - 1)^{2}} = \dfrac{x(x - 2)}{(x - 1)^{2}}$.  
  $f'(x) > 0$ sur $]-\infty ; 0[$ et $]2 ; +\infty[$ ($f$ croissante) ; $f'(x) < 0$ sur $]0 ; 1[$ et $]1 ; 2[$ ($f$ décroissante).  
  Maximum local en $0$ ($f(0) = -4$), minimum local en $2$ ($f(2) = 0$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée d'un polynôme de degré $3$ est un polynôme de degré :  
A. $3$  
B. $2$  
C. $1$  
D. $4$  
*Réponse correcte :* B — $(ax^{3} + \dots)' = 3ax^{2} + \dots$ ($a \neq 0$).

**Question 2 :** Si $f(x) = 3x + 2 + \dfrac{5}{x + 1}$, alors l'asymptote oblique à $\mathscr{C}_f$ a pour équation :  
A. $y = 3x + 2$  
B. $y = 5$  
C. $x = -1$  
D. $y = 3x$  
*Réponse correcte :* A — $\lim_{x \to \pm\infty} [f(x) - (3x + 2)] = \lim_{x \to \pm\infty} \dfrac{5}{x + 1} = 0$.

**Question 3 :** Pour $f(x) = 3x + 2 + \dfrac{5}{x + 1}$, la droite $x = -1$ est :  
A. Asymptote horizontale  
B. Asymptote verticale  
C. Asymptote oblique  
D. Axe de symétrie  
*Réponse correcte :* B — Le dénominateur $x + 1$ s'annule en $-1$.

**Question 4 :** Si $f(x) - (2x - 1) = \dfrac{-3}{x - 4}$, alors pour $x > 4$, $\mathscr{C}_f$ est par rapport à $y = 2x - 1$ :  
A. Au-dessus  
B. En dessous  
C. Confondue  
D. Sécante  
*Réponse correcte :* B — Pour $x > 4$, $x - 4 > 0$, donc $\dfrac{-3}{x - 4} < 0$ ($\mathscr{C}_f$ en dessous).

**Question 5 :** Combien d'extremums locaux au maximum peut posséder une fonction polynôme de degré $3$ ?  
A. $1$  
B. $2$  
C. $3$  
D. $4$  
*Réponse correcte :* B — Sa dérivée est de degré $2$, donc au plus $2$ racines.

**Question 6 :** Soit $f(x) = x^{3} + 3x + 1$. La fonction $f$ sur $\mathbb{R}$ est :  
A. Toujours strictement croissante  
B. Croissante puis décroissante  
C. Toujours décroissante  
D. Constante  
*Réponse correcte :* A — $f'(x) = 3x^{2} + 3 > 0$ pour tout $x \in \mathbb{R}$.

**Question 7 :** Pour montrer que $y = ax + b$ est asymptote oblique à $\mathscr{C}_f$ en $+\infty$, on vérifie que :  
A. $\lim_{x \to +\infty} f(x) = a$  
B. $\lim_{x \to +\infty} [f(x) - (ax + b)] = 0$  
C. $f'(x) = a$  
D. $f(0) = b$  
*Réponse correcte :* B — L'écart vertical tend vers $0$ en $+\infty$.

**Question 8 :** La dérivée de $f(x) = x + \dfrac{9}{x}$ sur $]0 ; +\infty[$ s'annule en :  
A. $x = 9$  
B. $x = 3$  
C. $x = 1$  
D. $x = 0$  
*Réponse correcte :* B — $1 - \dfrac{9}{x^{2}} = 0 \iff x^{2} = 9 \iff x = 3$ (sur $]0 ; +\infty[$).
