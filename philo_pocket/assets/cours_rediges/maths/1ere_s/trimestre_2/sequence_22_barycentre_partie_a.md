# SÉQUENCE 22 : BARYCENTRE (PARTIE A : BARYCENTRE DE 2 OU 3 POINTS PONDÉRÉS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir et construire le barycentre** de $2$ ou $3$ points pondérés $(A ; \alpha)$, $(B ; \beta)$, $(C ; \gamma)$.
2. **Utiliser les propriétés du barycentre** : homogénéité, réduction vectorielle et associativité (barycentre partiel).
3. **Calculer les coordonnées du barycentre** dans un repère du plan ou de l'espace.

---

## I. Activité préparatoire
Sur une règle graduée, on place une masse de $2\text{ kg}$ au point $A$ et une masse de $4\text{ kg}$ au point $B$.
1. Où faut-il placer le point d'équilibre $G$ entre $A$ et $B$ ?
2. Vérifier que la position de $G$ satisfait la relation vectorielle $2\overrightarrow{GA} + 4\overrightarrow{GB} = \vec{0}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et existence
Soient $(A ; \alpha)$ et $(B ; \beta)$ deux points pondérés tels que $\alpha + \beta \neq 0$.  
Il existe un unique point $G$, appelé **barycentre** de $\{(A ; \alpha), (B ; \beta)\}$, tel que :
$$\alpha\overrightarrow{GA} + \beta\overrightarrow{GB} = \vec{0}$$
De même, pour trois points avec $\alpha + \beta + \gamma \neq 0$, $G = \text{Bar}\{(A ; \alpha), (B ; \beta), (C ; \gamma)\}$ vérifie :
$$\alpha\overrightarrow{GA} + \beta\overrightarrow{GB} + \gamma\overrightarrow{GC} = \vec{0}$$
Si $\alpha = \beta = \gamma \neq 0$, $G$ est l'**isobarycentre** (milieu pour $2$ points, centre de gravité du triangle pour $3$ points).

### 2. Propriétés fondamentales
- **Positionnement :** $\overrightarrow{AG} = \dfrac{\beta}{\alpha + \beta}\overrightarrow{AB}$ (pour $2$ points) ; $\overrightarrow{AG} = \dfrac{\beta\overrightarrow{AB} + \gamma\overrightarrow{AC}}{\alpha + \beta + \gamma}$ (pour $3$ points).
- **Homogénéité :** Si $k \neq 0$, $\text{Bar}\{(A ; k\alpha), (B ; k\beta)\} = \text{Bar}\{(A ; \alpha), (B ; \beta)\}$.
- **Réduction vectorielle :** Pour tout point $M$, $\alpha\overrightarrow{MA} + \beta\overrightarrow{MB} + \gamma\overrightarrow{MC} = (\alpha + \beta + \gamma)\overrightarrow{MG}$.
- **Associativité (barycentre partiel) :** Si $\alpha + \beta \neq 0$ et $H = \text{Bar}\{(A ; \alpha), (B ; \beta)\}$, alors $\text{Bar}\{(A ; \alpha), (B ; \beta), (C ; \gamma)\} = \text{Bar}\{(H ; \alpha + \beta), (C ; \gamma)\}$.

