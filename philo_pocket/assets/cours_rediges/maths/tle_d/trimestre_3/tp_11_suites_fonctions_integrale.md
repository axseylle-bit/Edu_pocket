# TP 11 : SUITES DÉFINIES ET FONCTIONS DÉFINIES PAR UNE INTÉGRALE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Étudier une suite d'intégrales** $I_n = \displaystyle\int_{a}^{b} f_n(x)\,dx$ (positivité, monotonie via $I_{n+1} - I_n$, relation de récurrence par IPP, encadrement et limite).
2. **Conduire l'étude complète d'une fonction définie par une intégrale** $F(x) = \displaystyle\int_{a}^{x} f(t)\,dt$ (dérivée, variations, limites par encadrement).

---

## I. Activité préparatoire
On pose pour tout $n \in \mathbb{N}$ : $I_n = \displaystyle\int_{0}^{1} x^n e^{-x}\,dx$.
1. Quel est le signe de $I_n$ pour tout $n \in \mathbb{N}$ ?
2. En comparant $x^{n+1}e^{-x}$ et $x^n e^{-x}$ sur $[0 ; 1]$, montrer que $(I_n)$ est décroissante.

---

## II. Méthodes d'étude des suites d'intégrales

Pour une suite $I_n = \displaystyle\int_{a}^{b} f_n(x)\,dx$ ($a < b$) :
1. **Signe et monotonie :**
   - Si $f_n(x) \ge 0$ sur $[a ; b]$, alors $I_n \ge 0$.
   - On étudie le signe de $f_{n+1}(x) - f_n(x)$ sur $[a ; b]$ pour en déduire le signe de $I_{n+1} - I_n = \displaystyle\int_{a}^{b} (f_{n+1}(x) - f_n(x))\,dx$.
2. **Relation de récurrence :** souvent obtenue par **intégration par parties (IPP)** reliant $I_{n+1}$ et $I_n$.
3. **Convergence et limite :**
   - Par le théorème de convergence monotone (ex. décroissante et minorée par $0$).
   - Par **encadrement** de $f_n(x)$ sur $[a ; b]$ suivi de l'inégalité de la moyenne et du théorème des gendarmes.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Suite d'intégrales (IPP et limite)
Pour tout $n \in \mathbb{N}$, on pose $I_n = \displaystyle\int_{0}^{1} \dfrac{x^n}{1 + x}\,dx$.
1. Montrer que pour tout $n \in \mathbb{N}$, $0 \le I_n \le \dfrac{1}{n + 1}$ et en déduire $\lim\limits_{n \to +\infty} I_n$.
2. Calculer $I_0$, puis calculer $I_n + I_{n+1}$ pour tout $n \in \mathbb{N}$ et en déduire $I_1$.

**Corrigé :**
1. Pour tout $x \in [0 ; 1]$, $1 \le 1 + x \le 2 \Rightarrow \dfrac{1}{2} \le \dfrac{1}{1 + x} \le 1 \Rightarrow 0 \le \dfrac{x^n}{1 + x} \le x^n$.
   En intégrant sur $[0 ; 1]$ :
   $$0 \le I_n \le \int_{0}^{1} x^n\,dx = \left[\dfrac{x^{n+1}}{n + 1}\right]_{0}^{1} = \dfrac{1}{n + 1}$$
   Comme $\lim\limits_{n \to +\infty} \dfrac{1}{n + 1} = 0$, par le théorème des gendarmes, **$\lim\limits_{n \to +\infty} I_n = 0$**.
2. $I_0 = \displaystyle\int_{0}^{1} \dfrac{1}{1 + x}\,dx = \Big[\ln(1 + x)\Big]_{0}^{1} = \ln(2)$.
   $I_n + I_{n+1} = \displaystyle\int_{0}^{1} \dfrac{x^n + x^{n+1}}{1 + x}\,dx = \int_{0}^{1} \dfrac{x^n(1 + x)}{1 + x}\,dx = \int_{0}^{1} x^n\,dx = \dfrac{1}{n + 1}$.
   Pour $n = 0$ : $I_0 + I_1 = 1 \Rightarrow I_1 = 1 - \ln(2)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $I_n = \displaystyle\int_{0}^{1} x^n e^x\,dx$, on a sur $[0 ; 1]$ l'encadrement $x^n \le x^n e^x \le e\,x^n$. Alors $I_n$ est majoré par :  
A. $\dfrac{e}{n}$  
B. $\dfrac{e}{n + 1}$  
C. $e$  
D. $\dfrac{1}{n + 1}$  
*Réponse correcte :* B — *Explication :* $\displaystyle\int_{0}^{1} e\,x^n\,dx = \dfrac{e}{n + 1}$.

**Question 2 :** Sur $[0 ; 1]$, $x^{n+1} \le x^n$, donc la suite $J_n = \displaystyle\int_{0}^{1} \dfrac{x^n}{1 + x^{2}}\,dx$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Négative  
*Réponse correcte :* B — *Explication :* $J_{n+1} - J_n = \displaystyle\int_{0}^{1} \dfrac{x^{n+1} - x^n}{1 + x^{2}}\,dx \le 0$.
