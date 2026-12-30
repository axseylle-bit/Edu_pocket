# SÉQUENCE 19 : ÉTUDE DE LA FONCTION EXPONENTIELLE

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Connaître la dérivée de $e^x$** ($(e^x)' = e^x$) et les **limites de référence** en $-\infty$ et $+\infty$.
2. **Appliquer les croissances comparées** ($\lim\limits_{x \to +\infty} \dfrac{e^x}{x} = +\infty$ et $\lim\limits_{x \to -\infty} x\,e^x = 0$).
3. **Étudier une fonction comportant $e^x$** et connaître sa primitive ($\int e^x\,dx$).

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{e^x}{x}$ sur $]0 ; +\infty[$.
1. Calculer $f(1)$, $f(5)$ et $f(10)$.
2. Quelle limite conjecture-t-on pour $\dfrac{e^x}{x}$ lorsque $x \to +\infty$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivée, variations et courbe représentative
- La fonction $x \mapsto e^x$ est dérivable sur $\mathbb{R}$ et égale à sa propre dérivée :
  $$(e^x)' = e^x > 0$$
  Elle est donc **strictement croissante** sur $\mathbb{R}$ (et toute primitive de $e^x$ est $e^x + C$).
- **Tangentes remarquables :** En $x = 0$, $e^0 = 1$ et $(e^x)'(0) = 1$, donc la tangente a pour équation $y = x + 1$.

### B. Limites aux bornes et croissances comparées
- **Limites aux bornes :**
  $$\lim\limits_{x \to -\infty} e^x = 0 \qquad \text{et} \qquad \lim\limits_{x \to +\infty} e^x = +\infty$$
  L'axe des abscisses ($y = 0$) est donc **asymptote horizontale** à $\mathcal{C}_{\exp}$ en $-\infty$.
- **Croissances comparées :**
  $$\lim\limits_{x \to +\infty} \dfrac{e^x}{x} = +\infty \qquad \text{et} \qquad \lim\limits_{x \to -\infty} x\,e^x = 0$$
  (En $+\infty$, l'exponentielle l'emporte sur toute puissance $x^n$.)
- **Limite en $0$ :** $\lim\limits_{x \to 0} \dfrac{e^x - 1}{x} = 1$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude complète d'une fonction avec $e^x$
Soit $f(x) = (x - 1)e^x$ définie sur $\mathbb{R}$.
1. Calculer $\lim\limits_{x \to -\infty} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

**Corrigé :**
1. En $-\infty$ : $f(x) = x\,e^x - e^x$. Comme $\lim\limits_{x \to -\infty} x\,e^x = 0$ et $\lim\limits_{x \to -\infty} e^x = 0$, on a $\lim\limits_{x \to -\infty} f(x) = 0$ ($y = 0$ est asymptote horizontale en $-\infty$).
   En $+\infty$ : $\lim\limits_{x \to +\infty} (x - 1) = +\infty$ et $\lim\limits_{x \to +\infty} e^x = +\infty$, donc $\lim\limits_{x \to +\infty} f(x) = +\infty$.
2. $f'(x) = 1 \cdot e^x + (x - 1)e^x = x\,e^x$.
   Comme $e^x > 0$ pour tout $x \in \mathbb{R}$, $f'(x)$ est du signe de $x$ :
   - Sur $]-\infty ; 0]$, $f'(x) \le 0$ : $f$ est décroissante.
   - Sur $[0 ; +\infty[$, $f'(x) \ge 0$ : $f$ est croissante.
   Minimum global en $0$ : $f(0) = -1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to +\infty} \dfrac{e^x}{x^{2}}$ ?  
A. $0$  
B. $1$  
C. $+\infty$  
D. $-\infty$  
*Réponse correcte :* C — *Explication :* Par croissance comparée, $e^x$ l'emporte sur $x^{2}$ en $+\infty$.

**Question 2 :** La dérivée de $f(x) = x\,e^x$ est :  
A. $e^x$  
B. $(x + 1)e^x$  
C. $x\,e^{x-1}$  
D. $(x - 1)e^x$  
*Réponse correcte :* B — *Explication :* $(x\,e^x)' = 1 \cdot e^x + x\,e^x = (x + 1)e^x$.
