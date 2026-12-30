# SÉQUENCE 34 : TRANSFORMATIONS DU PLAN (PARTIE C : ISOMÉTRIES ET COMPOSÉES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir une isométrie du plan** et distinguer déplacements (directes) et antidéplacements (indirectes).
2. **Décomposer une translation ou une rotation** en composée de deux symétries axiales.
3. **Identifier la nature de la composée** de deux transformations simples du plan.

---

## I. Activité préparatoire
Soient $(d_1)$ et $(d_2)$ deux droites du plan, $s_1$ et $s_2$ les symétries orthogonales par rapport à $(d_1)$ et $(d_2)$.
1. Que obtient-on si l'on applique successivement $s_1$ puis $s_2$ lorsque $(d_1) \parallel (d_2)$ ?
2. Que obtient-on lorsque $(d_1)$ et $(d_2)$ sont sécantes en un point $O$ et forment un angle $\alpha$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et classification des isométries
Une **isométrie** du plan est une transformation qui **conserve les distances** : pour tous points $M, N$ d'images $M', N'$, $M'N' = MN$.
- **Conservation :** Une isométrie conserve les longueurs, les aires, le parallélisme, l'orthogonalité, les milieux et les mesures géométriques d'angles.
- **Déplacements (isométries directes) :** conservent les angles orientés (ex. : translation, rotation, symétrie centrale).
- **Antidéplacements (isométries indirectes) :** changent tout angle orienté en son opposé (ex. : symétrie axiale, symétrie glissée).

### 2. Composée de deux symétries axiales $s_{(d_2)} \circ s_{(d_1)}$
- Si $(d_1) \parallel (d_2)$, $s_{(d_2)} \circ s_{(d_1)}$ est une **translation** de vecteur $2\overrightarrow{HH'}$ (où $H \in (d_1)$, $H' \in (d_2)$ et $(HH') \perp (d_1)$).
- Si $(d_1)$ et $(d_2)$ sont sécantes en $O$, $s_{(d_2)} \circ s_{(d_1)}$ est une **rotation** de centre $O$ et d'angle $2(\vec{u}_1, \vec{u}_2)$, où $\vec{u}_1$ et $\vec{u}_2$ dirigent $(d_1)$ et $(d_2)$.

### 3. Composée de translations et de rotations
- La composée de deux translations $t_{\vec{v}} \circ t_{\vec{u}}$ est la translation $t_{\vec{u} + \vec{v}}$.
- La composée de deux rotations de même centre $r(\Omega ; \beta) \circ r(\Omega ; \alpha)$ est la rotation $r(\Omega ; \alpha + \beta)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soient $(d_1)$ et $(d_2)$ deux droites perpendiculaires en $O$. Quelle est la nature de $s_{(d_2)} \circ s_{(d_1)}$ ?  
**Corrigé :** $(d_1)$ et $(d_2)$ sont sécantes en $O$ et forment un angle de $\dfrac{\pi}{2}$. La composée est la rotation de centre $O$ et d'angle $2 \times \dfrac{\pi}{2} = \pi$, c'est-à-dire la **symétrie centrale de centre $O$**.

**Exercice 2 :** Quelle est la composée de $t_{\vec{u}}$ avec $\vec{u}(2 ; -3)$ suivie de $t_{\vec{v}}$ avec $\vec{v}(-2 ; 3)$ ?  
**Corrigé :** $t_{\vec{v}} \circ t_{\vec{u}} = t_{\vec{u} + \vec{v}} = t_{\vec{0}}$ : c'est l'**identité** du plan.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une isométrie du plan est une transformation qui conserve :  
A. Uniquement les angles  
B. Les distances  
C. Uniquement les directions  
D. Les coordonnées  
*Réponse correcte :* B — Étymologiquement, *iso-métrie* signifie même mesure (distances).

**Question 2 :** Laquelle de ces transformations est un antidéplacement (isométrie indirecte) ?  
A. La translation  
B. La rotation  
C. La symétrie axiale  
D. La symétrie centrale  
*Réponse correcte :* C — La symétrie axiale inverse l'orientation des angles.

**Question 3 :** La composée de deux symétries axiales d'axes parallèles est :  
A. Une rotation  
B. Une translation  
C. Une symétrie centrale  
D. Une homothétie  
*Réponse correcte :* B — Translation de vecteur orthogonal aux deux axes et de norme double de leur distance.

**Question 4 :** La composée de deux symétries axiales d'axes sécants en $O$ faisant un angle de $30^{\circ}$ est une rotation d'angle :  
A. $30^{\circ}$  
B. $15^{\circ}$  
C. $60^{\circ}$  
D. $90^{\circ}$  
*Réponse correcte :* C — L'angle de la rotation est le double de l'angle entre les deux axes.

**Question 5 :** La composée de deux symétries axiales d'axes perpendiculaires en $O$ est :  
A. L'identité  
B. La symétrie centrale de centre $O$  
C. Une translation  
D. Une rotation de $90^{\circ}$  
*Réponse correcte :* B — Rotation de centre $O$ et d'angle $2 \times 90^{\circ} = 180^{\circ}$.

**Question 6 :** L'homothétie de rapport $k = 2$ est-elle une isométrie ?  
A. Oui  
B. Non, car les distances sont multipliées par $2$  
C. Seulement si le centre est $O$  
D. Oui, car elle conserve les angles  
*Réponse correcte :* B — Seules les homothéties de rapport $1$ ou $-1$ sont des isométries.

**Question 7 :** La composée $r(\Omega ; 40^{\circ}) \circ r(\Omega ; 50^{\circ})$ est :  
A. $r(\Omega ; 10^{\circ})$  
B. $r(\Omega ; 90^{\circ})$  
C. Une translation  
D. Une symétrie axiale  
*Réponse correcte :* B — On additionne les angles : $40^{\circ} + 50^{\circ} = 90^{\circ}$.

**Question 8 :** La réciproque d'une symétrie axiale $s_{(d)}$ est :  
A. $t_{\vec{u}}$  
B. $s_{(d)}$ elle-même  
C. Une symétrie centrale  
D. L'identité  
*Réponse correcte :* B — $s_{(d)} \circ s_{(d)} = \text{Id}$ (elle est involutive).
