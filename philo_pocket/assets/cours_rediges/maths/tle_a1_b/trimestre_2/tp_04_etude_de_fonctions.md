# TP 4 : ÉTUDE DE FONCTIONS (POLYNÔMES, RATIONNELLES, IRRATIONNELLES)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Conduire le plan d'étude complet d'une fonction** (polynôme, rationnelle ou irrationnelle simple) : ensemble de définition, parité éventuelle, limites aux bornes, asymptotes, dérivée, sens de variation et tableau de variation.
2. **Tracer la courbe représentative $\mathcal{C}_f$** avec ses asymptotes, tangentes remarquables et points particuliers.

---

## I. Activité préparatoire
On considère la fonction $f(x) = \dfrac{x^{2} + 3}{x - 1}$.
1. Quel est son ensemble de définition $D_f$ ?
2. Vérifier que pour tout $x \in D_f$, $f(x) = x + 1 + \dfrac{4}{x - 1}$.

---

## II. Plan méthodologique d'étude d'une fonction

1. **Ensemble de définition $D_f$ :** exclure les valeurs annulant un dénominateur ou rendant un radicande négatif.
2. **Réduction éventuelle du domaine :** parité ($f(-x) = f(x)$ : paire, symétrie par rapport à $(Oy)$ ; $f(-x) = -f(x)$ : impaire, symétrie par rapport à $O$).
3. **Limites aux bornes de $D_f$ et asymptotes :** verticales, horizontales ou obliques.
4. **Dérivée $f'(x)$ et signe de $f'(x)$ :** en déduire le sens de variation et les extrémums.
5. **Tableau de variation complet** (avec limites et valeurs aux bornes).
6. **Tracé de $\mathcal{C}_f$ :** placer les asymptotes, les tangentes horizontales ($f'(x) = 0$) et quelques points remarquables.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Étude d'une fonction rationnelle
Soit $f(x) = \dfrac{x^{2} + 3}{x - 1}$ définie sur $D_f = \mathbb{R} \setminus \{1\}$.
1. Déterminer les limites de $f$ aux bornes de $D_f$ et préciser les asymptotes.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

**Corrigé :**
1. En $1$ : $\lim\limits_{x \to 1^{-}} (x^{2} + 3) = 4$ et $x - 1 \to 0^{-}$, donc $\lim\limits_{x \to 1^{-}} f(x) = -\infty$ ; $\lim\limits_{x \to 1^{+}} f(x) = +\infty$. La droite $x = 1$ est asymptote verticale.
   En $\pm\infty$ : $f(x) = x + 1 + \dfrac{4}{x - 1}$, donc $\lim\limits_{x \to -\infty} f(x) = -\infty$, $\lim\limits_{x \to +\infty} f(x) = +\infty$, et la droite $(D) : y = x + 1$ est asymptote oblique.
2. Pour $x \neq 1$ :
   $$f'(x) = \dfrac{2x(x - 1) - (x^{2} + 3)(1)}{(x - 1)^{2}} = \dfrac{x^{2} - 2x - 3}{(x - 1)^{2}} = \dfrac{(x + 1)(x - 3)}{(x - 1)^{2}}$$
   $f'(x) = 0 \Leftrightarrow x = -1$ ou $x = 3$.
   - Sur $]-\infty ; -1]$ et $[3 ; +\infty[$, $f'(x) \ge 0$ : $f$ est croissante.
   - Sur $[-1 ; 1[$ et $]1 ; 3]$, $f'(x) \le 0$ : $f$ est décroissante.
   Maximum local en $-1$ : $f(-1) = \dfrac{4}{-2} = -2$. Minimum local en $3$ : $f(3) = \dfrac{12}{2} = 6$.

### Exercice 2 : Étude d'une fonction irrationnelle
Soit $g(x) = \sqrt{2x - 4}$. Déterminer $D_g$, les limites aux bornes et le sens de variation sur $]2 ; +\infty[$.

**Corrigé :**
$2x - 4 \ge 0 \Leftrightarrow x \ge 2$, donc $D_g = [2 ; +\infty[$.
$g(2) = 0$ et $\lim\limits_{x \to +\infty} g(x) = +\infty$.
Pour $x > 2$, $g'(x) = \dfrac{2}{2\sqrt{2x - 4}} = \dfrac{1}{\sqrt{2x - 4}} > 0$ : $g$ est strictement croissante sur $[2 ; +\infty[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble de définition de $f(x) = \sqrt{6 - 3x}$ est :  
A. $[2 ; +\infty[$  
B. $]-\infty ; 2]$  
C. $]-\infty ; 2[$  
D. $\mathbb{R}$  
*Réponse correcte :* B — *Explication :* $6 - 3x \ge 0 \Leftrightarrow 3x \le 6 \Leftrightarrow x \le 2$.

**Question 2 :** Si $f'(x) = \dfrac{(x - 1)(x - 4)}{(x - 2)^{2}}$, $f$ admet des tangentes horizontales aux abscisses :  
A. $1$ et $4$  
B. $2$ uniquement  
C. $1$, $2$ et $4$  
D. Aucune  
*Réponse correcte :* A — *Explication :* $f'(x) = 0$ pour $x = 1$ et $x = 4$ ($x = 2$ est valeur interdite).
