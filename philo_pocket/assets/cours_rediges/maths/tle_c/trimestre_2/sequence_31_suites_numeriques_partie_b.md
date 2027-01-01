# SÉQUENCE 31 : LES SUITES NUMÉRIQUES (PARTIE B : IMAGE PAR UNE FONCTION, SUITES EXTRAITES, COMPARAISON)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer la limite de $f(u_n)$** par continuité et résoudre des suites récurrentes $u_{n+1} = f(u_n)$ (point fixe).
2. **Appliquer les théorèmes complémentaires** (majoration/minoration, suites extraites $u_{2n}, u_{2n+1}$, **suites adjacentes**).
3. **Utiliser les croissances comparées et théorèmes de comparaison** pour les suites.

---

## I. Activité préparatoire
Soient $(u_n)$ et $(v_n)$ deux suites telles que $(u_n)$ est croissante, $(v_n)$ est décroissante, et $\lim\limits_{n \to +\infty} (v_n - u_n) = 0$.
Montrer que $u_n \le v_n$ pour tout $n$ et que $(u_n)$ et $(v_n)$ convergent vers la même limite $\ell$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Image par une fonction continue :** Si $\lim u_n = \ell$ et $f$ continue en $\ell$, alors $\lim f(u_n) = f(\ell)$.
- **Suites adjacentes :** $(u_n)$ croissante, $(v_n)$ décroissante et $\lim(v_n - u_n) = 0 \Longrightarrow$ elles convergent vers la **même limite $\ell$**, et $\forall n,\; u_n \le \ell \le v_n$.
- **Suites extraites :** $(u_n)$ converge vers $\ell \Leftrightarrow (u_{2n})$ et $(u_{2n+1})$ convergent toutes deux vers $\ell$.
- **Croissances comparées :** Pour $q > 1$ et $\alpha > 0$, $\lim\limits_{n \to +\infty} \dfrac{q^n}{n^\alpha} = +\infty$ et $\lim\limits_{n \to +\infty} \dfrac{\ln n}{n^\alpha} = 0$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Suites extraites d'une suite récurrente décroissante de $f$
Soit $f(x) = \dfrac{1}{1 + x}$ sur $[0 ; +\infty[$, $u_0 = 0$ et $u_{n+1} = f(u_n)$.
1. Montrer que $f$ est décroissante sur $[0 ; +\infty[$, donc $f \circ f$ est croissante.
2. En déduire le sens de variation de $(u_{2n})$ et $(u_{2n+1})$ et montrer que $(u_n)$ converge vers le nombre d'or inversé $\ell = \dfrac{\sqrt{5} - 1}{2}$.

**Corrigé :**
1. $f'(x) = -\dfrac{1}{(1 + x)^{2}} < 0$ : $f$ est décroissante sur $[0 ; +\infty[$, donc la composée $g = f \circ f$ est croissante sur $[0 ; +\infty[$.
2. $u_0 = 0 \le u_2 = f(1) = \dfrac{1}{2}$ et $u_1 = 1 \ge u_3 = f\left(\dfrac{1}{2}\right) = \dfrac{2}{3}$. Comme $g$ est croissante, par récurrence, $(u_{2n})$ est **croissante** (majorée par $1$) et $(u_{2n+1})$ est **décroissante** (minorée par $0$).
   Elles convergent vers $\ell_1$ et $\ell_2$ solutions de $g(x) = x$, i.e. $\dfrac{1}{1 + \dfrac{1}{1+x}} = x \Leftrightarrow \dfrac{x + 1}{x + 2} = x \Leftrightarrow x^{2} + x - 1 = 0$.
   L'unique racine positive est $\ell = \dfrac{\sqrt{5} - 1}{2}$. Donc $\ell_1 = \ell_2 = \ell$, et $(u_n)$ converge vers $\dfrac{\sqrt{5} - 1}{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $(u_n)$ et $(v_n)$ sont adjacentes, alors elles :  
A. Divergent  
B. Convergent vers la même limite  
C. Sont constantes  
D. Convergent vers $0$  
*Réponse correcte :* B — *Explication :* Théorème des suites adjacentes.

**Question 2 :** Que vaut $\lim\limits_{n \to +\infty} \dfrac{n^{5}}{1{,}1^{n}}$ ?  
A. $+\infty$  
B. $1$  
C. $0$  
D. $1{,}1$  
*Réponse correcte :* C — *Explication :* $q = 1{,}1 > 1$ domine $n^{5}$.
