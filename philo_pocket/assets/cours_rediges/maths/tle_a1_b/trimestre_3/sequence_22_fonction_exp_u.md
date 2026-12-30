# SÉQUENCE 22 : FONCTION DU TYPE $x \mapsto e^{u(x)}$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Dériver une fonction composée $e^{u(x)}$** : $\left(e^{u(x)}\right)' = u'(x)\,e^{u(x)}$.
2. **Étudier le signe de la dérivée et les variations** d'une fonction du type $e^{u(x)}$ (en utilisant $e^{u(x)} > 0$).
3. **Reconnaître les primitives de la forme $u'(x)\,e^{u(x)}$** ($e^{u(x)} + C$) pour calculer des intégrales.

---

## I. Activité préparatoire
Soit $f(x) = e^{-2x + 3}$ sur $\mathbb{R}$.
1. Quel est le signe de $f(x)$ pour tout $x \in \mathbb{R}$ ?
2. Calculer $\lim\limits_{x \to +\infty} f(x)$ et $\lim\limits_{x \to -\infty} f(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Domaine, signe et dérivée de $e^{u(x)}$
Soit $u$ une fonction dérivable sur un intervalle $I$ :
- $f(x) = e^{u(x)}$ a le **même ensemble de définition** que $u$, et vérifie $e^{u(x)} > 0$ pour tout $x \in I$.
- **Dérivée :** $f$ est dérivable sur $I$ et :
  $$\left(e^{u(x)}\right)' = u'(x)\,e^{u(x)}$$
  Comme $e^{u(x)} > 0$, la dérivée $\left(e^{u(x)}\right)'$ a **toujours le même signe que $u'(x)$** (donc $e^u$ et $u$ ont le même sens de variation).

### B. Primitives associées
Sur tout intervalle $I$ où $u$ est dérivable :
$$\text{Une primitive de } u'(x)\,e^{u(x)} \text{ est } e^{u(x)} + C$$
*Cas particulier très fréquent ($a \neq 0$) :* Une primitive de $e^{ax + b}$ est $\dfrac{1}{a}\,e^{ax + b} + C$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $f(x) = e^{-x^{2}}$
Soit $f(x) = e^{-x^{2}}$ définie sur $\mathbb{R}$.
1. Déterminer les limites de $f$ en $-\infty$ et en $+\infty$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

**Corrigé :**
1. $\lim\limits_{x \to \pm\infty} (-x^{2}) = -\infty$, et comme $\lim\limits_{X \to -\infty} e^X = 0$, on obtient $\lim\limits_{x \to -\infty} f(x) = 0$ et $\lim\limits_{x \to +\infty} f(x) = 0$.
2. Avec $u(x) = -x^{2}$, $u'(x) = -2x$, donc $f'(x) = -2x\,e^{-x^{2}}$.
   Comme $e^{-x^{2}} > 0$, $f'(x)$ est du signe de $-2x$ :
   - Sur $]-\infty ; 0]$, $f'(x) \ge 0$ : $f$ est croissante.
   - Sur $[0 ; +\infty[$, $f'(x) \le 0$ : $f$ est décroissante.
   Maximum en $0$ : $f(0) = e^0 = 1$.

### Exercice 2 : Primitives et intégrale
Calculer $I = \displaystyle\int_{0}^{1} 2x\,e^{x^{2}}\,dx$.

**Corrigé :**
On reconnaît $u'(x)\,e^{u(x)}$ avec $u(x) = x^{2}$ et $u'(x) = 2x$.
$$I = \Big[e^{x^{2}}\Big]_{0}^{1} = e^{1} - e^{0} = e - 1$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = e^{3x - 1}$ est :  
A. $e^{3x - 1}$  
B. $3e^{3x - 1}$  
C. $(3x - 1)e^{3x - 1}$  
D. $\dfrac{1}{3}e^{3x - 1}$  
*Réponse correcte :* B — *Explication :* $(e^u)' = u'e^u$ avec $u'(x) = 3$.

**Question 2 :** Une primitive de $g(x) = e^{-2x}$ sur $\mathbb{R}$ est :  
A. $-2e^{-2x}$  
B. $-\dfrac{1}{2}e^{-2x}$  
C. $\dfrac{1}{2}e^{-2x}$  
D. $e^{-2x}$  
*Réponse correcte :* B — *Explication :* $\left(-\dfrac{1}{2}e^{-2x}\right)' = -\dfrac{1}{2}(-2)e^{-2x} = e^{-2x}$.
