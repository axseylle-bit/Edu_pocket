# SÉQUENCE 14 : PRODUIT SCALAIRE DANS LE PLAN

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le produit scalaire** de deux vecteurs selon quatre expressions équivalentes (angle, projection orthogonale, normes, coordonnées).
2. **Utiliser le produit scalaire pour caractériser l'orthogonalité** de deux vecteurs ou de deux droites.
3. **Appliquer le produit scalaire en géométrie** : théorème d'Al-Kashi, formule de la médiane, calculs d'angles et de longueurs.

---

## I. Activité préparatoire
En physique, le travail $W$ d'une force constante $\vec{F}$ lors d'un déplacement $\overrightarrow{AB}$ est donné par $W = F \times AB \times \cos\alpha$, où $\alpha$ est l'angle entre $\vec{F}$ et $\overrightarrow{AB}$.
1. Que vaut $W$ lorsque la force est perpendiculaire au déplacement ($\alpha = 90^{\circ}$) ?
2. Que vaut $W$ lorsque la force est colinéaire et de même sens que le déplacement ($\alpha = 0^{\circ}$) ? De sens contraire ($\alpha = 180^{\circ}$) ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Expressions du produit scalaire
Soient $\vec{u}$ et $\vec{v}$ deux vecteurs du plan :
1. **Expression trigonométrique :** Si $\vec{u} \neq \vec{0}$ et $\vec{v} \neq \vec{0}$,
   $$\vec{u} \cdot \vec{v} = \|\vec{u}\| \times \|\vec{v}\| \times \cos(\vec{u}, \vec{v})$$
   (Et $\vec{u} \cdot \vec{v} = 0$ si l'un des vecteurs est nul.)
2. **Expression avec les normes :**
   $$\vec{u} \cdot \vec{v} = \dfrac{1}{2}\left(\|\vec{u} + \vec{v}\|^{2} - \|\vec{u}\|^{2} - \|\vec{v}\|^{2}\right) = \dfrac{1}{2}\left(\|\vec{u}\|^{2} + \|\vec{v}\|^{2} - \|\vec{u} - \vec{v}\|^{2}\right)$$
3. **Projection orthogonale :** $\overrightarrow{AB} \cdot \overrightarrow{AC} = \overrightarrow{AB} \cdot \overrightarrow{AH}$, où $H$ est le projeté orthogonal de $C$ sur $(AB)$.
4. **Expression analytique (repère orthonormé) :** Si $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$,
   $$\vec{u} \cdot \vec{v} = xx' + yy'$$

### 2. Propriétés et orthogonalité
- Symétrie : $\vec{u} \cdot \vec{v} = \vec{v} \cdot \vec{u}$.
- Bilinéarité : $\vec{u} \cdot (\vec{v} + \vec{w}) = \vec{u} \cdot \vec{v} + \vec{u} \cdot \vec{w}$ et $(k\vec{u}) \cdot \vec{v} = k(\vec{u} \cdot \vec{v})$.
- Carré scalaire : $\vec{u} \cdot \vec{u} = \vec{u}^{2} = \|\vec{u}\|^{2}$.
- **Orthogonalité :** $\vec{u} \perp \vec{v} \Leftrightarrow \vec{u} \cdot \vec{v} = 0$.

### 3. Applications métriques dans un triangle $ABC$
- **Théorème d'Al-Kashi :**
  $$BC^{2} = AB^{2} + AC^{2} - 2 \times AB \times AC \times \cos\widehat{BAC}$$
- **Théorème de la médiane :** Si $I$ est le milieu de $[BC]$, alors :
  $$AB^{2} + AC^{2} = 2AI^{2} + \dfrac{BC^{2}}{2}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dans un repère orthonormé, on donne $\vec{u}(3 ; -2)$ et $\vec{v}(4 ; 6)$. Sont-ils orthogonaux ?  
**Corrigé :** $\vec{u} \cdot \vec{v} = 3 \times 4 + (-2) \times 6 = 12 - 12 = 0$. Donc $\vec{u} \perp \vec{v}$.

**Exercice 2 :** Dans un triangle $ABC$, $AB = 5$, $AC = 8$ et $\widehat{BAC} = 60^{\circ}$. Calculer $BC$.  
**Corrigé :** D'après le théorème d'Al-Kashi :
$$BC^{2} = 5^{2} + 8^{2} - 2 \times 5 \times 8 \times \cos 60^{\circ} = 25 + 64 - 80 \times \dfrac{1}{2} = 89 - 40 = 49$$
Donc $BC = \sqrt{49} = 7$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un repère orthonormé, le produit scalaire de $\vec{u}(2 ; -5)$ et $\vec{v}(3 ; 1)$ vaut :  
A. $11$  
B. $1$  
C. $-1$  
D. $17$  
*Réponse correcte :* B — $2 \times 3 + (-5) \times 1 = 6 - 5 = 1$.

**Question 2 :** Deux vecteurs non nuls $\vec{u}$ et $\vec{v}$ sont orthogonaux si et seulement si :  
A. $\vec{u} \cdot \vec{v} = 1$  
B. $\vec{u} \cdot \vec{v} = -1$  
C. $\vec{u} \cdot \vec{v} = 0$  
D. $\|\vec{u}\| = \|\vec{v}\|$  
*Réponse correcte :* C — C'est la caractérisation fondamentale de l'orthogonalité.

**Question 3 :** Si $\|\vec{u}\| = 4$, $\|\vec{v}\| = 3$ et $(\vec{u}, \vec{v}) = \dfrac{\pi}{3}$, alors $\vec{u} \cdot \vec{v}$ vaut :  
A. $6$  
B. $12$  
C. $6\sqrt{3}$  
D. $0$  
*Réponse correcte :* A — $4 \times 3 \times \cos\left(\dfrac{\pi}{3}\right) = 12 \times \dfrac{1}{2} = 6$.

**Question 4 :** Que vaut $(\vec{u} + \vec{v})^{2}$ ?  
A. $\|\vec{u}\|^{2} + \|\vec{v}\|^{2}$  
B. $\|\vec{u}\|^{2} + 2\vec{u} \cdot \vec{v} + \|\vec{v}\|^{2}$  
C. $\|\vec{u}\|^{2} - 2\vec{u} \cdot \vec{v} + \|\vec{v}\|^{2}$  
D. $2(\vec{u} \cdot \vec{v})$  
*Réponse correcte :* B — Identité remarquable scalaire.

**Question 5 :** Pour quel réel $m$ les vecteurs $\vec{u}(m ; 4)$ et $\vec{v}(2 ; -3)$ sont-ils orthogonaux ?  
A. $m = 6$  
B. $m = -6$  
C. $m = \dfrac{3}{2}$  
D. $m = 12$  
*Réponse correcte :* A — $2m - 12 = 0 \Rightarrow m = 6$.

**Question 6 :** Dans un carré $ABCD$ de côté $a$, que vaut $\overrightarrow{AB} \cdot \overrightarrow{AC}$ ?  
A. $0$  
B. $a^{2}\sqrt{2}$  
C. $a^{2}$  
D. $2a^{2}$  
*Réponse correcte :* C — Le projeté orthogonal de $C$ sur $(AB)$ est $B$, donc $\overrightarrow{AB} \cdot \overrightarrow{AC} = AB^{2} = a^{2}$.

**Question 7 :** Si $A, B, C$ sont tels que $AB = 3$, $AC = 4$ et $BC = 5$, alors $\overrightarrow{AB} \cdot \overrightarrow{AC}$ vaut :  
A. $12$  
B. $0$  
C. $25$  
D. $7$  
*Réponse correcte :* B — $3^{2} + 4^{2} = 5^{2}$, donc le triangle est rectangle en $A$.

**Question 8 :** Le théorème d'Al-Kashi généralise :  
A. Le théorème de Thalès  
B. Le théorème de Pythagore  
C. La relation de Chasles  
D. Le théorème des milieux  
*Réponse correcte :* B — Pour un angle droit ($\cos 90^{\circ} = 0$), on retrouve $BC^{2} = AB^{2} + AC^{2}$.
