# SÉQUENCE 18 : PRODUIT SCALAIRE (PARTIE A : DÉFINITION ET PROPRIÉTÉS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer le produit scalaire** $\vec{u} \cdot \vec{v}$ par la formule trigonométrique ($\|\vec{u}\|\,\|\vec{v}\|\cos\theta$) ou par projection orthogonale.
2. **Utiliser les propriétés algébriques** (symétrie, bilinéarité, identités remarquables vectorielles).
3. **Caractériser l'orthogonalité** de deux vecteurs par $\vec{u} \cdot \vec{v} = 0$.

---

## I. Activité préparatoire
En physique, le travail $W$ d'une force constante $\vec{F}$ sur un déplacement $\overrightarrow{AB}$ vaut $W = \|\vec{F}\| \times AB \times \cos(\widehat{\vec{F} ; \overrightarrow{AB}})$.
1. Calculer $W$ si $\|\vec{F}\| = 20\text{ N}$, $AB = 5\text{ m}$ et l'angle vaut $60^\circ$.
2. Que vaut $W$ lorsque la force est perpendiculaire au déplacement ($\theta = 90^\circ$) ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définitions du produit scalaire
1. **Formule trigonométrique :** Si $\vec{u} \neq \vec{0}$ et $\vec{v} \neq \vec{0}$ :
   $$\vec{u} \cdot \vec{v} = \|\vec{u}\| \times \|\vec{v}\| \times \cos(\widehat{\vec{u} ; \vec{v}})$$
   Si $\vec{u} = \vec{0}$ ou $\vec{v} = \vec{0}$, alors $\vec{u} \cdot \vec{v} = 0$.
2. **Projection orthogonale :** Soient $A, B, C$ trois points ($A \neq B$) et $H$ le projeté orthogonal de $C$ sur $(AB)$ :
   - Si $\overrightarrow{AB}$ et $\overrightarrow{AH}$ sont de **même sens** : $\overrightarrow{AB} \cdot \overrightarrow{AC} = AB \times AH$.
   - Si $\overrightarrow{AB}$ et $\overrightarrow{AH}$ sont de **sens contraire** : $\overrightarrow{AB} \cdot \overrightarrow{AC} = -AB \times AH$.
3. **Carré scalaire :** $\vec{u}^{2} = \vec{u} \cdot \vec{u} = \|\vec{u}\|^{2}$.

### B. Orthogonalité et propriétés algébriques
- **Critère d'orthogonalité :** $\vec{u} \perp \vec{v} \Leftrightarrow \vec{u} \cdot \vec{v} = 0$.
- **Symétrie et bilinéarité :** $\vec{u} \cdot \vec{v} = \vec{v} \cdot \vec{u}$ ; $(k\,\vec{u}) \cdot \vec{v} = k(\vec{u} \cdot \vec{v})$ ; $\vec{u} \cdot (\vec{v} + \vec{w}) = \vec{u} \cdot \vec{v} + \vec{u} \cdot \vec{w}$.
- **Identités remarquables :**
  $$\|\vec{u} + \vec{v}\|^{2} = \|\vec{u}\|^{2} + 2\,\vec{u} \cdot \vec{v} + \|\vec{v}\|^{2}, \qquad \|\vec{u} - \vec{v}\|^{2} = \|\vec{u}\|^{2} - 2\,\vec{u} \cdot \vec{v} + \|\vec{v}\|^{2}$$

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Calculs directs et projection orthogonale
1. Soit $ABC$ un triangle équilatéral de côté $a = 4\text{ cm}$. Calculer $\overrightarrow{AB} \cdot \overrightarrow{AC}$.
2. Soit $ABCD$ un rectangle tel que $AB = 6$ et $AD = 3$. Calculer $\overrightarrow{AB} \cdot \overrightarrow{AC}$ et $\overrightarrow{AC} \cdot \overrightarrow{BD}$.

---

## Corrigés détaillés

