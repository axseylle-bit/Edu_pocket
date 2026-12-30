# SÉQUENCE 11 : HOMOTHÉTIE (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 (Semaine 10 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir une homothétie** de centre $O$ et de rapport $k \in \mathbb{R}^{*}$ ($h(M) = M' \Leftrightarrow \overrightarrow{OM'} = k\,\overrightarrow{OM}$).
2. **Construire l'image d'un point, d'un segment ou d'une droite** par une homothétie (cas $k > 0$ et $k < 0$).
3. **Appliquer la propriété fondamentale** ($\overrightarrow{M'N'} = k\,\overrightarrow{MN}$) et la conservation du parallélisme, des angles et de l'alignement.

---

## I. Activité préparatoire
Soit $O$ un point fixe et $A, B$ deux points distincts non alignés avec $O$. On construit $A'$ et $B'$ tels que $\overrightarrow{OA'} = 2\,\overrightarrow{OA}$ et $\overrightarrow{OB'} = 2\,\overrightarrow{OB}$.
1. À l'aide du théorème de Thalès, comparer les droites $(A'B')$ et $(AB)$, ainsi que les longueurs $A'B'$ et $AB$.
2. Que se passe-t-il si l'on remplace $2$ par $-2$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition d'une homothétie
Soit $O$ un point du plan et $k$ un réel non nul ($k \in \mathbb{R}^{*}$).
L'**homothétie** de centre $O$ et de rapport $k$, notée $h(O, k)$, est la transformation du plan qui à tout point $M$ associe l'unique point $M'$ tel que :
$$\overrightarrow{OM'} = k\,\overrightarrow{OM}$$
- **Point invariant :** Le centre $O$ est l'unique point invariant (si $k \neq 1$). Si $k = 1$, $h$ est l'identité ; si $k = -1$, $h$ est la symétrie centrale de centre $O$.
- **Alignement :** $O$, $M$ et $M'$ sont toujours alignés. Si $k > 0$, $M$ et $M'$ sont du même côté de $O$ ; si $k < 0$, ils sont de part et d'autre de $O$.

### B. Propriété fondamentale et conséquences
- **Propriété fondamentale :** Si $M' = h(M)$ et $N' = h(N)$, alors :
  $$\overrightarrow{M'N'} = k\,\overrightarrow{MN}$$
- **Conséquences :**
  1. **Longueurs :** $M'N' = |k| \times MN$ (agrandissement si $|k| > 1$, réduction si $|k| < 1$).
  2. **Aires :** Les aires sont multipliées par $k^{2}$.
  3. **Images de figures :** L'image d'une droite $(MN)$ est une droite $(M'N')$ qui lui est **parallèle** ; l'image d'un segment $[MN]$ est le segment $[M'N']$ ; l'image d'un cercle de centre $I$ et de rayon $R$ est le cercle de centre $I' = h(I)$ et de rayon $|k|\,R$.
  4. **Conservations :** L'homothétie conserve l'alignement, les milieux, les rapports de longueurs et les mesures d'angles.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Construction et calculs de longueurs
Soit $ABC$ un triangle tel que $AB = 4\text{ cm}$, $AC = 5\text{ cm}$ et $BC = 6\text{ cm}$. Soit $h$ l'homothétie de centre $A$ et de rapport $k = -\dfrac{1}{2}$.
1. Construire $B' = h(B)$ et $C' = h(C)$.
2. Calculer les longueurs $AB'$, $AC'$ et $B'C'$.
3. Que peut-on dire des droites $(BC)$ et $(B'C')$ ?

### Exercice 2 : Reconnaître une homothétie
Soit $ABCD$ un trapèze de bases $[AB]$ et $[CD]$ telles que $CD = 3\,AB$ et $(AB) // (CD)$ (avec $\overrightarrow{DC} = 3\,\overrightarrow{AB}$). Les diagonales $[AC]$ et $[BD]$ se coupent en $O$.
1. Exprimer $\overrightarrow{OC}$ en fonction de $\overrightarrow{OA}$, et $\overrightarrow{OD}$ en fonction de $\overrightarrow{OB}$.
2. Identifier l'homothétie qui transforme $A$ en $C$ et $B$ en $D$.

---

## Corrigés détaillés

### Exercice 1
1. $B'$ est tel que $\overrightarrow{AB'} = -\dfrac{1}{2}\,\overrightarrow{AB}$ (sur $(AB)$, du côté opposé à $B$ par rapport à $A$, à $2\text{ cm}$ de $A$), et $C'$ tel que $\overrightarrow{AC'} = -\dfrac{1}{2}\,\overrightarrow{AC}$.
2. $AB' = \left|-\dfrac{1}{2}\right| \times 4 = 2\text{ cm}$ ; $AC' = \dfrac{1}{2} \times 5 = 2{,}5\text{ cm}$ ; $B'C' = \dfrac{1}{2} \times 6 = 3\text{ cm}$.
3. Par la propriété fondamentale, $\overrightarrow{B'C'} = -\dfrac{1}{2}\,\overrightarrow{BC}$, donc $(B'C') // (BC)$.

