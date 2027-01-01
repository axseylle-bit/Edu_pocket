# SÉQUENCE 45 : FONCTIONS PUISSANCES ($a^b$, $a^x$, $x^\alpha$, CROISSANCES COMPARÉES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir $a^b = e^{b\,\ln a}$** ($a > 0, b \in \mathbb{R}$) et étudier la **fonction exponentielle de base $a$** ($0 < a < 1$ et $a > 1$).
2. **Étudier la fonction puissance $x \mapsto x^\alpha$** ($\alpha \in \mathbb{R}$) sur $]0 ; +\infty[$, dériver $u^\alpha$ et intégrer $u' u^\alpha$ ($\alpha \neq -1$).
3. **Maîtriser les croissances comparées** en $+\infty$ et $0^{+}$ entre $\exp$, $\ln$ et $x^\alpha$ ($\alpha > 0$).

---

## I. Activité préparatoire
Soit $f(x) = x^{x} = e^{x\,\ln x}$ définie sur $]0 ; +\infty[$.
1. Calculer $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et déterminer le minimum de $f$ sur $]0 ; +\infty[$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Exponentielle de base $a$ ($a > 0, a \neq 1$) :** $a^x = e^{x\,\ln a}$, $(a^x)' = (\ln a)\,a^x$. Croissante si $a > 1$, décroissante si $0 < a < 1$.
- **Fonction puissance $x^\alpha$ ($\alpha \in \mathbb{R}$) :** $x^\alpha = e^{\alpha\,\ln x}$ sur $]0 ; +\infty[$, $(x^\alpha)' = \alpha\,x^{\alpha - 1}$.
  - $(u^\alpha)' = \alpha\,u'\,u^{\alpha - 1}$ et $\int u' u^\alpha = \dfrac{u^{\alpha + 1}}{\alpha + 1} + C$ ($\alpha \neq -1$).
- **Croissances comparées ($\alpha > 0$) :**
  $$\lim\limits_{x \to +\infty} \dfrac{e^x}{x^\alpha} = +\infty, \qquad \lim\limits_{x \to +\infty} \dfrac{\ln x}{x^\alpha} = 0, \qquad \lim\limits_{x \to 0^{+}} x^\alpha\,\ln x = 0$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $x^x$ (suite de l'activité préparatoire)
Soit $f(x) = e^{x\,\ln x}$ sur $]0 ; +\infty[$.
1. Calculer $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Étudier les variations de $f$.

**Corrigé :**
1. $\lim\limits_{x \to 0^{+}} (x\,\ln x) = 0 \Rightarrow \lim\limits_{x \to 0^{+}} f(x) = e^{0} = 1$.
   $\lim\limits_{x \to +\infty} (x\,\ln x) = +\infty \Rightarrow \lim\limits_{x \to +\infty} f(x) = +\infty$.
2. $f'(x) = (\ln x + 1)e^{x\,\ln x}$. Comme $e^{x\,\ln x} > 0$, $f'(x)$ a le signe de $\ln(x) + 1$ :
   - Sur $\left]0 ; \dfrac{1}{e}\right]$, $f'(x) \le 0$ ($f$ décroît de $1$ à $e^{-\dfrac{1}{e}}$).
   - Sur $\left[\dfrac{1}{e} ; +\infty\right[$, $f'(x) \ge 0$ ($f$ croît jusqu'à $+\infty$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to 0^{+}} x^{0{,}2}\,\ln(x)$ ?  
A. $-\infty$  
B. $0$  
C. $1$  
D. $0{,}2$  
*Réponse correcte :* B — *Explication :* Pour tout $\alpha > 0$, $\lim\limits_{x \to 0^{+}} x^\alpha\,\ln(x) = 0$.

**Question 2 :** La dérivée de $x \mapsto (x^{2} + 1)^{\dfrac{3}{2}}$ est :  
A. $\dfrac{3}{2}(x^{2} + 1)^{\dfrac{1}{2}}$  
B. $3x\sqrt{x^{2} + 1}$  
C. $2x(x^{2} + 1)^{\dfrac{1}{2}}$  
D. $\dfrac{3}{2}x\sqrt{x^{2} + 1}$  
*Réponse correcte :* B — *Explication :* $\dfrac{3}{2}(2x)(x^{2} + 1)^{\dfrac{1}{2}} = 3x\sqrt{x^{2} + 1}$.
