# SÉQUENCE 28 : APPLICATIONS DE L'ESPACE (PARTIE A : RÉFLEXIONS ET DEMI-TOURS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir une réflexion par rapport à un plan $\Pi$** ($s_\Pi$) et un **demi-tour autour d'une droite $\Delta$** ($s_\Delta$) dans l'espace.
2. **Déterminer leurs expressions analytiques** dans un repère orthonormé et étudier leurs **composées**.

---

## I. Activité préparatoire
Dans l'espace muni d'un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$, soit $M(x ; y ; z)$.
1. Quelles sont les coordonnées du symétrique de $M$ par rapport au plan $(xOy)$ d'équation $z = 0$ ?
2. Quelles sont les coordonnées du symétrique de $M$ par rapport à l'axe $(Oz)$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Réflexion par rapport à un plan $\Pi$ ($s_\Pi$)
- **Définition :** Pour tout $M$ de l'espace, $M' = s_\Pi(M)$ est tel que $\Pi$ soit le **plan médiateur** de $[MM']$ (i.e. $\overrightarrow{MM'} = 2\overrightarrow{MH}$ où $H$ est le projeté orthogonal de $M$ sur $\Pi$).
- **Propriétés :** $s_\Pi$ est une isométrie involutive ($s_\Pi \circ s_\Pi = \text{Id}$) dont l'ensemble des points invariants est le plan $\Pi$.
- **Composée de deux réflexions $s_{\Pi_2} \circ s_{\Pi_1}$ :**
  - Si $\Pi_1 \mathbin{/\!/} \Pi_2$ : **translation** de vecteur $2\overrightarrow{H_1 H_2}$ orthogonal aux plans.
  - Si $\Pi_1$ et $\Pi_2$ sont sécants suivant une droite $\Delta$ avec un angle dièdre $\alpha$ : **rotation autour de l'axe $\Delta$** d'angle $2\alpha$ (si $\Pi_1 \perp \Pi_2$, c'est le **demi-tour** $s_\Delta$).

### B. Demi-tour autour d'une droite $\Delta$ ($s_\Delta$)
- **Définition :** $M' = s_\Delta(M)$ si le milieu $H$ de $[MM']$ appartient à $\Delta$ et $(MM') \perp \Delta$.
- **Propriétés :** $s_\Delta$ est une isométrie involutive (rotation d'angle $\pi$ autour de $\Delta$) dont les points invariants forment la droite $\Delta$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Expression analytique d'une réflexion et d'un demi-tour
Dans un repère orthonormé $(O ; \vec{i}, \vec{j}, \vec{k})$ :
1. Donner l'expression analytique de la réflexion $s_\Pi$ par rapport au plan $\Pi : x + y + z - 3 = 0$.
2. Donner l'expression analytique du demi-tour $s_\Delta$ autour de la droite $\Delta$ d'équations $x = 1, y = 2$.

**Corrigé :**
1. $\vec{n}(1 ; 1 ; 1)$ est normal à $\Pi$. Pour $M(x ; y ; z)$, $H(x + t ; y + t ; z + t) \in \Pi \Rightarrow (x + t) + (y + t) + (z + t) - 3 = 0 \Rightarrow t = \dfrac{3 - x - y - z}{3}$.
   Or $\overrightarrow{MM'} = 2\overrightarrow{MH} = 2t\,\vec{n}$, donc :
   $$\begin{cases} x' = x + \dfrac{2}{3}(3 - x - y - z) \\ y' = y + \dfrac{2}{3}(3 - x - y - z) \\ z' = z + \dfrac{2}{3}(3 - x - y - z) \end{cases}$$
2. Le projeté orthogonal de $M(x ; y ; z)$ sur $\Delta$ est $H(1 ; 2 ; z)$. Comme $H$ est le milieu de $[MM']$ :
   $$x' = 2 - x, \qquad y' = 4 - y, \qquad z' = z$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans l'espace, la composée de deux réflexions par rapport à deux plans perpendiculaires suivant une droite $\Delta$ est :  
A. Une translation  
B. Le demi-tour d'axe $\Delta$  
C. Une symétrie centrale  
D. L'identité  
*Réponse correcte :* B — *Explication :* Angle dièdre $\dfrac{\pi}{2} \Rightarrow$ rotation d'angle $\pi$ autour de $\Delta$, soit le demi-tour $s_\Delta$.

**Question 2 :** L'ensemble des points invariants d'une réflexion $s_\Pi$ est :  
A. Un point  
B. Une droite  
C. Le plan $\Pi$  
D. Vide  
*Réponse correcte :* C — *Explication :* Tout point du plan $\Pi$ est égal à son propre symétrique.
