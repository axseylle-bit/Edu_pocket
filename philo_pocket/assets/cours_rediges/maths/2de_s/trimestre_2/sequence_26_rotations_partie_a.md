# SÉQUENCE 26 : ROTATIONS (PARTIE A : DÉFINITION ET PROPRIÉTÉS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir une rotation** de centre $O$ et d'angle orienté $\alpha$ : $OM' = OM$ et $(\widehat{\overrightarrow{OM} ; \overrightarrow{OM'}}) = \alpha \pmod{2\pi}$.
2. **Construire l'image d'un point, d'un segment, d'une droite ou d'un cercle** par une rotation.
3. **Utiliser les propriétés de conservation** (distances, angles orientés, milieux, aires).

---

## I. Activité préparatoire
Soit $OAB$ un triangle équilatéral direct (sens anti-horaire de $A$ vers $B$ autour de $O$).
1. Comparer les longueurs $OA$ et $OB$, et donner la mesure de l'angle orienté $(\widehat{\overrightarrow{OA} ; \overrightarrow{OB}})$.
2. Par quelle rotation $B$ est-il l'image de $A$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition de la rotation
Soit $O$ un point du plan et $\alpha \in \mathbb{R}$. La **rotation** de centre $O$ et d'angle $\alpha$, notée $r(O, \alpha)$, transforme tout point $M$ en $M'$ tel que :
- Si $M = O$, alors $M' = O$ ($O$ est invariant).
- Si $M \neq O$, alors :
  $$OM' = OM \qquad \text{et} \qquad (\widehat{\overrightarrow{OM} ; \overrightarrow{OM'}}) = \alpha \pmod{2\pi}$$
**Cas particuliers :**
- $\alpha = 0 \pmod{2\pi}$ : l'identité.
- $\alpha = \pi \pmod{2\pi}$ : la symétrie centrale de centre $O$.
- $\alpha = \dfrac{\pi}{2}$ (ou $-\dfrac{\pi}{2}$) : quart de tour direct (ou indirect).

### B. Propriétés fondamentales
- **Propriété angulaire et métrique :** Si $M' = r(M)$ et $N' = r(N)$ ($M \neq N$), alors :
  $$M'N' = MN \qquad \text{et} \qquad (\widehat{\overrightarrow{MN} ; \overrightarrow{M'N'}}) = \alpha \pmod{2\pi}$$
- **Conservations :** La rotation conserve les **distances**, les **angles orientés**, l'**alignement**, les **milieux**, le **parallélisme**, l'**orthogonalité** et les **aires**.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Quart de tour direct et triangle
Soit $ABCD$ un carré de sens direct, de centre $O$. On note $r$ la rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$.
1. Quelles sont les images de $A$, $B$, $C$ et $D$ par $r$ ?
2. En déduire les images des segments $[AB]$ et $[AC]$.

---

## Corrigés détaillés

### Exercice 1
1. $r(A) = B$, $r(B) = C$, $r(C) = D$ et $r(D) = A$.
2. $r([AB]) = [BC]$ et $r([AC]) = [BD]$ (donc $AC = BD$ et $(AC) \perp (BD)$ car l'angle de rotation vaut $\dfrac{\pi}{2}$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Par une rotation de centre $O$ et d'angle $\alpha$, le point $M' = r(M)$ ($M \neq O$) vérifie :  
A. $OM' = |\alpha|\,OM$  
B. $OM' = OM$ et $(\widehat{\overrightarrow{OM} ; \overrightarrow{OM'}}) = \alpha \pmod{2\pi}$  
C. $\overrightarrow{OM'} = \alpha\,\overrightarrow{OM}$  
D. $O$ milieu de $[MM']$  
*Réponse correcte :* B — Définition de la rotation.

**Question 2 :** Une rotation d'angle $\pi$ est :  
A. Une translation  
B. Une symétrie centrale  
C. Une homothétie de rapport $2$  
D. L'identité  
*Réponse correcte :* B — Un demi-tour autour de $O$ équivaut à $S_O$.

**Question 3 :** Si $A' = r(A)$ et $B' = r(B)$ par un quart de tour direct ($+\dfrac{\pi}{2}$), alors les droites $(AB)$ et $(A'B')$ sont :  
A. Parallèles  
B. Perpendiculaires  
C. Confondues  
D. Quelconques  
*Réponse correcte :* B — $(\widehat{\overrightarrow{AB} ; \overrightarrow{A'B'}}) = \dfrac{\pi}{2}$.

**Question 4 :** La rotation conserve :  
A. Uniquement les longueurs  
B. Les longueurs, les angles orientés et les aires  
C. Les coordonnées de tous les points  
D. Le sens de toutes les droites  
*Réponse correcte :* B — C'est un déplacement du plan.

**Question 5 :** Pour $\alpha \neq 0 \pmod{2\pi}$, le nombre de points invariants par $r(O, \alpha)$ est :  
A. $0$  
B. $1$ (le centre $O$)  
C. $2$  
D. Une infinité  
*Réponse correcte :* B — Seul le centre $O$ reste fixe.

**Question 6 :** Si $ABC$ est équilatéral direct, la rotation de centre $A$ et d'angle $+\dfrac{\pi}{3}$ envoie $B$ sur :  
A. $A$  
B. $C$  
C. Le milieu de $[BC]$  
D. Le symétrique de $C$  
*Réponse correcte :* B — $AB = AC$ et $(\widehat{\overrightarrow{AB} ; \overrightarrow{AC}}) = +\dfrac{\pi}{3}$.

**Question 7 :** L'image d'un cercle de rayon $4\text{ cm}$ par une rotation est un cercle de rayon :  
A. $2\text{ cm}$  
B. $4\text{ cm}$  
C. $8\text{ cm}$  
D. $16\text{ cm}$  
*Réponse correcte :* B — Conservation des distances.

**Question 8 :** La réciproque de la rotation $r(O, \alpha)$ est :  
A. $r(O, \alpha)$  
B. $r(O, -\alpha)$  
C. $h(O, -1)$  
D. $r(O, \pi - \alpha)$  
*Réponse correcte :* B — Tourner de $-\alpha$ annule la rotation de $+\alpha$.
