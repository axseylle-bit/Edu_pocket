# SÉQUENCE 44 : TRANSFORMATIONS DU PLAN (ROTATION)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir la rotation** de centre $\Omega$ et d'angle orienté $\theta$ et construire l'image d'un point.
2. **Utiliser les propriétés caractéristiques** d'une rotation : conservation des distances, des angles orientés, et relation $(\overrightarrow{MN}, \overrightarrow{M'N'}) = \theta \pmod{2\pi}$.
3. **Déterminer l'expression analytique** d'une rotation dans un repère orthonormé direct.

---

## I. Activité préparatoire
Soit $ABCD$ un carré direct de centre $O$.
1. Quel est l'angle orienté $(\overrightarrow{OA}, \overrightarrow{OB})$ ? Et $(\overrightarrow{OB}, \overrightarrow{OC})$ ?
2. Par quelle rotation le point $A$ a-t-il pour image $B$, $B$ pour image $C$, $C$ pour image $D$ et $D$ pour image $A$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition
Soit $\Omega$ un point du plan et $\theta$ un réel.  
La **rotation** de centre $\Omega$ et d'angle $\theta$, notée $r(\Omega ; \theta)$, est la transformation qui laisse $\Omega$ invariant et qui à tout point $M \neq \Omega$ associe $M'$ tel que :
$$\begin{cases} \Omega M' = \Omega M \\ (\overrightarrow{\Omega M}, \overrightarrow{\Omega M'}) = \theta \pmod{2\pi} \end{cases}$$
- Si $\theta = 0 \pmod{2\pi}$, $r$ est l'identité.
- Si $\theta = \pi \pmod{2\pi}$, $r$ est la symétrie centrale de centre $\Omega$.

### 2. Propriété fondamentale et effets géométriques
- **Propriété fondamentale :** Si $r(M) = M'$ et $r(N) = N'$ ($M \neq N$), alors :
  $$M'N' = MN \quad \text{et} \quad (\overrightarrow{MN}, \overrightarrow{M'N'}) = \theta \pmod{2\pi}$$
- La rotation est un **déplacement** (isométrie directe) : elle conserve les longueurs, les aires, les angles orientés, les milieux et transforme une droite en une droite faisant un angle $\theta$ avec elle.
- **Réciproque :** La réciproque de $r(\Omega ; \theta)$ est $r(\Omega ; -\theta)$.

### 3. Expression analytique (centre $O$)
Dans un repère orthonormé direct $(O ; \vec{i}, \vec{j})$, l'image $M'(x' ; y')$ de $M(x ; y)$ par $r(O ; \theta)$ est donnée par :
$$\begin{cases} x' = x\cos\theta - y\sin\theta \\ y' = x\sin\theta + y\cos\theta \end{cases}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dans un repère orthonormé direct, déterminer les coordonnées de $A' = r\left(O ; \dfrac{\pi}{2}\right)(A)$ pour $A(3 ; -2)$.  
**Corrigé :** $\cos\left(\dfrac{\pi}{2}\right) = 0$ et $\sin\left(\dfrac{\pi}{2}\right) = 1$, donc :
$x' = 3(0) - (-2)(1) = 2$ et $y' = 3(1) + (-2)(0) = 3$. Ainsi $A'(2 ; 3)$.

**Exercice 2 :** Soit $ABC$ un triangle équilatéral direct. Quelle est l'image de $B$ par la rotation de centre $A$ et d'angle $\dfrac{\pi}{3}$ ?  
**Corrigé :** Comme $ABC$ est équilatéral direct, $AB = AC$ et $(\overrightarrow{AB}, \overrightarrow{AC}) = \dfrac{\pi}{3} \pmod{2\pi}$. Donc $r\left(A ; \dfrac{\pi}{3}\right)(B) = C$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une rotation d'angle $\pi$ et de centre $\Omega$ est :  
A. L'identité  
B. La symétrie centrale de centre $\Omega$  
C. Une translation  
D. Une symétrie axiale  
*Réponse correcte :* B — $\Omega M' = \Omega M$ et $(\overrightarrow{\Omega M}, \overrightarrow{\Omega M'}) = \pi$, donc $\Omega$ est le milieu de $[MM']$.

**Question 2 :** Si $M' = r(\Omega ; \theta)(M)$ et $N' = r(\Omega ; \theta)(N)$, alors $(\overrightarrow{MN}, \overrightarrow{M'N'})$ vaut modulo $2\pi$ :  
A. $0$  
B. $\theta$  
C. $-\theta$  
D. $2\theta$  
*Réponse correcte :* B — Tout vecteur est tourné d'un angle $\theta$.

**Question 3 :** Par la rotation de centre $O$ et d'angle $\dfrac{\pi}{2}$, l'image de $M(x ; y)$ a pour coordonnées :  
A. $(y ; -x)$  
B. $(-y ; x)$  
C. $(-x ; -y)$  
D. $(y ; x)$  
*Réponse correcte :* B — $x' = -y$ et $y' = x$.

**Question 4 :** La réciproque de $r\left(\Omega ; \dfrac{\pi}{3}\right)$ est :  
A. $r\left(\Omega ; \dfrac{2\pi}{3}\right)$  
B. $r\left(\Omega ; -\dfrac{\pi}{3}\right)$  
C. $r\left(\Omega ; \dfrac{\pi}{3}\right)$  
D. $t_{\vec{u}}$  
*Réponse correcte :* B — On tourne du même angle en sens inverse.

**Question 5 :** Une rotation d'angle $\theta \neq 0 \pmod{2\pi}$ admet pour point invariant :  
A. Aucun point  
B. Uniquement son centre $\Omega$  
C. Une droite  
D. Tous les points  
*Réponse correcte :* B — Seul le centre $\Omega$ reste fixe.

**Question 6 :** L'image d'un cercle $\mathscr{C}(I ; R)$ par une rotation $r$ est :  
A. Une ellipse  
B. Un cercle de centre $r(I)$ et de rayon $R$  
C. Une droite  
D. Un cercle de rayon $2R$  
*Réponse correcte :* B — La rotation conserve les distances donc le rayon $R$.

**Question 7 :** Deux rotations de même centre $r(\Omega ; \alpha)$ et $r(\Omega ; \beta)$ composées donnent :  
A. $r(\Omega ; \alpha \times \beta)$  
B. $r(\Omega ; \alpha + \beta)$  
C. Une translation  
D. Une homothétie  
*Réponse correcte :* B — Les angles s'ajoutent.

**Question 8 :** L'image d'une droite $(d)$ par une rotation d'angle $\dfrac{\pi}{2}$ est une droite $(d')$ :  
A. Parallèle à $(d)$  
B. Perpendiculaire à $(d)$  
C. Confondue avec $(d)$  
D. Formant un angle de $45^{\circ}$  
*Réponse correcte :* B — L'angle entre $(d)$ et $(d')$ vaut $\dfrac{\pi}{2}$, donc elles sont perpendiculaires.
