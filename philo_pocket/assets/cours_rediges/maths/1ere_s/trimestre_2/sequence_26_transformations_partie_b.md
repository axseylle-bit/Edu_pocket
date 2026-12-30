# SÉQUENCE 26 : TRANSFORMATIONS DU PLAN (PARTIE B : HOMOTHÉTIES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir une homothétie** de centre $\Omega$ et de rapport $k \neq 0$ et construire l'image d'un point ou d'une figure.
2. **Utiliser la propriété fondamentale** $\overrightarrow{M'N'} = k\overrightarrow{MN}$ et les effets sur les longueurs, aires et angles.
3. **Déterminer l'expression analytique** d'une homothétie dans un repère.

---

## I. Activité préparatoire
Soit $\Omega$ un point du plan et $A, B$ deux points distincts de $\Omega$. On construit $A'$ et $B'$ tels que $\overrightarrow{\Omega A'} = 2\overrightarrow{\Omega A}$ et $\overrightarrow{\Omega B'} = 2\overrightarrow{\Omega B}$.
1. Exprimer $\overrightarrow{A'B'}$ en fonction de $\overrightarrow{AB}$.
2. Que peut-on dire des droites $(AB)$ et $(A'B')$, ainsi que du rapport des longueurs $\dfrac{A'B'}{AB}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition
Soit $\Omega$ un point du plan et $k$ un réel non nul ($k \neq 0$).  
L'**homothétie** de centre $\Omega$ et de rapport $k$, notée $h(\Omega ; k)$, est la transformation du plan qui à tout point $M$ associe le point $M'$ tel que :
$$\overrightarrow{\Omega M'} = k\overrightarrow{\Omega M}$$
- Si $k = 1$, $h$ est l'identité ($M' = M$).
- Si $k = -1$, $h$ est la symétrie centrale de centre $\Omega$.

### 2. Propriété fondamentale et effets géométriques
- **Propriété vectorielle :** Si $h(M) = M'$ et $h(N) = N'$, alors :
  $$\overrightarrow{M'N'} = k\overrightarrow{MN}$$
- **Conséquences :**
  - Les longueurs sont multipliées par $|k|$ : $M'N' = |k| \times MN$.
  - Les aires sont multipliées par $k^{2}$.
  - L'image d'une droite $(d)$ est une droite $(d')$ **parallèle** à $(d)$.
  - L'homothétie conserve les angles orientés, le parallélisme, l'orthogonalité et les milieux (barycentres).

### 3. Expression analytique
Dans un repère $(O ; \vec{i}, \vec{j})$, si $\Omega(a ; b)$, $M(x ; y)$ et $M'(x' ; y') = h(M)$ :
$$\begin{cases} x' = kx + (1 - k)a \\ y' = ky + (1 - k)b \end{cases}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $h$ l'homothétie de centre $\Omega(2 ; -1)$ et de rapport $k = -3$. Calculer les coordonnées de $A' = h(A)$ pour $A(4 ; 1)$.  
**Corrigé :**  
$\overrightarrow{\Omega A'} = -3\overrightarrow{\Omega A}$. Or $\overrightarrow{\Omega A}(4 - 2 ; 1 - (-1)) = (2 ; 2)$.  
Donc $\overrightarrow{\Omega A'}(-6 ; -6)$, soit $x_{A'} = 2 - 6 = -4$ et $y_{A'} = -1 - 6 = -7$.  
Ainsi $A'(-4 ; -7)$.

**Exercice 2 :** Un triangle $ABC$ a une aire de $12\text{ cm}^{2}$. Quelle est l'aire de son image par une homothétie de rapport $k = -\dfrac{1}{2}$ ?  
**Corrigé :** L'aire est multipliée par $k^{2} = \left(-\dfrac{1}{2}\right)^{2} = \dfrac{1}{4}$. Donc $\mathscr{A}' = 12 \times \dfrac{1}{4} = 3\text{ cm}^{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'homothétie de centre $\Omega$ et de rapport $k = -1$ est :  
A. Une translation  
B. Une rotation d'angle $90^{\circ}$  
C. La symétrie centrale de centre $\Omega$  
D. L'identité  
*Réponse correcte :* C — $\overrightarrow{\Omega M'} = -\overrightarrow{\Omega M}$ signifie que $\Omega$ est le milieu de $[MM']$.

**Question 2 :** Si $M' = h(M)$ et $N' = h(N)$ par une homothétie de rapport $k = -2$, alors :  
A. $M'N' = -2MN$  
B. $M'N' = 2MN$  
C. $\overrightarrow{M'N'} = 2\overrightarrow{MN}$  
D. $M'N' = 4MN$  
*Réponse correcte :* B — Une longueur est toujours positive : $M'N' = |-2| \times MN = 2MN$.

**Question 3 :** Si un polygone a une aire de $10\text{ cm}^{2}$, son image par une homothétie de rapport $3$ a pour aire :  
A. $30\text{ cm}^{2}$  
B. $90\text{ cm}^{2}$  
C. $60\text{ cm}^{2}$  
D. $10\text{ cm}^{2}$  
*Réponse correcte :* B — L'aire est multipliée par $k^{2} = 3^{2} = 9$, soit $90\text{ cm}^{2}$.

**Question 4 :** L'image d'une droite $(d)$ ne passant pas par $\Omega$ par une homothétie est :  
A. Une droite perpendiculaire à $(d)$  
B. Une droite parallèle à $(d)$  
C. La droite $(d)$ elle-même  
D. Un cercle  
*Réponse correcte :* B — Comme $\overrightarrow{A'B'} = k\overrightarrow{AB}$, les vecteurs directeurs sont colinéaires.

**Question 5 :** Si $\overrightarrow{AB} = 4\overrightarrow{AC}$, alors $B$ est l'image de $C$ par l'homothétie de centre $A$ et de rapport :  
A. $\dfrac{1}{4}$  
B. $4$  
C. $-4$  
D. $3$  
*Réponse correcte :* B — $\overrightarrow{AB} = 4\overrightarrow{AC}$ correspond directement à la définition.

**Question 6 :** Une homothétie de rapport $k \neq 1$ admet pour points invariants :  
A. Aucun point  
B. Uniquement son centre $\Omega$  
C. Une droite entière  
D. Tous les points du plan  
*Réponse correcte :* B — $\overrightarrow{\Omega M} = k\overrightarrow{\Omega M} \Leftrightarrow (1 - k)\overrightarrow{\Omega M} = \vec{0} \Leftrightarrow M = \Omega$.

**Question 7 :** La réciproque de l'homothétie $h(\Omega ; k)$ est :  
A. $h(\Omega ; -k)$  
B. $h\left(\Omega ; \dfrac{1}{k}\right)$  
C. $h(\Omega ; k^{2})$  
D. $h(\Omega ; 1 - k)$  
*Réponse correcte :* B — $\overrightarrow{\Omega M'} = k\overrightarrow{\Omega M} \Leftrightarrow \overrightarrow{\Omega M} = \dfrac{1}{k}\overrightarrow{\Omega M'}$.

**Question 8 :** Dans un repère, $h$ est donnée par $x' = 2x - 3$ et $y' = 2y + 1$. Quel est son centre $\Omega$ ?  
A. $(3 ; -1)$  
B. $(-3 ; 1)$  
C. $(3 ; 1)$  
D. $(0 ; 0)$  
*Réponse correcte :* A — Le centre est l'unique point invariant : $x = 2x - 3 \Rightarrow x = 3$ et $y = 2y + 1 \Rightarrow y = -1$.
