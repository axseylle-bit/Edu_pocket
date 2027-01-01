# SÉQUENCE 2 : LIMITES (COMPARAISON, COMPOSÉE, FONCTION MONOTONE)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer des limites** en utilisant les opérations, la factorisation, l'expression conjuguée et le changement de variable.
2. **Appliquer les théorèmes de comparaison et des gendarmes** (compatibilité avec l'ordre).
3. **Déterminer la limite d'une fonction composée** $g \circ f$ et connaître le théorème de la limite d'une fonction monotone sur un intervalle ouvert.

---

## I. Activité préparatoire
On considère $f(x) = \dfrac{\sin x}{x}$ pour $x > 0$.
1. Sachant que $-1 \le \sin x \le 1$, encadrer $f(x)$ pour tout $x > 0$.
2. En déduire $\lim\limits_{x \to +\infty} \dfrac{\sin x}{x}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Opérations et levées d'indétermination
- Formes indéterminées : $\infty - \infty$, $0 \times \infty$, $\dfrac{\infty}{\infty}$, $\dfrac{0}{0}$.
- **Techniques :** mise en facteur du terme dominant, multiplication par l'**expression conjuguée** (pour les radicaux), taux d'accroissement.

### B. Théorèmes de comparaison et des gendarmes
Soient $f$, $g$ et $h$ définies au voisinage de $a$ (réel ou $\pm\infty$) :
- **Compatibilité avec l'ordre :** Si $f(x) \le g(x)$ au voisinage de $a$ et si $\lim\limits_{x \to a} f(x) = \ell$ et $\lim\limits_{x \to a} g(x) = \ell'$, alors $\ell \le \ell'$.
- **Minoration / Majoration :**
  - Si $f(x) \ge g(x)$ et $\lim\limits_{x \to a} g(x) = +\infty$, alors $\lim\limits_{x \to a} f(x) = +\infty$.
  - Si $f(x) \le h(x)$ et $\lim\limits_{x \to a} h(x) = -\infty$, alors $\lim\limits_{x \to a} f(x) = -\infty$.
- **Théorème des gendarmes :** Si $g(x) \le f(x) \le h(x)$ et $\lim\limits_{x \to a} g(x) = \lim\limits_{x \to a} h(x) = \ell \in \mathbb{R}$, alors $\lim\limits_{x \to a} f(x) = \ell$.

### C. Limite d'une fonction composée et d'une fonction monotone
- **Composée :** Si $\lim\limits_{x \to a} u(x) = b$ et $\lim\limits_{X \to b} g(X) = c$, alors $\lim\limits_{x \to a} g(u(x)) = c$ ($a, b, c$ réels ou $\pm\infty$).
- **Fonction monotone sur $]a ; b[$ :** Toute fonction croissante (ou décroissante) sur $]a ; b[$ admet une limite à gauche et à droite en tout point de $]a ; b[$, et une limite (finie ou infinie) en $a^{+}$ et en $b^{-}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Expression conjuguée et gendarmes
1. Calculer $\lim\limits_{x \to +\infty} \left(\sqrt{x^{2} + 3x} - x\right)$.
2. Calculer $\lim\limits_{x \to +\infty} \dfrac{2x + \cos x}{x + 1}$.

**Corrigé :**
1. Forme indéterminée $\infty - \infty$. On multiplie par l'expression conjuguée (pour $x > 0$) :
   $$\sqrt{x^{2} + 3x} - x = \dfrac{(x^{2} + 3x) - x^{2}}{\sqrt{x^{2} + 3x} + x} = \dfrac{3x}{x\sqrt{1 + \dfrac{3}{x}} + x} = \dfrac{3}{\sqrt{1 + \dfrac{3}{x}} + 1} \xrightarrow[x \to +\infty]{} \dfrac{3}{1 + 1} = \dfrac{3}{2}$$
2. Pour $x > 0$, $-1 \le \cos x \le 1 \Rightarrow \dfrac{2x - 1}{x + 1} \le \dfrac{2x + \cos x}{x + 1} \le \dfrac{2x + 1}{x + 1}$.
   Or $\lim\limits_{x \to +\infty} \dfrac{2x - 1}{x + 1} = 2$ et $\lim\limits_{x \to +\infty} \dfrac{2x + 1}{x + 1} = 2$. Par le théorème des gendarmes, la limite vaut **$2$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} \sqrt{\dfrac{4x^{2} + 1}{x^{2} + 3}}$ ?  
A. $4$  
B. $2$  
C. $-2$  
D. $0$  
*Réponse correcte :* B — *Explication :* Par composition, $\dfrac{4x^{2} + 1}{x^{2} + 3} \to 4$ et $\sqrt{4} = 2$.

**Question 2 :** Si $f(x) \ge x^{2} - 3$ sur $\mathbb{R}$, alors $\lim\limits_{x \to +\infty} f(x)$ vaut :  
A. $0$  
B. $-3$  
C. $+\infty$  
D. On ne peut pas conclure  
*Réponse correcte :* C — *Explication :* Par comparaison, comme $x^{2} - 3 \to +\infty$, $f(x) \to +\infty$.
