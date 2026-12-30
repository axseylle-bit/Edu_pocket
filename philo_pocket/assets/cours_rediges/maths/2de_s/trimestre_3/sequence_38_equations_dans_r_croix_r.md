# SÉQUENCE 38 : ÉQUATIONS ET SYSTÈMES DANS $\mathbb{R} \times \mathbb{R}$

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Résoudre un système linéaire de deux équations à deux inconnues** par substitution, combinaison linéaire ou méthode du **déterminant (Cramer)**.
2. **Discuter le nombre de solutions** à l'aide du déterminant $D = ab' - a'b$ (solution unique, aucune solution, infinité de solutions) et interpréter graphiquement (droites sécantes, parallèles, confondues).
3. **Résoudre des systèmes non linéaires simples** se ramenant au 1er degré par changement de variable.

---

## I. Activité préparatoire
On considère le système $\begin{cases} 2x + 3y = 13 \\ 5x - y = 7 \end{cases}$.
1. Calculer le déterminant $D = 2 \times (-1) - 3 \times 5$. Est-il nul ?
2. Résoudre ce système par combinaison ou substitution.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Système linéaire et déterminant
Soit le système $(S) : \begin{cases} ax + by = c \\ a'x + b'y = c' \end{cases}$ dont le déterminant principal est :
$$D = \begin{vmatrix} a & b \\ a' & b' \end{vmatrix} = ab' - a'b$$
- **Si $D \neq 0$ :** Le système admet un **unique couple solution** $(x ; y)$ (les deux droites sont **sécantes**) donné par les formules de Cramer :
  $$x = \dfrac{D_x}{D} = \dfrac{cb' - c'b}{ab' - a'b}, \qquad y = \dfrac{D_y}{D} = \dfrac{ac' - a'c}{ab' - a'b}$$
- **Si $D = 0$ :** Les deux droites ont la même direction :
  - si $D_x = 0$ et $D_y = 0$ (équations proportionnelles) : **infinité de solutions** (droites **confondues**) ;
  - sinon ($D_x \neq 0$ ou $D_y \neq 0$) : **aucune solution** ($S = \varnothing$, droites **strictement parallèles**).

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Méthode de Cramer et changement de variable
1. Résoudre par les déterminants : $\begin{cases} 3x + 2y = 12 \\ 4x - 3y = -1 \end{cases}$.
2. En posant $X = \dfrac{1}{x}$ et $Y = \dfrac{1}{y}$, résoudre : $\begin{cases} \dfrac{3}{x} + \dfrac{2}{y} = 12 \\ \dfrac{4}{x} - \dfrac{3}{y} = -1 \end{cases}$.

---

## Corrigés détaillés

### Exercice 1
1. $D = 3(-3) - 2(4) = -9 - 8 = -17 \neq 0$.  
   $D_x = 12(-3) - 2(-1) = -36 + 2 = -34 \Rightarrow x = \dfrac{-34}{-17} = 2$.  
   $D_y = 3(-1) - 12(4) = -3 - 48 = -51 \Rightarrow y = \dfrac{-51}{-17} = 3$.  
   $S = \{(2 ; 3)\}$.
2. On a $X = 2$ et $Y = 3$, donc $x = \dfrac{1}{2}$ et $y = \dfrac{1}{3}$. $S = \left\{\left(\dfrac{1}{2} ; \dfrac{1}{3}\right)\right\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le système $\begin{cases} 2x - y = 3 \\ 4x - 2y = 6 \end{cases}$ admet :  
A. Une solution unique  
B. Aucune solution  
C. Une infinité de solutions  
D. Deux solutions  
*Réponse correcte :* C — La seconde équation est $2$ fois la première (droites confondues).

**Question 2 :** Le système $\begin{cases} x + 2y = 5 \\ 2x + 4y = 7 \end{cases}$ admet :  
A. Une solution unique  
B. Aucune solution ($S = \varnothing$)  
C. Une infinité de solutions  
D. $(1 ; 2)$ comme solution  
*Réponse correcte :* B — $D = 0$ mais $5 \times 2 \neq 7$ (droites strictement parallèles).

**Question 3 :** Si $D = ab' - a'b \neq 0$, les deux droites associées sont :  
A. Parallèles  
B. Sécantes en un unique point  
C. Confondues  
D. Perpendiculaires  
*Réponse correcte :* B — Solution unique $(x ; y)$.

**Question 4 :** Que vaut $D$ pour $\begin{cases} 5x + 3y = 1 \\ 2x + 4y = 8 \end{cases}$ ?  
A. $14$  
B. $26$  
C. $-14$  
D. $20$  
*Réponse correcte :* A — $5 \times 4 - 3 \times 2 = 20 - 6 = 14$.

**Question 5 :** Pour résoudre $\begin{cases} 2\sqrt{x} + y = 7 \\ \sqrt{x} - y = 2 \end{cases}$, on pose :  
A. $X = x^{2}$  
B. $X = \sqrt{x} \ge 0$  
C. $X = \dfrac{1}{x}$  
D. $X = x + y$  
*Réponse correcte :* B — Changement de variable linéaire.

**Question 6 :** Dans l'inéquation $2x + y - 4 > 0$, l'ensemble des points $M(x ; y)$ est :  
A. Une droite  
B. Un demi-plan ouvert  
C. Un point  
D. Un segment  
*Réponse correcte :* B — Frontière la droite $2x + y - 4 = 0$.

**Question 7 :** Le couple $(3 ; -1)$ est solution de :  
A. $\begin{cases} x + y = 2 \\ x - y = 4 \end{cases}$  
B. $\begin{cases} x + y = 4 \\ x - y = 2 \end{cases}$  
C. $\begin{cases} 2x + y = 7 \\ x - y = 2 \end{cases}$  
D. $\begin{cases} x + 2y = 5 \\ x - y = 4 \end{cases}$  
*Réponse correcte :* A — $3 + (-1) = 2$ et $3 - (-1) = 4$.

**Question 8 :** Si $D_x = -24$ et $D = -6$, alors $x$ vaut :  
A. $-4$  
B. $4$  
C. $\dfrac{1}{4}$  
D. $144$  
*Réponse correcte :* B — $x = \dfrac{-24}{-6} = 4$.
