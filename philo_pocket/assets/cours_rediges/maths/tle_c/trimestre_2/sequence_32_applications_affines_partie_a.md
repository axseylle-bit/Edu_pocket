# SÉQUENCE 32 : APPLICATIONS AFFINES (PARTIE A : DÉFINITION, COMPOSÉE, APPLICATION LINÉAIRE ASSOCIÉE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir une application affine** (conservation du barycentre) et identifier son **application linéaire associée** $\varphi$.
2. **Déterminer la composée** de deux applications affines et reconnaître $\varphi$ pour une homothétie, une rotation et une translation.

---

## I. Activité préparatoire
Soit $f$ l'application du plan définie analytiquement par $\begin{cases} x' = 2x - y + 1 \\ y' = x + 3y - 2 \end{cases}$.
1. Calculer $f(G)$ lorsque $G$ est le milieu de $[AB]$, et comparer avec le milieu de $[f(A)f(B)]$.
2. Quelle est la matrice / expression de l'application linéaire associée $\varphi$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et application linéaire associée
- Une application $f$ du plan (ou de l'espace) dans lui-même est une **application affine** si elle **conserve le barycentre** : pour tout système $\{(A_i, \alpha_i)\}$ de somme non nulle et de barycentre $G$, $f(G)$ est le barycentre de $\{(f(A_i), \alpha_i)\}$.
- À toute application affine $f$ est associée une unique **application linéaire** $\varphi$ définie sur les vecteurs par :
  $$\forall A, B,\quad \varphi(\overrightarrow{AB}) = \overrightarrow{f(A)f(B)}$$
  *(Analytiquement, $\varphi$ s'obtient en supprimant les termes constants dans l'expression de $f$.)*

### B. Composée et exemples usuels
- La composée de deux applications affines $f_2 \circ f_1$ (d'applications linéaires associées $\varphi_2$ et $\varphi_1$) est une application affine d'application linéaire associée **$\varphi_2 \circ \varphi_1$**.
- **Translation $t_{\vec{u}}$ :** $\varphi = \text{Id}$ (application linéaire identité).
- **Homothétie $h(\Omega, k)$ :** $\varphi(\vec{v}) = k\,\vec{v}$.
- **Rotation $r(\Omega, \theta)$ :** $\varphi$ est la rotation vectorielle d'angle $\theta$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Points invariants et application linéaire associée
Soit $f$ l'application affine du plan définie par $x' = \dfrac{1}{2}x + \dfrac{1}{2}y + 1$ et $y' = \dfrac{1}{2}x + \dfrac{1}{2}y - 1$.
1. Déterminer l'ensemble des points invariants de $f$.
2. Donner l'expression de l'application linéaire associée $\varphi$ et calculer $\varphi(\vec{v})$ pour $\vec{v}(1 ; -1)$.

**Corrigé :**
1. $M(x ; y)$ invariant $\Leftrightarrow \begin{cases} x = \dfrac{1}{2}x + \dfrac{1}{2}y + 1 \\ y = \dfrac{1}{2}x + \dfrac{1}{2}y - 1 \end{cases} \Leftrightarrow \begin{cases} x - y = 2 \\ -x + y = -2 \end{cases} \Leftrightarrow y = x - 2$.
   L'ensemble des points invariants est la **droite d'équation $y = x - 2$**.
2. $\varphi(x ; y) = \left(\dfrac{1}{2}x + \dfrac{1}{2}y \,;\; \dfrac{1}{2}x + \dfrac{1}{2}y\right)$.
   Pour $\vec{v}(1 ; -1)$ : $\varphi(\vec{v}) = (0 ; 0) = \vec{0}$ (projection orthogonale sur la droite $y = x - 2$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'application linéaire associée à une translation $t_{\vec{u}}$ est :  
A. L'application nulle  
B. L'identité $\text{Id}$  
C. Une homothétie de rapport $-1$  
D. Une rotation  
*Réponse correcte :* B — *Explication :* $\overrightarrow{A'B'} = \overrightarrow{AB}$, donc $\varphi(\overrightarrow{AB}) = \overrightarrow{AB}$.

**Question 2 :** Toute application affine conserve :  
A. Les longueurs  
B. Le barycentre et l'alignement  
C. Les angles  
D. Les aires  
*Réponse correcte :* B — *Explication :* Par définition, une application affine conserve le barycentre (donc l'alignement et le parallélisme).
