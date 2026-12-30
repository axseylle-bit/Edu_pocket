# TP 5 : SUITE DÉFINIE PAR UNE INTÉGRALE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Étudier une suite d'intégrales** $I_n = \displaystyle\int_{a}^{b} f_n(x)\,dx$ (signe, monotonie, encadrement, convergence et limite).
2. **Établir une relation de récurrence** (par intégration par parties ou manipulation algébrique) pour calculer $I_n$ ou sa limite (type intégrales de Wallis).

---

## I. Activité préparatoire
Pour tout $n \in \mathbb{N}$, on pose $I_n = \displaystyle\int_{0}^{1} x^n e^{1 - x}\,dx$.
1. Calculer $I_0$.
2. À l'aide d'une intégration par parties, montrer que pour tout $n \in \mathbb{N}$, $I_{n+1} = (n + 1)I_n - 1$.

---

## II. Méthodes pour les suites d'intégrales

- **Positivité / Monotonie :** Comparer les intégrandes $f_n(x)$ sur $[a ; b]$ (pour $a < b$).
- **Encadrement :** Encadrer la partie indépendante de $n$ entre deux constantes $m$ et $M$ sur $[a ; b]$, puis intégrer pour obtenir $m \int_a^b g_n(x)\,dx \le I_n \le M \int_a^b g_n(x)\,dx$.
- **Relation de récurrence :** Utiliser une **IPP** (en dérivant $x^n$ ou $\sin^n x$ / $\cos^n x$, ou en intégrant $x^n$ selon le cas).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Intégrale avec $\ln$ et convergence
Pour tout $n \in \mathbb{N}^{*}$, on pose $I_n = \displaystyle\int_{1}^{e} x(\ln x)^{n}\,dx$.
1. Montrer que pour tout $n \ge 1$, $0 \le I_n \le \dfrac{e^{2} - 1}{2}$ et que $(I_n)$ est décroissante.
2. À l'aide d'une intégration par parties, montrer que $2I_{n+1} + (n + 1)I_n = e^{2}$ pour tout $n \ge 1$.
3. En déduire $\lim\limits_{n \to +\infty} I_n$ et $\lim\limits_{n \to +\infty} n I_n$.

**Corrigé :**
1. Sur $[1 ; e]$, $0 \le \ln(x) \le 1$, donc $0 \le x(\ln x)^{n+1} \le x(\ln x)^{n} \le x$.
   En intégrant sur $[1 ; e]$ : $0 \le I_{n+1} \le I_n \le \displaystyle\int_{1}^{e} x\,dx = \dfrac{e^{2} - 1}{2}$. Donc $(I_n)$ est décroissante et minorée par $0$.
2. On pose $u(x) = (\ln x)^{n+1} \Rightarrow u'(x) = (n + 1)\dfrac{(\ln x)^n}{x}$, et $v'(x) = x \Rightarrow v(x) = \dfrac{x^{2}}{2}$ :
   $$I_{n+1} = \left[\dfrac{x^{2}}{2}(\ln x)^{n+1}\right]_{1}^{e} - \dfrac{n + 1}{2}\int_{1}^{e} x(\ln x)^{n}\,dx = \dfrac{e^{2}}{2} - \dfrac{n + 1}{2}I_n \Longleftrightarrow 2I_{n+1} + (n + 1)I_n = e^{2}$$
3. Comme $I_{n+1} \ge 0$, $(n + 1)I_n \le e^{2} \Rightarrow 0 \le I_n \le \dfrac{e^{2}}{n + 1} \xrightarrow[n \to +\infty]{} 0$. Donc $\lim\limits_{n \to +\infty} I_n = 0$.
   De plus, $2I_{n+1} \to 0$, donc $(n + 1)I_n \to e^{2}$, d'où $\lim\limits_{n \to +\infty} n I_n = e^{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $I_n = \displaystyle\int_{0}^{1} \dfrac{x^n}{1 + x^{2}}\,dx$, un majorant simple de $I_n$ sur $[0 ; 1]$ est :  
A. $\dfrac{1}{n}$  
B. $\dfrac{1}{n + 1}$  
C. $1$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — *Explication :* $1 + x^{2} \ge 1 \Rightarrow \dfrac{x^n}{1 + x^{2}} \le x^n$, et $\displaystyle\int_{0}^{1} x^n\,dx = \dfrac{1}{n + 1}$.

**Question 2 :** Si $(I_n)$ vérifie $I_n > 0$ et $I_{n+1} \le \dfrac{1}{2}I_n$ pour tout $n \in \mathbb{N}$, alors $\lim\limits_{n \to +\infty} I_n$ vaut :  
A. $1$  
B. $0$  
C. $+\infty$  
D. $I_0$  
*Réponse correcte :* B — *Explication :* $0 < I_n \le \left(\dfrac{1}{2}\right)^n I_0 \to 0$.
