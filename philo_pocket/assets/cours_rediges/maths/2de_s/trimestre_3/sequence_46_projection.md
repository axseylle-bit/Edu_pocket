# SÉQUENCE 46 : PROJECTION DANS LE PLAN

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir la projection** sur une droite $(\mathcal{D})$ parallèlement à une direction $(\Delta)$ sécante à $(\mathcal{D})$.
2. **Distinguer la projection orthogonale** (cas $(\Delta) \perp (\mathcal{D})$) d'une projection oblique.
3. **Utiliser les propriétés de conservation** de la projection (alignement, milieu, barycentre, théorème de Thalès).

---

## I. Activité préparatoire
Soient $(\mathcal{D})$ et $(\Delta)$ deux droites sécantes du plan.
À tout point $M$, on associe le point $M'$ d'intersection de $(\mathcal{D})$ avec la parallèle à $(\Delta)$ passant par $M$.
Que vaut $M'$ si $M \in (\mathcal{D})$ ? Et si $M$ et $N$ appartiennent à une même parallèle à $(\Delta)$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et cas particulier
Soient $(\mathcal{D})$ et $(\Delta)$ deux droites sécantes.
La **projection** $p$ sur $(\mathcal{D})$ parallèlement à $(\Delta)$ associe à tout point $M$ l'unique point $M' \in (\mathcal{D})$ tel que $(MM') // (\Delta)$ (ou $M' = M$ si $M \in (\mathcal{D})$).
- **Points invariants :** L'ensemble des points invariants par $p$ est exactement la droite $(\mathcal{D})$ ($p \circ p = p$).
- **Projection orthogonale :** lorsque $(\Delta) \perp (\mathcal{D})$.

### B. Propriétés de conservation
- **Alignement et milieu :** L'image du milieu $I$ de $[AB]$ par $p$ est le milieu $I'$ de $[A'B']$.
- **Conservation du coefficient de colinéarité (Thalès) :** Si $\overrightarrow{CD} = k\,\overrightarrow{AB}$, alors leurs projetés vérifient $\overrightarrow{C'D'} = k\,\overrightarrow{A'B'}$.
- **Barycentre :** La projection conserve le barycentre de points pondérés.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Partage d'un segment et parallélogramme
Soit $ABCD$ un parallélogramme et $I$ le milieu de $[AB]$. Soit $p$ la projection sur $(CD)$ parallèlement à $(AD)$.
1. Déterminer $p(A)$, $p(B)$, $p(C)$, $p(D)$ et $p(I)$.
2. En déduire que $p(I)$ est le milieu de $[CD]$.

---

## Corrigés détaillés

### Exercice 1
1. $(AA') // (AD)$ coupe $(CD)$ en $D$, donc $p(A) = D$. De même $(BC) // (AD)$ donc $p(B) = C$. Comme $C, D \in (CD)$, $p(C) = C$ et $p(D) = D$.
2. Par conservation du milieu par la projection $p$, $p(I)$ est le milieu de $[p(A)p(B)] = [DC]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble des points invariants d'une projection sur $(\mathcal{D})$ parallèlement à $(\Delta)$ est :  
A. La droite $(\Delta)$  
B. La droite $(\mathcal{D})$  
C. Le point d'intersection $(\mathcal{D}) \cap (\Delta)$ uniquement  
D. Vide  
*Réponse correcte :* B — Tout point déjà sur $(\mathcal{D})$ reste fixe.

**Question 2 :** Si $p$ est une projection, que vaut $p(p(M))$ ?  
A. $M$  
B. $p(M)$  
C. Le symétrique de $M$  
D. Indéfini  
*Réponse correcte :* B — $p(M) \in (\mathcal{D})$, qui est invariant par $p$.

**Question 3 :** Une projection sur $(\mathcal{D})$ parallèlement à $(\Delta)$ est dite orthogonale lorsque :  
A. $(\Delta) // (\mathcal{D})$  
B. $(\Delta) \perp (\mathcal{D})$  
C. $(\Delta) = (\mathcal{D})$  
D. Elle conserve les longueurs  
*Réponse correcte :* B — La direction de projection est perpendiculaire à $(\mathcal{D})$.

**Question 4 :** La projection conserve :  
A. Toutes les longueurs  
B. Les milieux et les rapports de colinéarité  
C. Tous les angles  
D. Les aires  
*Réponse correcte :* B — Conséquence directe du théorème de Thalès.

**Question 5 :** Dans un repère $(O, \vec{i}, \vec{j})$, le projeté de $M(3 ; 5)$ sur $(Ox)$ parallèlement à $(Oy)$ a pour coordonnées :  
A. $(0 ; 5)$  
B. $(3 ; 0)$  
C. $(5 ; 3)$  
D. $(0 ; 0)$  
*Réponse correcte :* B — On garde l'abscisse $3$ et l'ordonnée devient $0$.

**Question 6 :** Une projection est-elle une bijection du plan sur $(\mathcal{D})$ ?  
A. Oui, à chaque point de $(\mathcal{D})$ correspond un unique antécédent  
B. Non, tous les points d'une parallèle à $(\Delta)$ ont la même image  
C. Oui, si elle est orthogonale  
D. Non, car $(\mathcal{D})$ n'a pas d'image  
*Réponse correcte :* B — Une infinité de points (toute la droite parallèle à $(\Delta)$) se projettent sur le même point.

**Question 7 :** Si $\overrightarrow{AB} = 3\,\overrightarrow{CD}$, alors les projetés vérifient :  
A. $\overrightarrow{A'B'} = 3\,\overrightarrow{C'D'}$  
B. $\overrightarrow{A'B'} = \dfrac{1}{3}\,\overrightarrow{C'D'}$  
C. $A'B' = AB$  
D. $C'D' = 0$ toujours  
*Réponse correcte :* A — Conservation du coefficient de colinéarité.

**Question 8 :** La projection orthogonale d'un point $M$ sur $(\mathcal{D})$ réalise :  
A. La plus grande distance de $M$ à $(\mathcal{D})$  
B. La plus courte distance de $M$ à $(\mathcal{D})$  
C. Le milieu de $(\mathcal{D})$  
D. Une rotation de $90^\circ$  
*Réponse correcte :* B — $MH \le MN$ pour tout $N \in (\mathcal{D})$.
