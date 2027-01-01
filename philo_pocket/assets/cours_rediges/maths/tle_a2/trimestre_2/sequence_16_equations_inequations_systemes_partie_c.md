# SÉQUENCE 16 : ÉQUATIONS, INÉQUATIONS ET SYSTÈMES (PARTIE C : TD ÉQUATIONS ET INÉQUATIONS AVEC $\ln$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Poser le domaine de validité ($D_E$)** d'une équation ou inéquation comportant $\ln$ ($u(x) > 0$).
2. **Résoudre des équations et inéquations** du type $\ln(u(x)) = \ln(v(x))$, $\ln(u(x)) = k$, $\ln(u(x)) \le k$ et des équations du 2nd degré en $\ln(x)$.

---

## I. Activité préparatoire
On cherche à résoudre $\ln(x + 3) = \ln(2x - 1)$.
1. Pour quelles valeurs de $x$ a-t-on à la fois $x + 3 > 0$ et $2x - 1 > 0$ ?
2. Résoudre l'équation sur cet intervalle.

---

## II. Rappel de méthode

Sur le domaine de validité $D_E$ (où tous les arguments des $\ln$ sont strictement positifs) :
- $\ln(a) = \ln(b) \Longleftrightarrow a = b$ ;
- $\ln(a) = k \Longleftrightarrow a = e^k$ (en particulier $\ln(a) = 0 \Longleftrightarrow a = 1$ et $\ln(a) = 1 \Longleftrightarrow a = e$) ;
- $\ln(a) < \ln(b) \Longleftrightarrow a < b$ et $\ln(a) \le k \Longleftrightarrow a \le e^k$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Équations et inéquations avec $\ln$
Résoudre dans $\mathbb{R}$ :
1. $\ln(2x - 4) = 0$
2. $\ln(x) + \ln(x - 3) = \ln(4)$
3. $\ln(3x - 1) > \ln(x + 5)$

**Corrigé :**
1. $D_E = ]2 ; +\infty[$. $\ln(2x - 4) = \ln(1) \Leftrightarrow 2x - 4 = 1 \Leftrightarrow x = \dfrac{5}{2} \in D_E$. Donc $S = \left\{\dfrac{5}{2}\right\}$.
2. $D_E = ]3 ; +\infty[$. $\ln(x(x - 3)) = \ln(4) \Leftrightarrow x^{2} - 3x - 4 = 0$.
   $\Delta = 9 + 16 = 25 \Rightarrow x_1 = -1$ (rejeté car $-1 \notin D_E$) et $x_2 = 4 \in D_E$. Donc $S = \{4\}$.
3. $D_E = ]\dfrac{1}{3} ; +\infty[$. $3x - 1 > x + 5 \Leftrightarrow 2x > 6 \Leftrightarrow x > 3$. Donc $S = ]3 ; +\infty[$.

### Exercice 2 : Changement de variable
Résoudre dans $]0 ; +\infty[$ : $2(\ln x)^{2} - 5\,\ln x + 2 = 0$.

**Corrigé :**
On pose $X = \ln x$ : $2X^{2} - 5X + 2 = 0$, $\Delta = 25 - 16 = 9 \Rightarrow X_1 = \dfrac{1}{2}$ et $X_2 = 2$.
- $\ln x = \dfrac{1}{2} \Leftrightarrow x = e^{\dfrac{1}{2}} = \sqrt{e}$ ;
- $\ln x = 2 \Leftrightarrow x = e^{2}$.
Donc $S = \{\sqrt{e} ; e^{2}\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation $\ln(x) = -2$ a pour solution dans $\mathbb{R}$ :  
A. $\varnothing$  
B. $e^{-2}$  
C. $-e^{2}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — *Explication :* $\ln(x) = k \Leftrightarrow x = e^k$, donc $x = e^{-2} > 0$.

**Question 2 :** L'ensemble des solutions de $\ln(x) \ge 0$ est :  
A. $[0 ; +\infty[$  
B. $[1 ; +\infty[$  
C. $]0 ; 1]$  
D. $\mathbb{R}$  
*Réponse correcte :* B — *Explication :* $\ln(x) \ge \ln(1) \Leftrightarrow x \ge 1$.
