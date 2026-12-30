# TP 11 : SUITES ET FONCTIONS DÉFINIES PAR UNE INTÉGRALE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Dériver et étudier une fonction définie par une intégrale** $F(x) = \displaystyle\int_{a}^{u(x)} f(t)\,dt$ ($F'(x) = u'(x)f(u(x))$).
2. **Combiner suites d'intégrales et fonctions intégrales** (limites, équivalents simples, inégalités).

---

## I. Activité préparatoire
Soit $F(x) = \displaystyle\int_{x}^{2x} \dfrac{dt}{t}$ pour $x > 0$.
1. Calculer $F'(x)$ sans calculer l'intégrale.
2. En déduire que $F$ est constante sur $]0 ; +\infty[$ et trouver sa valeur.

---

## II. Savoir-faire essentiels

- **Dérivation :** Pour $H(x) = \displaystyle\int_{u(x)}^{v(x)} f(t)\,dt$ ($f$ continue, $u, v$ dérivables) :
  $$H'(x) = v'(x)f(v(x)) - u'(x)f(u(x))$$
- **Encadrement d'une fonction intégrale :** utiliser l'inégalité de la moyenne sur $[a ; x]$ pour déterminer $\lim\limits_{x \to +\infty} F(x)$ ou $\lim\limits_{x \to 0^{+}} F(x)$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Étude de $F(x) = \displaystyle\int_{x}^{x^{2}} \dfrac{dt}{\ln t}$ ($x > 1$)
Soit $F(x) = \displaystyle\int_{x}^{x^{2}} \dfrac{dt}{\ln t}$ définie sur $]1 ; +\infty[$.
1. Calculer $F'(x)$ et étudier le sens de variation de $F$ sur $]1 ; +\infty[$.
2. Montrer que pour tout $x > 1$, $\dfrac{x^{2} - x}{2\,\ln x} \le F(x) \le \dfrac{x^{2} - x}{\ln x}$ et en déduire $\lim\limits_{x \to +\infty} F(x)$.

**Corrigé :**
1. Sur $]1 ; +\infty[$, $t \mapsto \dfrac{1}{\ln t}$ est continue :
   $$F'(x) = 2x \cdot \dfrac{1}{\ln(x^{2})} - 1 \cdot \dfrac{1}{\ln x} = \dfrac{2x}{2\,\ln x} - \dfrac{1}{\ln x} = \dfrac{x - 1}{\ln x} > 0$$
   Donc $F$ est strictement croissante sur $]1 ; +\infty[$.
2. Pour $t \in [x ; x^{2}]$ ($x > 1$), $\ln x \le \ln t \le \ln(x^{2}) = 2\,\ln x$, d'où :
   $$\dfrac{1}{2\,\ln x} \le \dfrac{1}{\ln t} \le \dfrac{1}{\ln x}$$
   En intégrant sur $[x ; x^{2}]$ (de longueur $x^{2} - x$) :
   $$\dfrac{x^{2} - x}{2\,\ln x} \le F(x) \le \dfrac{x^{2} - x}{\ln x}$$
   Or $\lim\limits_{x \to +\infty} \dfrac{x^{2} - x}{2\,\ln x} = +\infty$, donc par comparaison $\lim\limits_{x \to +\infty} F(x) = +\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $F(x) = \displaystyle\int_{0}^{3x} \cos(t^{2})\,dt$ sur $\mathbb{R}$ est :  
A. $\cos(9x^{2})$  
B. $3\cos(9x^{2})$  
C. $3\cos(3x^{2})$  
D. $-6x\sin(9x^{2})$  
*Réponse correcte :* B — *Explication :* $(3x)'\cos((3x)^{2}) = 3\cos(9x^{2})$.

**Question 2 :** Si $F(x) = \displaystyle\int_{1}^{x} \dfrac{e^t}{t}\,dt$ ($x > 0$), alors $F'(x)$ vaut :  
A. $\dfrac{e^x}{x}$  
B. $\dfrac{e^x(x - 1)}{x^{2}}$  
C. $\ln(x)e^x$  
D. $e^x$  
*Réponse correcte :* A — *Explication :* $F'(x) = f(x) = \dfrac{e^x}{x}$.
