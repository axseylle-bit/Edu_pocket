# SÉQUENCE 27 : DÉRIVÉES (PARTIE B : FONCTIONS DÉRIVÉES DE RÉFÉRENCE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître la fonction dérivée** $f'$ des fonctions usuelles (constante, affine, puissance $x^{n}$, inverse, racine carrée, trigonométriques).
2. **Déterminer l'ensemble de dérivabilité** de chaque fonction de référence.
3. **Calculer rapidement la dérivée** en tout point d'un intervalle sans repasser par la limite du taux d'accroissement.

---

## I. Activité préparatoire
Pour $f(x) = x^{3}$ et un réel quelconque $a$ :
1. Développer $(a + h)^{3} - a^{3}$.
2. Calculer $\lim_{h \to 0} \dfrac{(a + h)^{3} - a^{3}}{h}$.
3. Quelle formule générale semble relier la dérivée de $x^{n}$ à $n$ et $x^{n - 1}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition de la fonction dérivée
Si $f$ est dérivable en tout point $x$ d'un intervalle $I$, on appelle **fonction dérivée** de $f$ sur $I$, notée $f'$, la fonction qui à tout $x \in I$ associe le nombre dérivé $f'(x)$.

### 2. Tableau des dérivées des fonctions de référence

| Fonction $f(x)$ | Ensemble de dérivabilité | Fonction dérivée $f'(x)$ |
| :--- | :--- | :--- |
| $k$ (constante) | $\mathbb{R}$ | $0$ |
| $ax + b$ | $\mathbb{R}$ | $a$ |
| $x^{2}$ | $\mathbb{R}$ | $2x$ |
| $x^{n}$ ($n \in \mathbb{N}^{*}$) | $\mathbb{R}$ | $n x^{n - 1}$ |
| $\dfrac{1}{x}$ | $]-\infty ; 0[$ et $]0 ; +\infty[$ | $-\dfrac{1}{x^{2}}$ |
| $\dfrac{1}{x^{n}}$ ($n \in \mathbb{N}^{*}$) | $\mathbb{R}^{*}$ | $-\dfrac{n}{x^{n + 1}}$ |
| $\sqrt{x}$ | $]0 ; +\infty[$ | $\dfrac{1}{2\sqrt{x}}$ |
| $\sin x$ | $\mathbb{R}$ | $\cos x$ |
| $\cos x$ | $\mathbb{R}$ | $-\sin x$ |

**Remarque importante :** $x \mapsto \sqrt{x}$ est définie sur $[0 ; +\infty[$, mais elle n'est dérivable que sur **$]0 ; +\infty[$** (tangente verticale en $0$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Donner la dérivée de :
1. $f(x) = x^{5}$ sur $\mathbb{R}$
2. $g(x) = \dfrac{1}{x^{3}}$ sur $\mathbb{R}^{*}$
3. $h(x) = \sqrt{x}$ au point $x = 9$.  
**Corrigé :**  
1. $f'(x) = 5x^{4}$.
2. $g'(x) = -\dfrac{3}{x^{4}}$.
3. $h'(x) = \dfrac{1}{2\sqrt{x}}$, donc $h'(9) = \dfrac{1}{2\sqrt{9}} = \dfrac{1}{6}$.

**Exercice 2 :** Déterminer l'équation de la tangente à la courbe de $f(x) = \dfrac{1}{x}$ au point d'abscisse $a = 2$.  
**Corrigé :** $f(2) = \dfrac{1}{2}$ et $f'(x) = -\dfrac{1}{x^{2}}$, donc $f'(2) = -\dfrac{1}{4}$.  
L'équation de la tangente est : $y = -\dfrac{1}{4}(x - 2) + \dfrac{1}{2} = -\dfrac{1}{4}x + 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = 7$ sur $\mathbb{R}$ est :  
A. $7$  
B. $1$  
C. $0$  
D. $7x$  
*Réponse correcte :* C — La dérivée d'une fonction constante est nulle.

**Question 2 :** La dérivée de $f(x) = x^{4}$ est :  
A. $4x^{4}$  
B. $4x^{3}$  
C. $x^{3}$  
D. $3x^{4}$  
*Réponse correcte :* B — $(x^{n})' = nx^{n-1}$.

**Question 3 :** La dérivée de $f(x) = \dfrac{1}{x}$ sur $\mathbb{R}^{*}$ est :  
A. $\dfrac{1}{x^{2}}$  
B. $-\dfrac{1}{x^{2}}$  
C. $-x^{2}$  
D. $\dfrac{1}{2\sqrt{x}}$  
*Réponse correcte :* B — Formule classique : $\left(\dfrac{1}{x}\right)' = -\dfrac{1}{x^{2}}$.

**Question 4 :** Quel est l'ensemble de dérivabilité de $f(x) = \sqrt{x}$ ?  
A. $\mathbb{R}$  
B. $[0 ; +\infty[$  
C. $]0 ; +\infty[$  
D. $\mathbb{R}^{*}$  
*Réponse correcte :* C — En $0$, le dénominateur $2\sqrt{x}$ s'annule et la dérivée n'existe pas.

**Question 5 :** La dérivée de $\cos x$ est :  
A. $\sin x$  
B. $-\sin x$  
C. $-\cos x$  
D. $\dfrac{1}{\cos^{2} x}$  
*Réponse correcte :* B — $(\cos x)' = -\sin x$.

**Question 6 :** La dérivée de $\sin x$ est :  
A. $\cos x$  
B. $-\cos x$  
C. $\sin x$  
D. $-\sin x$  
*Réponse correcte :* A — $(\sin x)' = \cos x$.

**Question 7 :** Que vaut $f'(4)$ si $f(x) = \sqrt{x}$ ?  
A. $\dfrac{1}{2}$  
B. $\dfrac{1}{4}$  
C. $\dfrac{1}{8}$  
D. $2$  
*Réponse correcte :* B — $\dfrac{1}{2\sqrt{4}} = \dfrac{1}{4}$.

**Question 8 :** La dérivée de $f(x) = -5x + 3$ est :  
A. $-5x$  
B. $3$  
C. $-5$  
D. $-2$  
*Réponse correcte :* C — La dérivée d'une fonction affine $ax + b$ est son coefficient directeur $a$.