### Exercice 1
1. $\overrightarrow{AB} \cdot \overrightarrow{AC} = AB \times AC \times \cos(60^\circ) = 4 \times 4 \times \dfrac{1}{2} = 8$.
2. - Le projeté orthogonal de $C$ sur $(AB)$ est $B$ (même sens), donc $\overrightarrow{AB} \cdot \overrightarrow{AC} = AB^{2} = 36$.
   - $\overrightarrow{AC} \cdot \overrightarrow{BD} = (\overrightarrow{AB} + \overrightarrow{BC}) \cdot (\overrightarrow{BA} + \overrightarrow{AD}) = (\overrightarrow{AB} + \overrightarrow{AD}) \cdot (-\overrightarrow{AB} + \overrightarrow{AD}) = AD^{2} - AB^{2} = 9 - 36 = -27$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\|\vec{u}\| = 3$, $\|\vec{v}\| = 4$ et $(\widehat{\vec{u} ; \vec{v}}) = \dfrac{\pi}{3}$, alors $\vec{u} \cdot \vec{v}$ vaut :  
A. $12$  
B. $6$  
C. $6\sqrt{3}$  
D. $0$  
*Réponse correcte :* B — $3 \times 4 \times \cos\left(\dfrac{\pi}{3}\right) = 12 \times \dfrac{1}{2} = 6$.

**Question 2 :** Deux vecteurs $\vec{u}$ et $\vec{v}$ sont orthogonaux si et seulement si :  
A. $\det(\vec{u}, \vec{v}) = 0$  
B. $\vec{u} \cdot \vec{v} = 0$  
C. $\vec{u} + \vec{v} = \vec{0}$  
D. $\|\vec{u}\| = \|\vec{v}\|$  
*Réponse correcte :* B — Le cosinus de $90^\circ$ vaut $0$.

**Question 3 :** Que vaut $\overrightarrow{AB} \cdot \overrightarrow{BA}$ ?  
A. $AB^{2}$  
B. $-AB^{2}$  
C. $0$  
D. $2\,AB$  
*Réponse correcte :* B — $\overrightarrow{AB} \cdot (-\overrightarrow{AB}) = -\|\overrightarrow{AB}\|^{2} = -AB^{2}$.

**Question 4 :** Si $ABCD$ est un carré de côté $5$, alors $\overrightarrow{AB} \cdot \overrightarrow{AD}$ vaut :  
A. $25$  
B. $0$  
C. $-25$  
D. $5\sqrt{2}$  
*Réponse correcte :* B — $(AB) \perp (AD)$.

**Question 5 :** Que vaut $(\vec{u} + \vec{v}) \cdot (\vec{u} - \vec{v})$ ?  
A. $\|\vec{u}\|^{2} + \|\vec{v}\|^{2}$  
B. $\|\vec{u}\|^{2} - \|\vec{v}\|^{2}$  
C. $0$  
D. $2\,\vec{u} \cdot \vec{v}$  
*Réponse correcte :* B — Identité remarquable vectorielle.

**Question 6 :** Si $\|\vec{u} + \vec{v}\| = \|\vec{u} - \vec{v}\|$, alors $\vec{u}$ et $\vec{v}$ sont :  
A. Colinéaires  
B. Orthogonaux  
C. Opposés  
D. Nuls  
*Réponse correcte :* B — En élevant au carré, $4\,\vec{u} \cdot \vec{v} = 0 \Rightarrow \vec{u} \perp \vec{v}$.

**Question 7 :** Le produit scalaire de deux vecteurs est :  
A. Un vecteur  
B. Un nombre réel  
C. Toujours positif  
D. Une droite  
*Réponse correcte :* B — « Scalaire » signifie nombre réel.

**Question 8 :** Si $\|\vec{u}\| = 5$, que vaut $\vec{u} \cdot (2\,\vec{u})$ ?  
A. $10$  
B. $50$  
C. $25$  
D. $100$  
*Réponse correcte :* B — $2\,\|\vec{u}\|^{2} = 2 \times 25 = 50$.
