# SÉQUENCE 17 : FONCTIONS (PARTIE H : ÉTUDE DE LA FONCTION $\ln$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Connaître les limites de référence de $\ln$** ($\lim\limits_{x \to 0^{+}} \ln x = -\infty$, $\lim\limits_{x \to +\infty} \ln x = +\infty$) et les croissances comparées ($\lim\limits_{x \to +\infty} \dfrac{\ln x}{x} = 0$, $\lim\limits_{x \to 0^{+}} x\,\ln x = 0$).
2. **Dériver une fonction comportant $\ln x$**, dresser son tableau de variation et tracer sa courbe.

---

## I. Activité préparatoire
On considère la fonction $\ln$ sur $]0 ; +\infty[$.
1. Quel est le signe de sa dérivée $(\ln x)' = \dfrac{1}{x}$ sur $]0 ; +\infty[$ ?
2. En déduire le sens de variation de $\ln$ et l'équation de la tangente à sa courbe au point d'abscisse $1$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Limites et croissances comparées
- $\lim\limits_{x \to 0^{+}} \ln(x) = -\infty$ (asymptote verticale $x = 0$).
- $\lim\limits_{x \to +\infty} \ln(x) = +\infty$.
- **Croissances comparées :** $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x} = 0$ et $\lim\limits_{x \to 0^{+}} x\,\ln(x) = 0$.

### B. Dérivée, variations et courbe de $\ln$
- Sur $]0 ; +\infty[$, $(\ln x)' = \dfrac{1}{x} > 0$ : $\ln$ est **strictement croissante** sur $]0 ; +\infty[$.
- **Tangentes remarquables :** en $x = 1$, $y = x - 1$ ; en $x = e$, $y = \dfrac{1}{e}x$.
- **Dérivée composée :** si $u > 0$ et dérivable sur $I$, alors $(\ln(u))' = \dfrac{u'}{u}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude d'une fonction avec $\ln x$
Soit $f(x) = x - 3\,\ln(x)$ définie sur $]0 ; +\infty[$.
1. Calculer $\lim\limits_{x \to 0^{+}} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$ sur $]0 ; +\infty[$.

**Corrigé :**
1. En $0^{+}$ : $\lim\limits_{x \to 0^{+}} \ln(x) = -\infty \Rightarrow \lim\limits_{x \to 0^{+}} (-3\,\ln x) = +\infty$, donc $\lim\limits_{x \to 0^{+}} f(x) = +\infty$.
   En $+\infty$ : $f(x) = x\left(1 - 3\,\dfrac{\ln x}{x}\right)$. Comme $\lim\limits_{x \to +\infty} \dfrac{\ln x}{x} = 0$, $\lim\limits_{x \to +\infty} f(x) = +\infty$.
2. $f'(x) = 1 - \dfrac{3}{x} = \dfrac{x - 3}{x}$. Comme $x > 0$, $f'(x)$ a le signe de $x - 3$ :
   - Sur $]0 ; 3]$, $f'(x) \le 0$ : $f$ est décroissante.
   - Sur $[3 ; +\infty[$, $f'(x) \ge 0$ : $f$ est croissante.
   Minimum en $x = 3$ : $f(3) = 3 - 3\,\ln(3)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La limite $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x}$ vaut :  
A. $+\infty$  
B. $1$  
C. $0$  
D. $-\infty$  
*Réponse correcte :* C — *Explication :* En $+\infty$, $x$ croît beaucoup plus vite que $\ln(x)$.

**Question 2 :** La dérivée de $f(x) = x + 2\,\ln(x)$ sur $]0 ; +\infty[$ est :  
A. $1 + \dfrac{2}{x}$  
B. $1 + 2x$  
C. $\dfrac{2}{x}$  
D. $1 - \dfrac{2}{x^{2}}$  
*Réponse correcte :* A — *Explication :* $(x)' = 1$ et $(2\,\ln x)' = \dfrac{2}{x}$.
