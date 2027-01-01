# SÉQUENCE 25 : SUITES NUMÉRIQUES (PARTIE A : CONVERGENCE, OPÉRATIONS, SUITES ARITHMÉTICO-GÉOMÉTRIQUES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir la convergence et la divergence** d'une suite et appliquer les **opérations sur les limites de suites**.
2. **Étudier complètement une suite arithmético-géométrique** $u_{n+1} = au_n + b$ ($a \neq 1$) via la suite auxiliaire $v_n = u_n - \ell$.

---

## I. Activité préparatoire
Soit $u_0 = 2$ et $u_{n+1} = \dfrac{1}{4}u_n + 3$.
1. Résoudre l'équation $\ell = \dfrac{1}{4}\ell + 3$.
2. Montrer que $v_n = u_n - \ell$ est une suite géométrique et en déduire $\lim\limits_{n \to +\infty} u_n$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Limite d'une suite :** $(u_n)$ converge vers $\ell \in \mathbb{R}$ si $\lim\limits_{n \to +\infty} u_n = \ell$ (unicité de la limite). Sinon elle diverge.
- **Opérations :** Somme, produit, quotient (si dénominateur non nul à partir d'un certain rang et limite non nulle).
- **Suite arithmético-géométrique ($u_{n+1} = a u_n + b$, $a \neq 1$) :**
  1. Chercher le point fixe $\ell$ solution de $\ell = a\ell + b \Rightarrow \ell = \dfrac{b}{1 - a}$.
  2. Poser $v_n = u_n - \ell$ : alors $v_{n+1} = a v_n$ (suite géométrique de raison $a$).
  3. Exprimer $v_n = v_0 a^n$, puis $u_n = \ell + (u_0 - \ell)a^n$. Si $|a| < 1$, $(u_n)$ converge vers $\ell$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Suite homographique ramenée à une suite arithmético-géométrique
Soit $u_0 = 2$ et $u_{n+1} = \dfrac{2u_n}{u_n + 1}$ (on admet $u_n > 0$ pour tout $n$). On pose $w_n = \dfrac{1}{u_n}$.
1. Montrer que $(w_n)$ est arithmético-géométrique : $w_{n+1} = \dfrac{1}{2}w_n + \dfrac{1}{2}$.
2. Exprimer $w_n$ puis $u_n$ en fonction de $n$, et trouver $\lim\limits_{n \to +\infty} u_n$.

**Corrigé :**
1. $w_{n+1} = \dfrac{u_n + 1}{2u_n} = \dfrac{1}{2} + \dfrac{1}{2u_n} = \dfrac{1}{2}w_n + \dfrac{1}{2}$.
2. Point fixe : $\ell = \dfrac{1}{2}\ell + \dfrac{1}{2} \Rightarrow \ell = 1$.
   Soit $z_n = w_n - 1$ : $z_{n+1} = \dfrac{1}{2}z_n$, avec $z_0 = \dfrac{1}{2} - 1 = -\dfrac{1}{2}$.
   Donc $z_n = -\dfrac{1}{2^{n+1}}$, $w_n = 1 - \dfrac{1}{2^{n+1}}$, et $u_n = \dfrac{1}{1 - \dfrac{1}{2^{n+1}}} \xrightarrow[n \to +\infty]{} 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $u_{n+1} = 0{,}5\,u_n + 4$ ($u_0 = 1$), la limite $\lim\limits_{n \to +\infty} u_n$ vaut :  
A. $4$  
B. $8$  
C. $2$  
D. $+\infty$  
*Réponse correcte :* B — *Explication :* $|0{,}5| < 1$, donc $(u_n)$ converge vers $\ell = \dfrac{4}{1 - 0{,}5} = 8$.

**Question 2 :** La suite $u_n = \dfrac{(-1)^n}{n^{2} + 1}$ converge vers :  
A. $1$  
B. $-1$  
C. $0$  
D. Elle diverge  
*Réponse correcte :* C — *Explication :* $|u_n| = \dfrac{1}{n^{2} + 1} \to 0$.
