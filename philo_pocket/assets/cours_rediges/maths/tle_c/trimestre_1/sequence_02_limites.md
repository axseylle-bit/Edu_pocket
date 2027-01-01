# SÉQUENCE 2 : LIMITES (COMPARAISON, COMPOSÉE, FONCTION MONOTONE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer toute limite** par factorisation, expression conjuguée, taux d'accroissement ou théorèmes de comparaison / gendarmes.
2. **Appliquer la limite d'une fonction composée** $g \circ f$ et le théorème de la **limite d'une fonction monotone sur un intervalle ouvert**.

---

## I. Activité préparatoire
Calculer $\lim\limits_{x \to 0} \dfrac{\sqrt{1 + x} - 1}{x}$ par deux méthodes (expression conjuguée et nombre dérivé).

---

## II. Cours structuré et Savoirs fondamentaux

### A. Théorèmes généraux et comparaison
- **Opérations :** Règles usuelles ; formes indéterminées : $\infty - \infty$, $0 \times \infty$, $\dfrac{\infty}{\infty}$, $\dfrac{0}{0}$.
- **Compatibilité avec l'ordre :** Si $f(x) \le g(x)$ au voisinage de $a$ et si $\lim f = \ell$, $\lim g = \ell'$, alors $\ell \le \ell'$.
- **Gendarmes :** Si $g(x) \le f(x) \le h(x)$ et $\lim\limits_{a} g = \lim\limits_{a} h = \ell \in \mathbb{R}$, alors $\lim\limits_{a} f = \ell$.

### B. Limite d'une composée et fonction monotone
- **Composée :** Si $\lim\limits_{x \to a} u(x) = b$ et $\lim\limits_{X \to b} g(X) = c$, alors $\lim\limits_{x \to a} g(u(x)) = c$.
- **Fonction monotone :** Toute fonction $f$ croissante sur $]a ; b[$ admet en $b^{-}$ une limite finie égale à $\sup_{x \in ]a ; b[} f(x)$ si $f$ est majorée, ou $+\infty$ sinon. De même en tout point $x_0 \in ]a ; b[$, $f$ admet des limites finies à gauche et à droite vérifiant $f(x_0^{-}) \le f(x_0) \le f(x_0^{+})$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Limite irrationnelle et composée
1. Calculer $\lim\limits_{x \to -\infty} \left(\sqrt{4x^{2} + x} + 2x\right)$.
2. Calculer $\lim\limits_{x \to +\infty} x\,\sin\left(\dfrac{1}{x}\right)$.

**Corrigé :**
1. Attention : pour $x < 0$, $\sqrt{x^{2}} = |x| = -x$. On multiplie par l'expression conjuguée :
   $$\sqrt{4x^{2} + x} + 2x = \dfrac{(4x^{2} + x) - 4x^{2}}{\sqrt{4x^{2} + x} - 2x} = \dfrac{x}{|x|\sqrt{4 + \dfrac{1}{x}} - 2x} = \dfrac{x}{-x\sqrt{4 + \dfrac{1}{x}} - 2x} = \dfrac{1}{-\sqrt{4 + \dfrac{1}{x}} - 2} \xrightarrow[x \to -\infty]{} -\dfrac{1}{4}$$
2. On pose $X = \dfrac{1}{x} \xrightarrow[x \to +\infty]{} 0^{+}$ : $x\,\sin\left(\dfrac{1}{x}\right) = \dfrac{\sin X}{X} \xrightarrow[X \to 0^{+}]{} 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} \dfrac{\sqrt{x^{2} + 1}}{x}$ ?  
A. $1$  
B. $-1$  
C. $0$  
D. $+\infty$  
*Réponse correcte :* B — *Explication :* Pour $x < 0$, $\sqrt{x^{2} + 1} = -x\sqrt{1 + \dfrac{1}{x^{2}}}$, donc le quotient tend vers $-1$.

**Question 2 :** Que vaut $\lim\limits_{x \to 0} \dfrac{\sin(5x)}{x}$ ?  
A. $1$  
B. $5$  
C. $0$  
D. $\dfrac{1}{5}$  
*Réponse correcte :* B — *Explication :* $5 \cdot \dfrac{\sin(5x)}{5x} \to 5 \times 1 = 5$.
