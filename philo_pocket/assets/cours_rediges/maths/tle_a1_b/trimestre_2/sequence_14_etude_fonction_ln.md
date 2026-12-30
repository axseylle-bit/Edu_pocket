# SÉQUENCE 14 : ÉTUDE DE LA FONCTION $\ln$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Connaître les limites de référence de $\ln$** en $0^{+}$ et $+\infty$, ainsi que les **croissances comparées** ($\dfrac{\ln x}{x}$, $x\,\ln x$).
2. **Dresser le tableau de variation complet** et tracer la courbe représentative de $\ln$ avec ses tangentes remarquables (en $x = 1$ et $x = e$).
3. **Étudier une fonction simple comportant $\ln x$** (limites, dérivée, variations).

---

## I. Activité préparatoire
À l'aide de valeurs numériques, observer le comportement de $\dfrac{\ln x}{x}$ pour $x = 100$, $x = 10\,000$ et $x = 10^6$. Quelle limite conjecture-t-on en $+\infty$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Limites et croissances comparées
- **Limites aux bornes :**
  $$\lim\limits_{x \to 0^{+}} \ln(x) = -\infty \qquad \text{et} \qquad \lim\limits_{x \to +\infty} \ln(x) = +\infty$$
  L'axe des ordonnées ($x = 0$) est donc **asymptote verticale** à $\mathcal{C}_{\ln}$.
- **Croissances comparées :**
  $$\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0 \qquad \text{et} \qquad \lim\limits_{x \to 0^{+}} x\,\ln(x) = 0$$
  (En $+\infty$, $x$ l'emporte sur $\ln(x)$.)
- **Limite utile en $0$ :** $\lim\limits_{x \to 0} \dfrac{\ln(1 + x)}{x} = 1$ (nombre dérivé de $\ln(1 + x)$ en $0$).

### B. Variations et courbe représentative de $\ln$
- Pour tout $x > 0$, $(\ln x)' = \dfrac{1}{x} > 0$ : la fonction $\ln$ est **strictement croissante** sur $]0 ; +\infty[$.
- **Tangentes remarquables :**
  - En $x = 1$ : $\ln(1) = 0$ et $\ln'(1) = 1$, donc la tangente a pour équation $y = x - 1$.
  - En $x = e$ : $\ln(e) = 1$ et $\ln'(e) = \dfrac{1}{e}$, donc la tangente a pour équation $y = \dfrac{1}{e}x$ (elle passe par l'origine $O$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude d'une fonction avec $\ln x$
Soit $f(x) = x - 1 - 2\,\ln(x)$ définie sur $]0 ; +\infty[$.
1. Calculer $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$ sur $]0 ; +\infty[$.

**Corrigé :**
1. En $0^{+}$ : $\lim\limits_{x \to 0^{+}} \ln(x) = -\infty \Rightarrow \lim\limits_{x \to 0^{+}} (-2\,\ln x) = +\infty$, donc $\lim\limits_{x \to 0^{+}} f(x) = +\infty$.
   En $+\infty$ : $f(x) = x\left(1 - \dfrac{1}{x} - 2\,\dfrac{\ln x}{x}\right)$. Comme $\lim\limits_{x \to +\infty} \dfrac{\ln x}{x} = 0$, on obtient $\lim\limits_{x \to +\infty} f(x) = +\infty$.
2. Pour tout $x > 0$, $f'(x) = 1 - \dfrac{2}{x} = \dfrac{x - 2}{x}$.
   Comme $x > 0$, $f'(x)$ est du signe de $x - 2$ :
   - Sur $]0 ; 2]$, $f'(x) \le 0$ : $f$ est décroissante.
   - Sur $[2 ; +\infty[$, $f'(x) \ge 0$ : $f$ est croissante.
   Minimum en $x = 2$ : $f(2) = 1 - 2\,\ln(2) \approx -0{,}39$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to 0^{+}} x\,\ln(x)$ ?  
A. $-\infty$  
B. $+\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* C — *Explication :* Résultat de croissance comparée en $0^{+}$.

**Question 2 :** L'équation de la tangente à la courbe de $\ln$ au point d'abscisse $1$ est :  
A. $y = x$  
B. $y = x - 1$  
C. $y = \dfrac{1}{x}$  
D. $y = x + 1$  
*Réponse correcte :* B — *Explication :* $y = \ln'(1)(x - 1) + \ln(1) = 1(x - 1) + 0 = x - 1$.
