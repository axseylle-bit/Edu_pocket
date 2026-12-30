# SÉQUENCE 24 : GÉOMÉTRIE ANALYTIQUE DE L'ESPACE (PARTIE A : DROITE ET PLAN)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Écrire une représentation paramétrique d'une droite** passant par un point et de vecteur directeur donné.
2. **Déterminer une équation cartésienne d'un plan** à l'aide d'un vecteur normal ou de deux vecteurs directeurs.
3. **Étudier l'intersection** d'une droite et d'un plan, ou de deux plans, par le calcul.

---

## I. Activité préparatoire
Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$, soit $A(1 ; 2 ; -1)$ et $\vec{u}(3 ; -1 ; 2)$.
1. Traduire vectoriellement l'appartenance d'un point $M(x ; y ; z)$ à la droite $(d)$ passant par $A$ et dirigée par $\vec{u}$.
2. Exprimer $x$, $y$ et $z$ en fonction d'un paramètre réel $t$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Représentation paramétrique d'une droite
La droite $(d)$ passant par $A(x_A ; y_A ; z_A)$ et de vecteur directeur $\vec{u}(a ; b ; c)$ admet pour représentation paramétrique :
$$\begin{cases} x = x_A + at \\ y = y_A + bt \\ z = z_A + ct \end{cases} \quad (t \in \mathbb{R})$$

### 2. Vecteur normal et équation cartésienne d'un plan
- Un vecteur non nul $\vec{n}$ est **normal** à un plan $(P)$ s'il est orthogonal à tout vecteur directeur de $(P)$ (il suffit qu'il soit orthogonal à deux vecteurs non colinéaires de $(P)$).
- **Équation cartésienne :** Tout plan $(P)$ de vecteur normal $\vec{n}(a ; b ; c)$ admet une équation cartésienne de la forme :
  $$ax + by + cz + d = 0 \quad \text{avec } (a ; b ; c) \neq (0 ; 0 ; 0)$$
- Réciproquement, l'ensemble des points $M(x ; y ; z)$ vérifiant $ax + by + cz + d = 0$ est un plan de vecteur normal $\vec{n}(a ; b ; c)$.

### 3. Positions relatives analytiques
- **Droite $(d)$ et plan $(P)$ :** $(d)$ est parallèle à $(P)$ si $\vec{u} \cdot \vec{n} = 0$ ; sinon ils sont sécants en un unique point obtenu en injectant $(x(t) ; y(t) ; z(t))$ dans l'équation de $(P)$.
- **Deux plans $(P)$ et $(P')$ :** Ils sont parallèles si leurs vecteurs normaux $\vec{n}$ et $\vec{n}'$ sont colinéaires ; perpendiculaires si $\vec{n} \cdot \vec{n}' = 0$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer une équation cartésienne du plan $(P)$ passant par $A(1 ; -2 ; 3)$ et de vecteur normal $\vec{n}(2 ; 1 ; -4)$.  
**Corrigé :** $(P)$ a une équation de la forme $2x + y - 4z + d = 0$.  
Comme $A \in (P)$, $2(1) + (-2) - 4(3) + d = 0 \Rightarrow -12 + d = 0 \Rightarrow d = 12$.  
Donc $(P) : 2x + y - 4z + 12 = 0$.

**Exercice 2 :** Trouver le point d'intersection $I$ de $(d) : \begin{cases} x = 1 + t \\ y = 2 - t \\ z = 3t \end{cases}$ et du plan $(P) : 2x + y - z - 5 = 0$.  
**Corrigé :** On remplace dans $(P)$ :
$2(1 + t) + (2 - t) - 3t - 5 = 0 \Rightarrow 2 + 2t + 2 - t - 3t - 5 = 0 \Rightarrow -2t - 1 = 0 \Rightarrow t = -\dfrac{1}{2}$.  
D'où $I\left(\dfrac{1}{2} ; \dfrac{5}{2} ; -\dfrac{3}{2}\right)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un vecteur normal au plan $(P) : 3x - 2y + z - 7 = 0$ est :  
A. $(3 ; -2 ; -7)$  
B. $(3 ; -2 ; 1)$  
C. $(-3 ; 2 ; 1)$  
D. $(3 ; 2 ; 1)$  
*Réponse correcte :* B — Les coefficients de $x, y, z$ donnent un vecteur normal.

**Question 2 :** Un vecteur directeur de la droite $\begin{cases} x = 4 - 2t \\ y = 1 + 5t \\ z = -3t \end{cases}$ est :  
A. $(4 ; 1 ; 0)$  
B. $(-2 ; 5 ; -3)$  
C. $(2 ; 5 ; 3)$  
D. $(-2 ; 5 ; 0)$  
*Réponse correcte :* B — Les coefficients du paramètre $t$.

**Question 3 :** Le point $M(2 ; 3 ; -1)$ appartient-il au plan $x + 2y - 3z - 11 = 0$ ?  
A. Oui  
B. Non  
C. Seulement si $t = 1$  
D. Impossible à déterminer  
*Réponse correcte :* A — $2 + 2(3) - 3(-1) - 11 = 2 + 6 + 3 - 11 = 0$.

**Question 4 :** Les plans $(P) : 2x - y + 3z = 1$ et $(P') : -4x + 2y - 6z = 5$ sont :  
A. Confondus  
B. Strictement parallèles  
C. Perpendiculaires  
D. Sécants non perpendiculaires  
*Réponse correcte :* B — $\vec{n}' = -2\vec{n}$, mais $-2 \times 1 = -2 \neq 5$.

**Question 5 :** La droite $(d)$ dirigée par $\vec{u}(1 ; 2 ; -1)$ et le plan $(P)$ de vecteur normal $\vec{n}(2 ; 1 ; 4)$ sont :  
A. Parallèles  
B. Perpendiculaires  
C. Sécants non perpendiculaires  
D. Confondus  
*Réponse correcte :* A — $\vec{u} \cdot \vec{n} = 1(2) + 2(1) + (-1)(4) = 0$, donc $(d) \parallel (P)$.

**Question 6 :** L'équation cartésienne du plan $(Oxy)$ est :  
A. $x = 0$  
B. $y = 0$  
C. $z = 0$  
D. $x + y = 0$  
*Réponse correcte :* C — Tous les points du plan $(Oxy)$ ont une cote $z$ nulle.

**Question 7 :** Deux plans $(P)$ et $(P')$ de vecteurs normaux $\vec{n}(1 ; -2 ; 1)$ et $\vec{n}'(3 ; 2 ; 1)$ sont :  
A. Parallèles  
B. Perpendiculaires  
C. Confondus  
D. Sans intersection  
*Réponse correcte :* B — $\vec{n} \cdot \vec{n}' = 1(3) + (-2)(2) + 1(1) = 3 - 4 + 1 = 0$.

**Question 8 :** Le point $B(3 ; 0 ; -2)$ appartient à la droite $\begin{cases} x = 1 + t \\ y = 2 - t \\ z = -t \end{cases}$ pour :  
A. $t = 2$  
B. $t = -2$  
C. $t = 1$  
D. Aucun réel $t$  
*Réponse correcte :* A — $1 + 2 = 3$, $2 - 2 = 0$, $-2 = -2$.
