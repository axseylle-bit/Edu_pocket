# SÉQUENCE 20 : FONCTION DU TYPE $x \mapsto \ln[u(x)]$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Déterminer l'ensemble de définition** de $f(x) = \ln(u(x))$ (condition $u(x) > 0$) et de $\ln|u(x)|$ (condition $u(x) \neq 0$).
2. **Dériver la fonction composée** $\ln(u(x))$ : $(\ln u)' = \dfrac{u'}{u}$, et calculer ses limites par composition.
3. **Reconnaître les primitives de la forme $\dfrac{u'}{u}$** ($\ln|u| + C$).

---

## I. Activité préparatoire
On considère la fonction $f(x) = \ln(x^{2} - 4)$.
1. Résoudre l'inéquation $x^{2} - 4 > 0$ pour déterminer $D_f$.
2. Quelle est la limite de $f(x)$ lorsque $x \to 2^{+}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Domaine de définition et limites
Soit $u$ une fonction dérivable sur un intervalle $I$ :
- $f(x) = \ln(u(x))$ est définie pour les réels $x$ tels que **$u(x) > 0$**.
- **Limites composées :**
  - Si $\lim\limits_{x \to a} u(x) = 0^{+}$, alors $\lim\limits_{x \to a} \ln(u(x)) = -\infty$.
  - Si $\lim\limits_{x \to a} u(x) = +\infty$, alors $\lim\limits_{x \to a} \ln(u(x)) = +\infty$.
  - Si $\lim\limits_{x \to a} u(x) = \ell > 0$, alors $\lim\limits_{x \to a} \ln(u(x)) = \ln(\ell)$.

### B. Dérivée et primitives associées
- **Dérivée :** Si $u$ est dérivable et strictement positive sur $I$, alors $\ln(u)$ est dérivable sur $I$ et :
  $$(\ln u)' = \dfrac{u'}{u}$$
  De même, sur tout intervalle où $u$ est dérivable et ne s'annule pas, $(\ln|u|)' = \dfrac{u'}{u}$.
- **Primitives :** Sur tout intervalle $I$ où $u(x) \neq 0$, une primitive de $\dfrac{u'(x)}{u(x)}$ est :
  $$F(x) = \ln|u(x)| + C$$
  (En particulier, si $u(x) > 0$ sur $I$, $F(x) = \ln(u(x)) + C$.)

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $\ln(u(x))$
Soit $f(x) = \ln(2x - 6)$ sur $D_f$.
1. Déterminer $D_f$, puis $\lim\limits_{x \to 3^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

**Corrigé :**
1. $2x - 6 > 0 \Leftrightarrow x > 3$, donc $D_f = ]3 ; +\infty[$.
   - En $3^{+}$ : $2x - 6 \to 0^{+}$, donc $\lim\limits_{x \to 3^{+}} f(x) = -\infty$ (asymptote verticale $x = 3$).
   - En $+\infty$ : $2x - 6 \to +\infty$, donc $\lim\limits_{x \to +\infty} f(x) = +\infty$.
2. $f'(x) = \dfrac{2}{2x - 6} = \dfrac{1}{x - 3} > 0$ sur $]3 ; +\infty[$, donc $f$ est strictement croissante sur $]3 ; +\infty[$.

### Exercice 2 : Primitives de $\dfrac{u'}{u}$
Déterminer une primitive de $g(x) = \dfrac{2x}{x^{2} + 1}$ sur $\mathbb{R}$ et de $h(x) = \dfrac{1}{3x - 1}$ sur $\left]\dfrac{1}{3} ; +\infty\right[$.

**Corrigé :**
- Pour $g(x)$ : avec $u(x) = x^{2} + 1 > 0$, $u'(x) = 2x$, donc $G(x) = \ln(x^{2} + 1)$.
- Pour $h(x)$ : on écrit $h(x) = \dfrac{1}{3} \cdot \dfrac{3}{3x - 1}$, donc $H(x) = \dfrac{1}{3}\,\ln(3x - 1)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = \ln(x^{2} + 3)$ sur $\mathbb{R}$ est :  
A. $\dfrac{1}{x^{2} + 3}$  
B. $\dfrac{2x}{x^{2} + 3}$  
C. $\dfrac{2}{x^{2} + 3}$  
D. $2x\,\ln(x^{2} + 3)$  
*Réponse correcte :* B — *Explication :* $(\ln u)' = \dfrac{u'}{u}$ avec $u'(x) = 2x$.

**Question 2 :** Une primitive de $f(x) = \dfrac{4}{x + 2}$ sur $]-2 ; +\infty[$ est :  
A. $4\,\ln(x + 2)$  
B. $\ln(4x + 8)$  
C. $-\dfrac{4}{(x + 2)^{2}}$  
D. $\dfrac{1}{4}\,\ln(x + 2)$  
*Réponse correcte :* A — *Explication :* $\left(4\,\ln(x + 2)\right)' = \dfrac{4}{x + 2}$.
