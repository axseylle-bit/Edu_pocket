# SÉQUENCE 26 : FONCTIONS PUISSANCES ($a^b$, $a^x$, $x^\alpha$, CROISSANCES COMPARÉES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Définir $a^b = e^{b\,\ln a}$** ($a > 0$, $b \in \mathbb{R}$) et étudier la **fonction exponentielle de base $a$** ($x \mapsto a^x$).
2. **Étudier la fonction puissance** $x \mapsto x^\alpha$ ($\alpha \in \mathbb{R}$) sur $]0 ; +\infty[$, dériver $u^\alpha$ et intégrer $u' u^\alpha$ ($\alpha \neq -1$).
3. **Maîtriser les croissances comparées** en $+\infty$ et $0^{+}$ entre $\exp$, $\ln$ et $x^\alpha$ ($\alpha > 0$).

---

## I. Activité préparatoire
Pour tout $x > 0$ et $\alpha \in \mathbb{R}$, on pose $x^\alpha = e^{\alpha\,\ln x}$.
1. Vérifier que cette définition coïncide avec $\sqrt{x}$ lorsque $\alpha = \dfrac{1}{2}$.
2. Calculer la dérivée de $x \mapsto e^{\alpha\,\ln x}$ sur $]0 ; +\infty[$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Exponentielle de base $a$ ($a > 0$, $a \neq 1$)
- Pour $x \in \mathbb{R}$, $a^x = e^{x\,\ln a} > 0$, et $(a^x)' = (\ln a)\,a^x$.
- **Variations :** strictement croissante si $a > 1$ ($\lim\limits_{-\infty} = 0$, $\lim\limits_{+\infty} = +\infty$) ; strictement décroissante si $0 < a < 1$ ($\lim\limits_{-\infty} = +\infty$, $\lim\limits_{+\infty} = 0$).

### B. Fonction puissance $x^\alpha$ ($\alpha \in \mathbb{R}$) et dérivée/primitive de $u^\alpha$
- Sur $]0 ; +\infty[$, $x^\alpha = e^{\alpha\,\ln x}$ et $(x^\alpha)' = \alpha\,x^{\alpha - 1}$.
- **Composée :** Si $u > 0$ et dérivable, $(u^\alpha)' = \alpha\,u'\,u^{\alpha - 1}$.
- **Primitive ($\alpha \neq -1$) :** Une primitive de $u'\,u^\alpha$ est $\dfrac{u^{\alpha + 1}}{\alpha + 1} + C$.

### C. Croissances comparées ($\alpha > 0$)
En $+\infty$, l'exponentielle l'emporte sur toute puissance $x^\alpha$, qui l'emporte sur $\ln(x)$ :
$$\lim\limits_{x \to +\infty} \dfrac{e^x}{x^\alpha} = +\infty, \qquad \lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x^\alpha} = 0, \qquad \lim\limits_{x \to 0^{+}} x^\alpha\,\ln(x) = 0$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Limites et primitives de puissances
1. Calculer $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{\sqrt{x}}$ et $\lim\limits_{x \to 0^{+}} \sqrt{x}\,\ln(x)$.
2. Déterminer une primitive de $f(x) = \dfrac{2x}{(x^{2} + 1)^{\dfrac{1}{3}}}$ sur $\mathbb{R}$.

**Corrigé :**
1. Avec $\alpha = \dfrac{1}{2} > 0$ : $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x^{\dfrac{1}{2}}} = 0$ et $\lim\limits_{x \to 0^{+}} x^{\dfrac{1}{2}}\,\ln(x) = 0$.
2. On pose $u(x) = x^{2} + 1 > 0$, $u'(x) = 2x$, $\alpha = -\dfrac{1}{3} \neq -1$ :
   $$F(x) = \dfrac{(x^{2} + 1)^{-\dfrac{1}{3} + 1}}{-\dfrac{1}{3} + 1} = \dfrac{3}{2}(x^{2} + 1)^{\dfrac{2}{3}}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La fonction $f(x) = (0{,}5)^x$ sur $\mathbb{R}$ est :  
A. Strictement croissante  
B. Strictement décroissante  
C. Constante  
D. Négative pour $x < 0$  
*Réponse correcte :* B — *Explication :* $0 < a = 0{,}5 < 1 \Rightarrow \ln(0{,}5) < 0$.

**Question 2 :** Que vaut $\lim\limits_{x \to +\infty} \dfrac{e^x}{x^{10}}$ ?  
A. $0$  
B. $1$  
C. $+\infty$  
D. $10$  
*Réponse correcte :* C — *Explication :* Croissance comparée : $e^x$ domine $x^\alpha$ pour tout $\alpha > 0$.