### Exercice 2
1. Les triangles $OAB$ et $OCD$ sont en configuration de Thalès (papillon) : $\dfrac{OC}{OA} = \dfrac{OD}{OB} = \dfrac{CD}{AB} = 3$. Comme $O$ est entre $A$ et $C$ et entre $B$ et $D$, on a $\overrightarrow{OC} = -3\,\overrightarrow{OA}$ et $\overrightarrow{OD} = -3\,\overrightarrow{OB}$.
2. C'est l'homothétie de centre $O$ et de rapport $k = -3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'image de $M$ par l'homothétie de centre $O$ et de rapport $k$ vérifie :  
A. $\overrightarrow{OM} = k\,\overrightarrow{OM'}$  
B. $\overrightarrow{OM'} = k\,\overrightarrow{OM}$  
C. $\overrightarrow{MM'} = k\,\overrightarrow{OM}$  
D. $OM' = OM + k$  
*Réponse correcte :* B — Définition vectorielle de l'homothétie.

**Question 2 :** Si $h$ est une homothétie de rapport $k = -3$, alors les longueurs sont multipliées par :  
A. $-3$  
B. $3$  
C. $9$  
D. $\dfrac{1}{3}$  
*Réponse correcte :* B — $M'N' = |k|\,MN = 3\,MN$.

**Question 3 :** Par une homothétie de rapport $k = 2$, l'aire d'un triangle est multipliée par :  
A. $2$  
B. $4$  
C. $8$  
D. $\sqrt{2}$  
*Réponse correcte :* B — Les aires sont multipliées par $k^{2} = 4$.

**Question 4 :** Une homothétie de rapport $k = -1$ est :  
A. Une translation  
B. Une symétrie centrale de centre $O$  
C. Une symétrie axiale  
D. L'identité  
*Réponse correcte :* B — $\overrightarrow{OM'} = -\overrightarrow{OM}$ signifie que $O$ est le milieu de $[MM']$.

**Question 5 :** L'image d'une droite $(d)$ ne passant pas par $O$ par une homothétie de centre $O$ est :  
A. Une droite perpendiculaire à $(d)$  
B. La droite $(d)$ elle-même  
C. Une droite strictement parallèle à $(d)$ (si $k \neq 1$)  
D. Un cercle  
*Réponse correcte :* C — $\overrightarrow{M'N'} = k\,\overrightarrow{MN}$ assure le parallélisme.

**Question 6 :** Si $\overrightarrow{AB} = 4\,\overrightarrow{AC}$, alors $B$ est l'image de $C$ par l'homothétie :  
A. De centre $A$ et de rapport $4$  
B. De centre $A$ et de rapport $\dfrac{1}{4}$  
C. De centre $B$ et de rapport $4$  
D. De centre $C$ et de rapport $4$  
*Réponse correcte :* A — $\overrightarrow{AB} = 4\,\overrightarrow{AC}$ correspond à $h(A, 4)(C) = B$.

**Question 7 :** Pour tout $k \in \mathbb{R}^{*} \setminus \{1\}$, l'homothétie $h(O, k)$ possède :  
A. Aucun point invariant  
B. Un unique point invariant, le centre $O$  
C. Une droite de points invariants  
D. Deux points invariants  
*Réponse correcte :* B — $\overrightarrow{OM} = k\,\overrightarrow{OM} \Leftrightarrow (1 - k)\overrightarrow{OM} = \vec{0} \Leftrightarrow M = O$.

**Question 8 :** L'image d'un cercle de rayon $6\text{ cm}$ par une homothétie de rapport $k = -\dfrac{1}{3}$ est un cercle de rayon :  
A. $-2\text{ cm}$  
B. $2\text{ cm}$  
C. $18\text{ cm}$  
D. $\dfrac{2}{3}\text{ cm}$  
*Réponse correcte :* B — $R' = \left|-\dfrac{1}{3}\right| \times 6 = 2\text{ cm}$.
