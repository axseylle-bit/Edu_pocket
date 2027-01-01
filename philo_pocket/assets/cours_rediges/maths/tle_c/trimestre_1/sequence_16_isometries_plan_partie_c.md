# SÉQUENCE 16 : ISOMÉTRIES DU PLAN (PARTIE C : COMPOSÉES ET THÉORÈME DE DÉCOMPOSITION)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer la composée de deux déplacements** (angles $\theta_1 + \theta_2$), de **deux antidéplacements**, et d'**un déplacement avec un antidéplacement**.
2. **Appliquer le théorème fondamental** : toute isométrie plane est la composée d'**au plus trois symétries orthogonales**.

---

## I. Activité préparatoire
Soit $r_1 = r\left(A, \dfrac{\pi}{2}\right)$ et $r_2 = r\left(B, \dfrac{\pi}{2}\right)$ avec $A \neq B$.
1. Quel est l'angle de la composée $r_2 \circ r_1$ ?
2. En décomposant $r_1 = s_\Delta \circ s_{(AB)}$ et $r_2 = s_{(AB)} \circ s_{\Delta'}$ (ou $r_2 = s_{\Delta'} \circ s_{(AB)}$), identifier $r_2 \circ r_1$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Composée de deux déplacements :** C'est un déplacement dont l'angle est $\theta_1 + \theta_2\;[2\pi]$ :
  - Si $\theta_1 + \theta_2 \equiv 0\;[2\pi]$, c'est une **translation** (ou $\text{Id}$).
  - Si $\theta_1 + \theta_2 \not\equiv 0\;[2\pi]$, c'est une **rotation** d'angle $\theta_1 + \theta_2$ (dont on trouve le centre en décomposant par une droite commune).
- **Composée de deux antidéplacements :** C'est un **déplacement**.
- **Composée d'un déplacement et d'un antidéplacement :** C'est un **antidéplacement** (réflexion si elle possède un point invariant, symétrie glissée sinon).
- **Théorème de décomposition :** Toute isométrie plane est la composée d'**au plus trois réflexions** ($0$ ou $2$ pour un déplacement ; $1$ ou $3$ pour un antidéplacement).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Composée de deux rotations et d'une réflexion + translation
Soit $ABC$ un triangle équilatéral direct de côté $a$.
1. Déterminer la nature et les éléments de $f = r\left(C, \dfrac{\pi}{3}\right) \circ r\left(B, \dfrac{\pi}{3}\right)$.
2. Déterminer la nature et l'axe de $g = t_{\overrightarrow{BC}} \circ s_{(AB)}$.

**Corrigé :**
1. Somme des angles : $\dfrac{\pi}{3} + \dfrac{\pi}{3} = \dfrac{2\pi}{3} \not\equiv 0\;[2\pi]$, donc $f$ est une **rotation d'angle $\dfrac{2\pi}{3}$**.
   Décomposons via la droite $(BC)$ :
   - $r\left(B, \dfrac{\pi}{3}\right) = s_{(BC)} \circ s_{(D_1)}$ où $(D_1)$ passe par $B$ avec $(\overrightarrow{BD_1}, \overrightarrow{BC}) \equiv -\dfrac{\pi}{6}$? Attention : $r(B, \theta) = s_{\Delta_2} \circ s_{\Delta_1}$ avec $(\Delta_1, \Delta_2) \equiv \dfrac{\theta}{2}$, donc ici $\Delta_2 = (BC)$ implique $(\Delta_1, (BC)) \equiv \dfrac{\pi}{6}$ : $(D_1)$ est la bissectrice extérieure ou intérieure? Comme $(\overrightarrow{BA}, \overrightarrow{BC}) = -\dfrac{\pi}{3}$, la droite $(D_1)$ faisant $-\dfrac{\pi}{6}$ avec $(BC)$ est la bissectrice de $(BC)$ et du symétrique de $(BA)$... Plus simplement, cherchons le centre $\Omega$ tel que $f(\Omega) = \Omega$ ou calculons $f(B)$ : $r(B, \dfrac{\pi}{3})(B) = B$, puis $r(C, \dfrac{\pi}{3})(B) = A'$ (tel que $CBA'$ équilatéral direct). Comme $A$ vérifie $(\overrightarrow{CA}, \overrightarrow{CB}) = -\dfrac{\pi}{3}$, soit $B'$ le symétrique de $A$ par rapport à $(BC)$, alors $r(C, \dfrac{\pi}{3})(B') = B$? Non : $r(B, \dfrac{\pi}{3})(B') = C$ et $r(C, \dfrac{\pi}{3})(C) = C$, donc **$f(B') = C$** ! Le centre $\Omega$ est donc sur la médiatrice de $[B'C]$ et tel que $(\overrightarrow{\Omega B'}, \overrightarrow{\Omega C}) = \dfrac{2\pi}{3}$ : c'est le centre de gravité du triangle $B'BC$? Vérifions : $B'BC$ est équilatéral indirect, son centre $O'$ vérifie $(\overrightarrow{O'B'}, \overrightarrow{O'C}) = -\dfrac{2\pi}{3}$, donc $\Omega$ est le symétrique de $O'$ par rapport à $(B'C)$!
2. On décompose $\overrightarrow{BC} = \vec{u}_1 + \vec{u}_2$ avec $\vec{u}_1 // (AB)$ et $\vec{u}_2 \perp (AB)$ :
   La projection orthogonale de $C$ sur $(AB)$ est le milieu $H$ de $[AB]$, donc $\overrightarrow{BC} = \overrightarrow{BH} + \overrightarrow{HC}$.
   Or $t_{\overrightarrow{HC}} \circ s_{(AB)} = s_\Delta$ où $\Delta$ est la parallèle à $(AB)$ passant par le milieu $I$ de $[HC]$ (car $\dfrac{1}{2}\overrightarrow{HC} \perp (AB)$).
   Donc $g = t_{\overrightarrow{BH}} \circ t_{\overrightarrow{HC}} \circ s_{(AB)} = t_{\overrightarrow{BH}} \circ s_\Delta$, qui est la **symétrie glissée** d'axe $\Delta$ et de vecteur $\overrightarrow{BH} = \dfrac{1}{2}\overrightarrow{BA}$ (colinéaire à $\Delta$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La composée $r\left(A, \dfrac{\pi}{2}\right) \circ r\left(B, -\dfrac{\pi}{2}\right)$ ($A \neq B$) est :  
A. Une rotation d'angle $\pi$  
B. Une translation non nulle  
C. L'identité  
D. Une réflexion  
*Réponse correcte :* B — *Explication :* La somme des angles vaut $\dfrac{\pi}{2} - \dfrac{\pi}{2} = 0$, et $A$ n'est pas invariant ($r(B, -\dfrac{\pi}{2})(A) \neq A$), donc c'est une translation non nulle.

**Question 2 :** Une symétrie glissée est la composée minimale de :  
A. $2$ réflexions  
B. $3$ réflexions  
C. $4$ réflexions  
D. $1$ réflexion  
*Réponse correcte :* B — *Explication :* C'est un antidéplacement sans point invariant, donc produit de $3$ réflexions.
