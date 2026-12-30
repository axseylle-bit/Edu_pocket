# SÉQUENCE 29 : CALCUL INTÉGRAL (PARTIE A : PROPRIÉTÉS, CHANGEMENT AFFINE, IPP)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer toute intégrale définie** $\displaystyle\int_{a}^{b} f(x)\,dx$ et exploiter les propriétés (Chasles, linéarité, positivité, parité, périodicité).
2. **Maîtriser le changement de variable affine** et l'**intégration par parties (IPP)** (y compris double IPP).

---

## I. Activité préparatoire
Calculer $I = \displaystyle\int_{0}^{\pi} e^x \cos(x)\,dx$ en effectuant deux intégrations par parties successives.

---

## II. Cours structuré et Savoirs fondamentaux

- **Définition :** $\displaystyle\int_{a}^{b} f(x)\,dx = F(b) - F(a)$ ($F' = f$).
- **Propriétés :** Linéarité, relation de Chasles, positivité, parité ($\int_{-a}^{a} f = 2\int_0^a f$ si paire, $0$ si impaire), périodicité ($\int_{a}^{a+T} f = \int_0^T f$ si $T$-périodique).
- **IPP :** $\displaystyle\int_{a}^{b} u(x)v'(x)\,dx = \Big[u(x)v(x)\Big]_{a}^{b} - \int_{a}^{b} u'(x)v(x)\,dx$.
- **Changement de variable affine :** $t = ax + b \Rightarrow dt = a\,dx$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Double IPP et changement de variable
1. Résoudre l'activité préparatoire : $I = \displaystyle\int_{0}^{\pi} e^x \cos(x)\,dx$.
2. Calculer $J = \displaystyle\int_{0}^{1} \dfrac{x}{(2x + 1)^{2}}\,dx$ en posant $t = 2x + 1$.

**Corrigé :**
1. 1re IPP ($u = \cos x$, $v' = e^x$) :
   $I = \Big[e^x \cos x\Big]_{0}^{\pi} + \displaystyle\int_{0}^{\pi} e^x \sin x\,dx = (-e^{\pi} - 1) + \int_{0}^{\pi} e^x \sin x\,dx$.
   2e IPP ($u = \sin x$, $v' = e^x$) :
   $\displaystyle\int_{0}^{\pi} e^x \sin x\,dx = \Big[e^x \sin x\Big]_{0}^{\pi} - \int_{0}^{\pi} e^x \cos x\,dx = 0 - I$.
   D'où $I = -e^{\pi} - 1 - I \Leftrightarrow 2I = -(e^{\pi} + 1) \Leftrightarrow I = -\dfrac{e^{\pi} + 1}{2}$.
2. $t = 2x + 1 \Rightarrow x = \dfrac{t - 1}{2}$, $dx = \dfrac{dt}{2}$, bornes $1$ à $3$ :
   $$J = \dfrac{1}{4}\int_{1}^{3} \dfrac{t - 1}{t^{2}}\,dt = \dfrac{1}{4}\int_{1}^{3}\left(\dfrac{1}{t} - \dfrac{1}{t^{2}}\right)dt = \dfrac{1}{4}\left[\ln t + \dfrac{1}{t}\right]_{1}^{3} = \dfrac{1}{4}\left(\ln 3 + \dfrac{1}{3} - 1\right) = \dfrac{\ln 3}{4} - \dfrac{1}{6}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f$ est $2\pi$-périodique sur $\mathbb{R}$, alors $\displaystyle\int_{\pi}^{3\pi} f(x)\,dx$ vaut :  
A. $0$  
B. $\displaystyle\int_{0}^{2\pi} f(x)\,dx$  
C. $2\displaystyle\int_{0}^{\pi} f(x)\,dx$  
D. $\pi$  
*Réponse correcte :* B — *Explication :* L'intégrale d'une fonction $T$-périodique sur tout intervalle de longueur $T$ est constante.

**Question 2 :** Que vaut $\displaystyle\int_{1}^{e} \dfrac{\ln x}{x}\,dx$ ?  
A. $1$  
B. $\dfrac{1}{2}$  
C. $e$  
D. $\dfrac{e^{2}}{2}$  
*Réponse correcte :* B — *Explication :* $\dfrac{\ln x}{x} = u'(x)u(x)$ avec $u(x) = \ln x$, donc $\left[\dfrac{(\ln x)^{2}}{2}\right]_{1}^{e} = \dfrac{1}{2}$.
