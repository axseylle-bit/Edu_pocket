# SÉQUENCE 22 : FONCTIONS (PARTIE J : ÉTUDE DE LA FONCTION EXPONENTIELLE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Connaître la dérivée de $e^x$** ($(e^x)' = e^x$) et celle de $e^{u(x)}$ ($(e^{u})' = u'e^{u}$).
2. **Connaître les limites de référence** en $-\infty$ ($0$) et $+\infty$ ($+\infty$) ainsi que les **croissances comparées** ($\lim\limits_{x \to +\infty} \dfrac{e^x}{x} = +\infty$, $\lim\limits_{x \to -\infty} x\,e^x = 0$).
3. **Étudier les variations** d'une fonction simple comportant $e^x$.

---

## I. Activité préparatoire
Soit $f(x) = e^x - x$ sur $\mathbb{R}$.
1. Calculer $f'(x)$ et étudier son signe sur $\mathbb{R}$.
2. Dresser le tableau de variation de $f$ et en déduire que pour tout $x \in \mathbb{R}$, $e^x \ge x + 1$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivée et variations de $e^x$
- La fonction $x \mapsto e^x$ est dérivable sur $\mathbb{R}$ et **$(e^x)' = e^x > 0$** : elle est donc **strictement croissante** sur $\mathbb{R}$.
- Pour toute fonction dérivable $u$ : $\left(e^{u(x)}\right)' = u'(x)\,e^{u(x)}$ (même signe que $u'(x)$ car $e^{u(x)} > 0$).
- Tangente à $\mathcal{C}_{\exp}$ en $x = 0$ : $y = x + 1$.

### B. Limites et croissances comparées
$$\lim\limits_{x \to -\infty} e^x = 0 \quad (\text{asymptote horizontale } y = 0), \qquad \lim\limits_{x \to +\infty} e^x = +\infty$$
$$\lim\limits_{x \to +\infty} \dfrac{e^x}{x} = +\infty \qquad \text{et} \qquad \lim\limits_{x \to -\infty} x\,e^x = 0$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de fonction avec $e^x$
Soit $f(x) = (2x - 1)e^{-x}$ définie sur $\mathbb{R}$.
1. Calculer $\lim\limits_{x \to +\infty} f(x)$ et $\lim\limits_{x \to -\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

**Corrigé :**
1. En $+\infty$ : $f(x) = 2\dfrac{x}{e^x} - \dfrac{1}{e^x}$. Comme $\lim\limits_{x \to +\infty} \dfrac{e^x}{x} = +\infty$, $\lim\limits_{x \to +\infty} \dfrac{x}{e^x} = 0$, donc $\lim\limits_{x \to +\infty} f(x) = 0$ ($y = 0$ est asymptote horizontale en $+\infty$).
   En $-\infty$ : $2x - 1 \to -\infty$ et $e^{-x} \to +\infty$, donc $\lim\limits_{x \to -\infty} f(x) = -\infty$.
2. $f'(x) = 2e^{-x} + (2x - 1)(-e^{-x}) = (2 - 2x + 1)e^{-x} = (3 - 2x)e^{-x}$.
   Comme $e^{-x} > 0$, $f'(x)$ a le signe de $3 - 2x$ :
   - Sur $\left]-\infty ; \dfrac{3}{2}\right]$, $f'(x) \ge 0$ : $f$ est croissante.
   - Sur $\left[\dfrac{3}{2} ; +\infty\right[$, $f'(x) \le 0$ : $f$ est décroissante.
   Maximum en $\dfrac{3}{2}$ : $f\left(\dfrac{3}{2}\right) = 2e^{-\dfrac{3}{2}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} x\,e^x$ ?  
A. $-\infty$  
B. $+\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* C — *Explication :* Croissance comparée en $-\infty$ : l'exponentielle l'emporte sur $x$.

**Question 2 :** La dérivée de $f(x) = e^{-3x}$ est :  
A. $e^{-3x}$  
B. $-3e^{-3x}$  
C. $3e^{-3x}$  
D. $-3x\,e^{-3x}$  
*Réponse correcte :* B — *Explication :* $(e^u)' = u'e^u$ avec $u'(x) = -3$.