### 3. Coordonnées du barycentre
Dans un repère du plan (ou de l'espace), si $G = \text{Bar}\{(A ; \alpha), (B ; \beta), (C ; \gamma)\}$ :
$$x_G = \dfrac{\alpha x_A + \beta x_B + \gamma x_C}{\alpha + \beta + \gamma} \quad ; \quad y_G = \dfrac{\alpha y_A + \beta y_B + \gamma y_C}{\alpha + \beta + \gamma}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soient $A(1 ; 2)$, $B(4 ; -1)$ et $C(-2 ; 5)$. Calculer les coordonnées de $G = \text{Bar}\{(A ; 2), (B ; 1), (C ; 3)\}$.  
**Corrigé :** La somme des coefficients est $2 + 1 + 3 = 6 \neq 0$.
$$x_G = \dfrac{2(1) + 1(4) + 3(-2)}{6} = \dfrac{2 + 4 - 6}{6} = 0$$
$$y_G = \dfrac{2(2) + 1(-1) + 3(5)}{6} = \dfrac{4 - 1 + 15}{6} = \dfrac{18}{6} = 3$$
Donc $G(0 ; 3)$.

**Exercice 2 :** Soit $G = \text{Bar}\{(A ; 2), (B ; -1), (C ; 3)\}$. Simplifier $\vec{u} = 2\overrightarrow{MA} - \overrightarrow{MB} + 3\overrightarrow{MC}$.  
**Corrigé :** La somme des coefficients vaut $2 - 1 + 3 = 4$. Par réduction vectorielle, $\vec{u} = 4\overrightarrow{MG}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le barycentre de $(A ; \alpha)$ et $(B ; \beta)$ existe si et seulement si :  
A. $\alpha \neq \beta$  
B. $\alpha + \beta \neq 0$  
C. $\alpha > 0$ et $\beta > 0$  
D. $\alpha \times \beta \neq 0$  
*Réponse correcte :* B — La somme des coefficients doit être non nulle.

**Question 2 :** Si $G = \text{Bar}\{(A ; 1), (B ; 3)\}$, alors $\overrightarrow{AG}$ est égal à :  
A. $\dfrac{1}{4}\overrightarrow{AB}$  
B. $\dfrac{3}{4}\overrightarrow{AB}$  
C. $\dfrac{1}{3}\overrightarrow{AB}$  
D. $3\overrightarrow{AB}$  
*Réponse correcte :* B — $\overrightarrow{AG} = \dfrac{3}{1 + 3}\overrightarrow{AB} = \dfrac{3}{4}\overrightarrow{AB}$.

**Question 3 :** L'isobarycentre de trois points non alignés $A, B, C$ est :  
A. L'orthocentre du triangle $ABC$  
B. Le centre du cercle circonscrit  
C. Le centre de gravité du triangle $ABC$  
D. Le point $A$  
*Réponse correcte :* C — $\overrightarrow{GA} + \overrightarrow{GB} + \overrightarrow{GC} = \vec{0}$ caractérise le centre de gravité.

**Question 4 :** Si $A(2 ; 0)$ et $B(6 ; 4)$, le barycentre de $\{(A ; 3), (B ; 1)\}$ a pour coordonnées :  
A. $(3 ; 1)$  
B. $(5 ; 3)$  
C. $(4 ; 2)$  
D. $(2 ; 1)$  
*Réponse correcte :* A — $x_G = \dfrac{3(2) + 1(6)}{4} = 3$ et $y_G = \dfrac{3(0) + 1(4)}{4} = 1$.

**Question 5 :** Pour tout point $M$, si $G = \text{Bar}\{(A ; 2), (B ; 5)\}$, alors $2\overrightarrow{MA} + 5\overrightarrow{MB}$ vaut :  
A. $\vec{0}$  
B. $7\overrightarrow{MG}$  
C. $3\overrightarrow{MG}$  
D. $7\overrightarrow{GM}$  
*Réponse correcte :* B — La somme des coefficients est $2 + 5 = 7$.

**Question 6 :** Le barycentre de $\{(A ; -2), (B ; 6)\}$ est identique à celui de :  
A. $\{(A ; 1), (B ; 3)\}$  
B. $\{(A ; 1), (B ; -3)\}$  
C. $\{(A ; 2), (B ; 6)\}$  
D. $\{(A ; 0), (B ; 4)\}$  
*Réponse correcte :* B — Homogénéité en divisant les coefficients par $-2$.

**Question 7 :** Si $G = \text{Bar}\{(A ; 1), (B ; 1), (C ; 2)\}$ et $I$ est le milieu de $[AB]$, alors $G$ est le :  
A. Milieu de $[IC]$  
B. Barycentre de $\{(I ; 1), (C ; 1)\}$  
C. Tiers de $[IC]$  
D. Symétrique de $C$ par rapport à $I$  
*Réponse correcte :* A — $I = \text{Bar}\{(A ; 1), (B ; 1)\}$, donc par associativité $G = \text{Bar}\{(I ; 2), (C ; 2)\}$, soit le milieu de $[IC]$ (équivalent à A et B, mais A est la formulation géométrique directe).

**Question 8 :** Le barycentre de deux points distincts $A$ et $B$ appartient toujours :  
A. Au segment $[AB]$  
B. À la droite $(AB)$  
C. À la médiatrice de $[AB]$  
D. Au cercle de diamètre $[AB]$  
*Réponse correcte :* B — Comme $\overrightarrow{AG} = k\overrightarrow{AB}$, $G \in (AB)$ (il est sur $[AB]$ uniquement si les coefficients sont de même signe).
