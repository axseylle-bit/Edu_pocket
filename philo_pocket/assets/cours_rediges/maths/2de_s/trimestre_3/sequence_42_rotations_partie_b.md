# SÉQUENCE 42 : ROTATIONS (PARTIE B : APPLICATIONS GÉOMÉTRIQUES ET POLYGONES RÉGULIERS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Composer deux rotations de même centre** $O$ : $r(O, \beta) \circ r(O, \alpha) = r(O, \alpha + \beta)$.
2. **Caractériser un polygone régulier** inscrit dans un cercle de centre $O$ par invariance sous la rotation $r\left(O, \dfrac{2\pi}{n}\right)$.
3. **Utiliser une rotation** pour démontrer des égalités de longueurs, des angles ou des alignements.

---

## I. Activité préparatoire
Soit $OAB$ et $OCD$ deux triangles équilatéraux directs partageant le sommet $O$ (avec $A, B, C, D$ non alignés).
Par quelle rotation peut-on passer du triangle $OAC$ au triangle $OBD$ ? En déduire la comparaison de $AC$ et $BD$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Composée de rotations de même centre
Pour tout point $O$ et tous angles $\alpha, \beta \in \mathbb{R}$ :
$$r(O, \beta) \circ r(O, \alpha) = r(O, \alpha + \beta)$$
La composée est **commutative** lorsqu'elles ont le même centre.

### B. Polygones réguliers
Un polygone convexe $A_1 A_2 \dots A_n$ ($n \ge 3$) est **régulier** si tous ses côtés ont la même longueur et tous ses angles ont la même mesure.
- Il est inscriptible dans un cercle de centre $O$, et la rotation $r\left(O, \dfrac{2\pi}{n}\right)$ (dans le sens direct) transforme chaque sommet $A_k$ en $A_{k+1}$ (et $A_n$ en $A_1$).
- **Angle au centre :** $\dfrac{2\pi}{n} = \dfrac{360^\circ}{n}$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Démonstration par rotation
Dans l'activité préparatoire, $OAB$ et $OCD$ sont deux triangles équilatéraux directs. Soit $r$ la rotation de centre $O$ et d'angle $+\dfrac{\pi}{3}$.
1. Déterminer $r(A)$ et $r(C)$.
2. En déduire que $AC = BD$ et calculer la mesure de l'angle orienté $(\widehat{\overrightarrow{AC} ; \overrightarrow{BD}})$.

---

## Corrigés détaillés

### Exercice 1
1. $r(A) = B$ (car $OA = OB$ et $(\widehat{\overrightarrow{OA} ; \overrightarrow{OB}}) = +\dfrac{\pi}{3}$) et $r(C) = D$.
2. Par conservation des longueurs et propriété angulaire de la rotation : $BD = AC$ et $(\widehat{\overrightarrow{AC} ; \overrightarrow{BD}}) = \dfrac{\pi}{3} \pmod{2\pi}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La composée $r\left(O, \dfrac{\pi}{3}\right) \circ r\left(O, \dfrac{\pi}{6}\right)$ est :  
A. $r\left(O, \dfrac{\pi}{2}\right)$  
B. $r\left(O, \dfrac{\pi}{6}\right)$  
C. Une translation  
D. L'identité  
*Réponse correcte :* A — $\dfrac{\pi}{3} + \dfrac{\pi}{6} = \dfrac{\pi}{2}$.

**Question 2 :** Un hexagone régulier est invariant par une rotation de centre $O$ et d'angle :  
A. $\dfrac{\pi}{2}$  
B. $\dfrac{\pi}{3}$  
C. $\dfrac{\pi}{4}$  
D. $\dfrac{2\pi}{5}$  
*Réponse correcte :* B — $\dfrac{2\pi}{6} = \dfrac{\pi}{3}$ ($60^\circ$).

**Question 3 :** L'angle au centre d'un pentagone régulier vaut :  
A. $60^\circ$  
B. $72^\circ$  
C. $90^\circ$  
D. $108^\circ$  
*Réponse correcte :* B — $\dfrac{360^\circ}{5} = 72^\circ$.

**Question 4 :** La composée $r(O, \alpha) \circ r(O, -\alpha)$ est :  
A. $r(O, 2\alpha)$  
B. L'identité du plan  
C. La symétrie centrale $S_O$  
D. Une translation  
*Réponse correcte :* B — $\alpha + (-\alpha) = 0 \pmod{2\pi}$.

**Question 5 :** Si $r(O, \alpha)$ envoie $[AB]$ sur $[CD]$, alors :  
A. $AB = CD$ et $(\widehat{\overrightarrow{AB} ; \overrightarrow{CD}}) = \alpha \pmod{2\pi}$  
B. $(AB) // (CD)$ toujours  
C. $CD = 2\,AB$  
D. $O$ est le milieu de $[AB]$  
*Réponse correcte :* A — Propriétés métrique et angulaire de la rotation.

**Question 6 :** L'angle intérieur d'un triangle équilatéral est :  
A. $45^\circ$  
B. $60^\circ$  
C. $90^\circ$  
D. $120^\circ$  
*Réponse correcte :* B — $\dfrac{180^\circ}{3} = 60^\circ$.

**Question 7 :** Deux rotations de même centre :  
A. Ne commutent jamais  
B. Commutent toujours  
C. Donnent toujours une symétrie  
D. Donnent toujours une homothétie  
*Réponse correcte :* B — $\alpha + \beta = \beta + \alpha$.

**Question 8 :** La composée $r\left(O, \dfrac{\pi}{2}\right) \circ r\left(O, \dfrac{\pi}{2}\right)$ est :  
A. L'identité  
B. La symétrie centrale de centre $O$  
C. Un quart de tour  
D. Une symétrie axiale  
*Réponse correcte :* B — $\dfrac{\pi}{2} + \dfrac{\pi}{2} = \pi$, qui correspond à $S_O$.
