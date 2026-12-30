# SÉQUENCE 42 : SYSTÈMES D'ÉQUATIONS LINÉAIRES (PIVOT DE GAUSS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Résoudre un système linéaire de $3$ équations à $3$ inconnues** par la méthode du pivot de Gauss.
2. **Triangulariser un système** à l'aide d'opérations élémentaires conservant l'équivalence.
3. **Reconnaître les trois cas possibles** : solution unique, aucune solution (système incompatible), ou infinité de solutions.

---

## I. Activité préparatoire
Résoudre par remontée le système triangulaire suivant :
$$\begin{cases} x + y - z = 2 \\ 2y + z = 7 \\ 3z = 9 \end{cases}$$
Pourquoi cette forme triangulaire rend-elle la résolution immédiate ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Opérations élémentaires sur les lignes
On obtient un système équivalent (mêmes solutions) en effectuant :
- L'échange de deux lignes : $L_i \leftrightarrow L_j$.
- La multiplication d'une ligne par un réel non nul : $L_i \leftarrow \lambda L_i$ ($\lambda \neq 0$).
- L'ajout d'un multiple d'une autre ligne : $L_i \leftarrow L_i + \lambda L_j$ ($i \neq j$).

### 2. Principe de la méthode du pivot de Gauss
1. Choisir un **pivot non nul** (coefficient de $x$ dans $L_1$, idéalement $1$ ou $-1$).
2. Éliminer $x$ dans $L_2$ et $L_3$ par combinaison linéaire avec $L_1$.
3. Choisir un nouveau pivot non nul (coefficient de $y$ dans la nouvelle ligne $L_2'$) et éliminer $y$ dans $L_3'$.
4. **Remontée :** Calculer $z$ depuis la dernière équation, puis $y$, puis $x$.

### 3. Discussion des solutions
- Si la dernière équation est $az = b$ avec $a \neq 0$ : **solution unique** $(x ; y ; z)$.
- Si on obtient $0 = b$ avec $b \neq 0$ : **aucune solution** ($S = \emptyset$).
- Si on obtient $0 = 0$ : **infinité de solutions** (on exprime les inconnues en fonction d'un paramètre réel $t$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $\mathbb{R}^{3}$ le système :
$$\begin{cases} x + y + z = 6 & (L_1) \\ 2x - y + z = 3 & (L_2) \\ x + 2y - z = 2 & (L_3) \end{cases}$$
**Corrigé :**  
On élimine $x$ dans $L_2$ et $L_3$ : $L_2 \leftarrow L_2 - 2L_1$ et $L_3 \leftarrow L_3 - L_1$ :
$$\begin{cases} x + y + z = 6 \\ -3y - z = -9 & (L_2') \\ y - 2z = -4 & (L_3') \end{cases}$$
On échange $L_2'$ et $L_3'$ (pour avoir le pivot $1$ sur $y$), puis $L_3 \leftarrow L_3 + 3L_2$ :
$$\begin{cases} x + y + z = 6 \\ y - 2z = -4 \\ -7z = -21 \end{cases}$$
On remonte : $z = 3$, puis $y = -4 + 2(3) = 2$, puis $x = 6 - 2 - 3 = 1$.  
Donc $S = \{(1 ; 2 ; 3)\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'objectif de l'algorithme du pivot de Gauss est de transformer le système en un système :  
A. Quadratique  
B. Triangulaire  
C. Homogène uniquement  
D. À une seule équation  
*Réponse correcte :* B — Un système triangulaire se résout par remontée directe.

**Question 2 :** Laquelle de ces opérations ne conserve PAS l'équivalence d'un système ?  
A. $L_1 \leftrightarrow L_2$  
B. $L_2 \leftarrow L_2 - 3L_1$  
C. $L_1 \leftarrow 0 \times L_1$  
D. $L_3 \leftarrow 2L_3$  
*Réponse correcte :* C — Multiplier une ligne par $0$ détruit l'information de cette équation.

**Question 3 :** Si lors du pivot de Gauss on obtient la ligne $0x + 0y + 0z = 5$, alors le système :  
A. Admet une solution unique  
B. Admet une infinité de solutions  
C. N'admet aucune solution ($S = \emptyset$)  
D. Admet $(0 ; 0 ; 5)$ comme solution  
*Réponse correcte :* C — $0 = 5$ est impossible.

**Question 4 :** Dans le système $\begin{cases} x + 2y - z = 1 \\ y + z = 4 \\ 2z = 6 \end{cases}$, que vaut $x$ ?  
A. $2$  
B. $1$  
C. $3$  
D. $0$  
*Réponse correcte :* A — $z = 3$, $y = 4 - 3 = 1$, $x = 1 - 2(1) + 3 = 2$.

**Question 5 :** Un système de $3$ équations linéaires à $3$ inconnues correspond géométriquement à l'intersection de :  
A. Trois droites du plan  
B. Trois plans de l'espace  
C. Deux sphères et un plan  
D. Trois vecteurs  
*Réponse correcte :* B — Chaque équation $ax + by + cz = d$ est celle d'un plan dans l'espace.

**Question 6 :** Si un système linéaire $3 \times 3$ a deux équations proportionnelles (ex. $L_2 = 2L_1$) et la troisième indépendante, alors l'intersection des plans est :  
A. Vide  
B. Un point  
C. Une droite (infinité de solutions)  
D. Tout l'espace  
*Réponse correcte :* C — Deux plans confondus coupés par un troisième plan sécant donnent une droite.

**Question 7 :** Quel est le rôle d'un « pivot » dans la méthode de Gauss ?  
A. Annuler le second membre  
B. Éliminer une inconnue dans les lignes situées en dessous  
C. Rendre tous les coefficients positifs  
D. Calculer le déterminant  
*Réponse correcte :* B — Le pivot permet d'annuler les coefficients de la même colonne dans les lignes suivantes.

**Question 8 :** Le couple/triplet $(1 ; -1 ; 2)$ est-il solution de $\begin{cases} x + y + z = 2 \\ 2x - y + z = 5 \\ x - 2y - z = 1 \end{cases}$ ?  
A. Oui  
B. Non, la 2e équation échoue  
C. Non, la 3e équation échoue  
D. Non, aucune ne marche  
*Réponse correcte :* A — $1 - 1 + 2 = 2$ ; $2 + 1 + 2 = 5$ ; $1 + 2 - 2 = 1$.
