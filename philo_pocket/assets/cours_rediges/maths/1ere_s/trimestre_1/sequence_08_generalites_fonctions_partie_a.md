# SÉQUENCE 8 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE A : RESTRICTIONS, OPÉRATIONS, MAJORATION)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir l'égalité de deux fonctions**, la restriction et le prolongement d'une fonction.
2. **Effectuer des opérations** sur les fonctions ($f + g$, $fg$, $\dfrac{f}{g}$) et déterminer leurs ensembles de définition.
3. **Montrer qu'une fonction est majorée, minorée ou bornée** sur un intervalle $I$.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{x^{2} - 1}{x - 1}$ et $g(x) = x + 1$. Les fonctions $f$ et $g$ sont-elles égales ? Comparer leurs domaines de définition.

---

## II. Cours structuré et Savoirs fondamentaux
- **Égalité :** $f = g \Leftrightarrow D_f = D_g$ et $\forall x \in D_f,\; f(x) = g(x)$.
- **Opérations :** $D_{f+g} = D_{fg} = D_f \cap D_g$ ; $D_{f/g} = \{x \in D_f \cap D_g \mid g(x) \neq 0\}$.
- **Bornes :** $f$ est majorée par $M$ sur $I$ si $\forall x \in I,\; f(x) \le M$ ; minorée par $m$ si $f(x) \ge m$ ; bornée si $m \le f(x) \le M$ (ou $|f(x)| \le K$).

---

## III. Exercices d'application & Corrigés
**Exercice :** Montrer que $f(x) = \dfrac{2x^{2} + 1}{x^{2} + 1}$ est bornée sur $\mathbb{R}$ (vérifier $1 \le f(x) < 2$).  
**Corrigé :** $f(x) = \dfrac{2(x^{2} + 1) - 1}{x^{2} + 1} = 2 - \dfrac{1}{x^{2} + 1}$. Comme $x^{2} + 1 \ge 1$, $0 < \dfrac{1}{x^{2} + 1} \le 1$, donc $-1 \le -\dfrac{1}{x^{2} + 1} < 0$, soit $1 \le f(x) < 2$. $f$ est bornée sur $\mathbb{R}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble de définition de $f + g$ est :  
A. $D_f \cup D_g$  
B. $D_f \cap D_g$  
C. $D_f \setminus D_g$  
D. $\mathbb{R}$  
*Réponse correcte :* B — $f(x)$ et $g(x)$ doivent exister simultanément.

**Question 2 :** Les fonctions $f(x) = \sqrt{x^{2}}$ et $g(x) = x$ sont égales sur :  
A. $\mathbb{R}$  
B. $[0 ; +\infty[$  
C. $]-\infty ; 0]$  
D. $\mathbb{R}^{*}$  
*Réponse correcte :* B — $\sqrt{x^{2}} = |x| = x$ pour $x \ge 0$.

**Question 3 :** La fonction $f(x) = \sin x$ est bornée sur $\mathbb{R}$ car :  
A. $-1 \le \sin x \le 1$  
B. $\sin x \ge 0$  
C. $\sin(0) = 0$  
D. Elle est périodique  
*Réponse correcte :* A — Minorée par $-1$ et majorée par $1$.

**Question 4 :** Quel est le domaine de $\dfrac{\sqrt{x}}{x - 2}$ ?  
A. $[0 ; +\infty[$  
B. $[0 ; 2[ \cup ]2 ; +\infty[$  
C. $]2 ; +\infty[$  
D. $\mathbb{R} \setminus \{2\}$  
*Réponse correcte :* B — $x \ge 0$ et $x \neq 2$.

**Question 5 :** Une fonction minorée par $3$ sur $I$ vérifie pour tout $x \in I$ :  
A. $f(x) \le 3$  
B. $f(x) \ge 3$  
C. $f(x) = 3$  
D. $f(3) = 0$  
*Réponse correcte :* B — Définition d'un minorant.

**Question 6 :** La restriction de $f$ à $I \subset D_f$ notée $f|_I$ a pour ensemble de définition :  
A. $D_f$  
B. $I$  
C. $\mathbb{R}$  
D. $D_f \setminus I$  
*Réponse correcte :* B — On restreint le domaine à $I$.

**Question 7 :** Si $f(x) = \dfrac{3}{x^{2} + 1}$, un majorant de $f$ sur $\mathbb{R}$ est :  
A. $0$  
B. $3$  
C. $1$  
D. $-3$  
*Réponse correcte :* B — $x^{2} + 1 \ge 1 \Rightarrow 0 < \dfrac{3}{x^{2} + 1} \le 3$.

**Question 8 :** Deux fonctions $f$ et $g$ ayant la même formule algébrique mais des domaines différents sont :  
A. Égales  
B. Différentes  
C. Opposées  
D. Inverses  
*Réponse correcte :* B — L'égalité exige $D_f = D_g$.
