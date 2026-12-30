# SÉQUENCE 27 : SUITES NUMÉRIQUES (PARTIE E : SUITE $n \mapsto 2^n$ ET FONCTION $x \mapsto 2^x$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Étudier la suite géométrique $u_n = 2^n$** (croissance exponentielle, divergence vers $+\infty$, somme $1 + 2 + \dots + 2^n = 2^{n+1} - 1$).
2. **Définir et étudier la fonction exponentielle de base $2$** : $f(x) = 2^x = e^{x\,\ln 2}$ sur $\mathbb{R}$ (dérivée, limites, variations).

---

## I. Activité préparatoire
Une culture de bactéries double toutes les heures. À l'instant $t = 0$, il y a $1$ unité ($u_0 = 1$).
1. Calculer le nombre d'unités pour $n = 1, 2, 3, 5, 10$.
2. À partir de quelle heure $n$ dépasse-t-on $1\,000$ unités ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. La suite $u_n = 2^n$
- $(u_n)$ est une **suite géométrique** de premier terme $u_0 = 1$ et de raison $q = 2 > 1$.
- Elle est strictement croissante et $\lim\limits_{n \to +\infty} 2^n = +\infty$.
- **Somme des puissances de $2$ :** $1 + 2 + 2^{2} + \dots + 2^{n} = 2^{n+1} - 1$.

### B. La fonction $x \mapsto 2^x$ (et plus généralement $x \mapsto a^x$ pour $a > 0$)
Pour tout réel $x \in \mathbb{R}$, on définit :
$$2^x = e^{x\,\ln 2}$$
- **Positivité :** Pour tout $x \in \mathbb{R}$, $2^x > 0$.
- **Propriétés algébriques :** $2^{x+y} = 2^x \times 2^y$, $2^{-x} = \dfrac{1}{2^x}$, $(2^x)^y = 2^{xy}$.
- **Dérivée :** La fonction $f(x) = 2^x$ est dérivable sur $\mathbb{R}$ et :
  $$(2^x)' = (\ln 2) \cdot 2^x > 0$$
  Elle est donc **strictement croissante** sur $\mathbb{R}$.
- **Limites :** $\lim\limits_{x \to -\infty} 2^x = 0$ (asymptote horizontale $y = 0$) et $\lim\limits_{x \to +\infty} 2^x = +\infty$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $f(x) = 2^x$ et équations
1. Résoudre dans $\mathbb{R}$ l'équation $2^{x} = 10$ et l'inéquation $2^{x} \ge 32$.
2. Calculer la dérivée de $g(x) = x \cdot 2^{x}$ sur $\mathbb{R}$.

**Corrigé :**
1. - $2^{x} = 10 \Leftrightarrow e^{x\,\ln 2} = 10 \Leftrightarrow x\,\ln 2 = \ln 10 \Leftrightarrow x = \dfrac{\ln 10}{\ln 2} \approx 3{,}32$.
   - $2^{x} \ge 32 \Leftrightarrow 2^{x} \ge 2^{5} \Leftrightarrow x \ge 5$, soit $S = [5 ; +\infty[$.
2. $g'(x) = 1 \cdot 2^{x} + x \cdot (\ln 2)\,2^{x} = (1 + x\,\ln 2)\,2^{x}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout réel $x$, $2^x$ s'écrit à l'aide de l'exponentielle :  
A. $e^{2x}$  
B. $e^{x\,\ln 2}$  
C. $2e^x$  
D. $\ln(2^x)$  
*Réponse correcte :* B — *Explication :* Par définition, $a^x = e^{x\,\ln a}$ pour $a > 0$.

**Question 2 :** La dérivée de $f(x) = 2^x$ est :  
A. $x \cdot 2^{x-1}$  
B. $2^x$  
C. $(\ln 2) \cdot 2^x$  
D. $\dfrac{2^x}{\ln 2}$  
*Réponse correcte :* C — *Explication :* $\left(e^{x\,\ln 2}\right)' = (\ln 2)\,e^{x\,\ln 2} = (\ln 2)\,2^x$.
