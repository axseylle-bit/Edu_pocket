# SÉQUENCE 29 : FONCTIONS (PARTIE K : TD ÉTUDE COMPLÈTE D'UNE FONCTION $\ln$ OU $\exp$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence de synthèse, l'élève de Terminale A2 doit être capable de :
1. **Réaliser l'étude complète de type Baccalauréat** d'une fonction comportant $\ln$ ou $\exp$ : domaine, limites aux bornes, asymptotes, dérivée, tableau de variation, équation de tangente et tracé de courbe.
2. **Exploiter la courbe ou le tableau de variation** pour résoudre graphiquement des équations ou inéquations.

---

## I. Activité préparatoire
Avant d'aborder les sujets types Bac, vérifier les deux automatismes clés :
1. Quel est le domaine de définition de $f(x) = 2x - 1 + \ln(x - 1)$ ?
2. Quel est le signe de $(2x + 1)e^x$ sur $\mathbb{R}$ ?

---

## II. Problèmes de synthèse types Baccalauréat & Corrigés

### Problème 1 : Étude complète d'une fonction avec $\ln$
On considère la fonction $f$ définie sur $]0 ; +\infty[$ par :
$$f(x) = x - 2 + \dfrac{\ln(x)}{x}$$
1. Calculer $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$. Quelle asymptote verticale en déduit-on ?
2. Montrer que la droite $(D) : y = x - 2$ est asymptote oblique à $\mathcal{C}_f$ en $+\infty$ et étudier la position relative de $\mathcal{C}_f$ et $(D)$.
3. Calculer $f'(x)$ et vérifier que $f'(x) = \dfrac{x^{2} + 1 - \ln(x)}{x^{2}}$.

**Corrigé :**
1. - En $0^{+}$ : $\lim\limits_{x \to 0^{+}} \ln(x) = -\infty$ et $\dfrac{1}{x} \to +\infty$, donc $\lim\limits_{x \to 0^{+}} \dfrac{\ln(x)}{x} = -\infty$ et $\lim\limits_{x \to 0^{+}} f(x) = -\infty$. La droite $x = 0$ est asymptote verticale.
   - En $+\infty$ : par croissance comparée, $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0$, donc $\lim\limits_{x \to +\infty} f(x) = +\infty$.
2. $\lim\limits_{x \to +\infty} [f(x) - (x - 2)] = \lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0$, donc $(D) : y = x - 2$ est asymptote oblique à $\mathcal{C}_f$ en $+\infty$.
   Signe de $f(x) - (x - 2) = \dfrac{\ln(x)}{x}$ (avec $x > 0$) :
   - Sur $]0 ; 1[$, $\ln(x) < 0$ : $\mathcal{C}_f$ est en dessous de $(D)$.
   - En $x = 1$, $\mathcal{C}_f$ coupe $(D)$ au point $(1 ; -1)$.
   - Sur $]1 ; +\infty[$, $\ln(x) > 0$ : $\mathcal{C}_f$ est au-dessus de $(D)$.
3. $f'(x) = 1 + \dfrac{\dfrac{1}{x} \cdot x - 1 \cdot \ln(x)}{x^{2}} = 1 + \dfrac{1 - \ln(x)}{x^{2}} = \dfrac{x^{2} + 1 - \ln(x)}{x^{2}}$.

### Problème 2 : Étude complète d'une fonction avec $\exp$
Soit $g(x) = (x + 2)e^{-x}$ définie sur $\mathbb{R}$.
1. Calculer $\lim\limits_{x \to -\infty} g(x)$ et $\lim\limits_{x \to +\infty} g(x)$.
2. Calculer $g'(x)$ et dresser le tableau de variation de $g$.

**Corrigé :**
1. $\lim\limits_{x \to -\infty} (x + 2) = -\infty$ et $\lim\limits_{x \to -\infty} e^{-x} = +\infty \Rightarrow \lim\limits_{x \to -\infty} g(x) = -\infty$.
   En $+\infty$ : $g(x) = \dfrac{x}{e^x} + \dfrac{2}{e^x} \xrightarrow[x \to +\infty]{} 0$ ($y = 0$ est asymptote horizontale en $+\infty$).
2. $g'(x) = 1 \cdot e^{-x} + (x + 2)(-e^{-x}) = (-x - 1)e^{-x}$.
   $g'(x) \ge 0$ sur $]-\infty ; -1]$ ($g$ croissante) et $g'(x) \le 0$ sur $[-1 ; +\infty[$ ($g$ décroissante). Maximum en $-1$ : $g(-1) = e$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $f(x) = x - 1 + \dfrac{\ln(x)}{x}$, la droite $y = x - 1$ est asymptote oblique en $+\infty$ car :  
A. $\lim\limits_{x \to +\infty} f(x) = 0$  
B. $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0$  
C. $\ln(1) = 0$  
D. $f'(1) = 0$  
*Réponse correcte :* B — *Explication :* $\lim\limits_{x \to +\infty} [f(x) - (x - 1)] = \lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0$.

**Question 2 :** La dérivée de $g(x) = (x + 3)e^{x}$ est :  
A. $e^{x}$  
B. $(x + 4)e^{x}$  
C. $(x + 2)e^{x}$  
D. $3e^{x}$  
*Réponse correcte :* B — *Explication :* $1 \cdot e^x + (x + 3)e^x = (x + 4)e^x$.
