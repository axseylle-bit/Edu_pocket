# SÉQUENCE 23 : SUITES NUMÉRIQUES (PARTIE C : LIMITES DE SUITES ET ÉCRITURE DÉCIMALE ILLIMITÉE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Déterminer la limite des suites usuelles** ($n$, $n^2$, $\dfrac{1}{n}$, $q^n$ selon la raison $q$).
2. **Retrouver la valeur rationnelle d'une écriture décimale illimitée périodique** en utilisant la limite de la somme d'une suite géométrique de raison $q \in ]0 ; 1[$.

---

## I. Activité préparatoire
On écrit $0{,}333\dots = \dfrac{3}{10} + \dfrac{3}{10^{2}} + \dfrac{3}{10^{3}} + \dots$
1. Poser $S_n = \sum_{k=1}^{n} \dfrac{3}{10^{k}}$ et reconnaître la somme des $n$ premiers termes d'une suite géométrique.
2. Calculer $S_n$ en fonction de $n$, puis déterminer $\lim\limits_{n \to +\infty} S_n$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Limites de suites particulières
- $\lim\limits_{n \to +\infty} n = +\infty$, $\lim\limits_{n \to +\infty} n^{2} = +\infty$, $\lim\limits_{n \to +\infty} \dfrac{1}{n} = 0$, $\lim\limits_{n \to +\infty} \dfrac{1}{n^{2}} = 0$.
- **Suite géométrique $u_n = q^n$ :**
  - Si $q > 1$ : $\lim\limits_{n \to +\infty} q^n = +\infty$ (suite divergente).
  - Si $-1 < q < 1$ : $\lim\limits_{n \to +\infty} q^n = 0$ (suite convergente vers $0$).
  - Si $q = 1$ : $q^n = 1$ (converge vers $1$). Si $q \le -1$ : pas de limite (divergente).

### B. Application à l'écriture décimale illimitée
Soit un nombre décimal périodique $0{,}\overline{a_1 a_2 \dots a_k} = \dfrac{N}{10^k} + \dfrac{N}{10^{2k}} + \dfrac{N}{10^{3k}} + \dots$ où $N$ est l'entier formé par les $k$ chiffres de la période.
La somme partielle $S_n$ est la somme d'une suite géométrique de premier terme $\dfrac{N}{10^k}$ et de raison $q = \dfrac{1}{10^k} \in ]0 ; 1[$ :
$$S_n = \dfrac{N}{10^k} \times \dfrac{1 - \left(\dfrac{1}{10^k}\right)^n}{1 - \dfrac{1}{10^k}} \xrightarrow[n \to +\infty]{} \dfrac{\dfrac{N}{10}^k}{1 - \dfrac{1}{10}^k} = \dfrac{N}{10^k - 1}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Limites de suites
Déterminer la limite quand $n \to +\infty$ de :
1. $u_n = 5 - 3 \times (0{,}4)^n$
2. $v_n = \dfrac{3n^{2} + 2n}{n^{2} + 1}$

**Corrigé :**
1. Comme $-1 < 0{,}4 < 1$, $\lim\limits_{n \to +\infty} (0{,}4)^n = 0$, donc $\lim\limits_{n \to +\infty} u_n = 5$.
2. $\lim\limits_{n \to +\infty} v_n = \lim\limits_{n \to +\infty} \dfrac{3n^{2}}{n^{2}} = 3$.

### Exercice 2 : Application à $0{,}454545\dots$
À l'aide d'une suite géométrique, retrouver la fraction irréductible égale à $x = 0{,}\overline{45}$.

**Corrigé :**
$x = \lim\limits_{n \to +\infty} S_n$ où $S_n = \dfrac{45}{100} + \dfrac{45}{100^{2}} + \dots + \dfrac{45}{100^{n}}$.
Premier terme $u_1 = \dfrac{45}{100}$, raison $q = \dfrac{1}{100} \in ]0 ; 1[$ :
$$x = \dfrac{\dfrac{45}{100}}{1 - \dfrac{1}{100}} = \dfrac{45}{99} = \dfrac{5}{11}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La suite $u_n = 2 + (1{,}2)^n$ tend en $+\infty$ vers :  
A. $2$  
B. $0$  
C. $+\infty$  
D. $3{,}2$  
*Réponse correcte :* C — *Explication :* Comme $1{,}2 > 1$, $\lim\limits_{n \to +\infty} (1{,}2)^n = +\infty$.

**Question 2 :** Par la formule des suites géométriques, $0{,}\overline{12}$ est égal à :  
A. $\dfrac{12}{100}$  
B. $\dfrac{12}{99} = \dfrac{4}{33}$  
C. $\dfrac{12}{9}$  
D. $\dfrac{1}{12}$  
*Réponse correcte :* B — *Explication :* $N = 12$ et $k = 2$, donc $\dfrac{12}{10^{2} - 1} = \dfrac{12}{99} = \dfrac{4}{33}$.
