# SÉQUENCE 27 : FONCTIONS DU TYPE $\exp \circ u$ ET PRIMITIVES DE $u' e^u$

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Dériver et étudier des fonctions du type $x \mapsto e^{u(x)}$** (domaine, limites composées, signe de $u'e^u$, asymptotes).
2. **Calculer les primitives des fonctions du type $u'(x)e^{u(x)}$** ($e^{u(x)} + C$).

---

## I. Activité préparatoire
Soit $f(x) = e^{\dfrac{1}{x}}$ sur $\mathbb{R}^{*}$.
1. Calculer $\lim\limits_{x \to 0^{-}} f(x)$, $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to \pm\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Dérivée :** Si $u$ est dérivable sur $I$, $(e^u)' = u'e^u$ (même signe que $u'$ car $e^u > 0$).
- **Primitives :** Sur tout intervalle $I$ où $u$ est dérivable, les primitives de $u'(x)e^{u(x)}$ sont $e^{u(x)} + C$ ($C \in \mathbb{R}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $f(x) = e^{-x^{2} + 2x}$ et primitive
1. Étudier les variations et les limites en $\pm\infty$ de $f(x) = e^{-x^{2} + 2x}$ sur $\mathbb{R}$.
2. Déterminer une primitive de $g(x) = (2x + 1)e^{x^{2} + x}$ sur $\mathbb{R}$.

**Corrigé :**
1. $\lim\limits_{x \to \pm\infty} (-x^{2} + 2x) = -\infty \Rightarrow \lim\limits_{x \to \pm\infty} f(x) = 0$ (asymptote horizontale $y = 0$ en $\pm\infty$).
   $f'(x) = (-2x + 2)e^{-x^{2} + 2x}$. $f'(x) \ge 0$ sur $]-\infty ; 1]$ et $f'(x) \le 0$ sur $[1 ; +\infty[$. Maximum en $x = 1$ : $f(1) = e$.
2. Avec $u(x) = x^{2} + x$, $u'(x) = 2x + 1$, donc $G(x) = e^{x^{2} + x}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = e^{\sin x}$ sur $\mathbb{R}$ est :  
A. $e^{\cos x}$  
B. $\cos(x)\,e^{\sin x}$  
C. $-\cos(x)\,e^{\sin x}$  
D. $\sin(x)\,e^{\sin x}$  
*Réponse correcte :* B — *Explication :* $(e^u)' = u'e^u$ avec $u'(x) = \cos x$.

**Question 2 :** Une primitive de $h(x) = \dfrac{e^{\sqrt{x}}}{\sqrt{x}}$ sur $]0 ; +\infty[$ est :  
A. $e^{\sqrt{x}}$  
B. $2e^{\sqrt{x}}$  
C. $\dfrac{1}{2}e^{\sqrt{x}}$  
D. $2\sqrt{x}\,e^{\sqrt{x}}$  
*Réponse correcte :* B — *Explication :* $(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}$, donc $\dfrac{e^{\sqrt{x}}}{\sqrt{x}} = 2 \cdot \dfrac{1}{2\sqrt{x}}e^{\sqrt{x}}$.
