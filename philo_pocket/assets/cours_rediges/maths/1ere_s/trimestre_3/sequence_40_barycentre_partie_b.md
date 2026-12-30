# SÉQUENCE 40 : BARYCENTRE (PARTIE B : LIGNES DE NIVEAU, ALIGNEMENT ET CONCOURS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Démontrer l'alignement de points** et le **concours de droites** à l'aide de l'associativité du barycentre.
2. **Déterminer des lieux géométriques** (lignes de niveau) du type $\|\alpha\overrightarrow{MA} + \beta\overrightarrow{MB}\| = k$ ou $\alpha MA^{2} + \beta MB^{2} = k$.
3. **Identifier une droite, un cercle ou le plan** comme ensemble de points $M$ vérifiant une relation métrique ou vectorielle.

---

## I. Activité préparatoire
Soient $A$ et $B$ deux points distincts tels que $AB = 6$, et $I$ le milieu de $[AB]$.
1. Réduire la somme vectorielle $\overrightarrow{MA} + \overrightarrow{MB}$ en fonction de $\overrightarrow{MI}$.
2. Quel est l'ensemble des points $M$ du plan tels que $\|\overrightarrow{MA} + \overrightarrow{MB}\| = 8$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Alignement et concours de droites
- Pour prouver que trois points $A, B, G$ sont **alignés**, il suffit de montrer que l'un est barycentre des deux autres (avec somme des coefficients non nulle).
- Pour prouver que trois droites sont **concourantes** en $G$, on exprime $G$ comme barycentre de trois points $(A ; \alpha), (B ; \beta), (C ; \gamma)$ et on utilise l'**associativité** pour montrer que $G$ appartient à chacune des trois droites.

### 2. Lignes de niveau vectorielles
Soient $G = \text{Bar}\{(A ; \alpha), (B ; \beta)\}$ avec $\alpha + \beta \neq 0$, et $k \ge 0$ :
- $\|\alpha\overrightarrow{MA} + \beta\overrightarrow{MB}\| = k \iff |\alpha + \beta| \cdot MG = k \iff MG = \dfrac{k}{|\alpha + \beta|}$ : c'est le **cercle** de centre $G$ et de rayon $r = \dfrac{k}{|\alpha + \beta|}$ (ou $\{G\}$ si $k = 0$).
- $\|\alpha\overrightarrow{MA} + \beta\overrightarrow{MB}\| = \|\gamma\overrightarrow{MC} + \delta\overrightarrow{MD}\|$ se ramène à $|\alpha + \beta| MG = |\gamma + \delta| MG'$ (médiatrice si $|\alpha + \beta| = |\gamma + \delta|$).

### 3. Lignes de niveau scalaires : $\alpha MA^{2} + \beta MB^{2} = k$
Si $\alpha + \beta \neq 0$ et $G = \text{Bar}\{(A ; \alpha), (B ; \beta)\}$, en développant $\overrightarrow{MA} = \overrightarrow{MG} + \overrightarrow{GA}$ :
$$\alpha MA^{2} + \beta MB^{2} = (\alpha + \beta)MG^{2} + \alpha GA^{2} + \beta GB^{2}$$
On en déduit $MG^{2} = c$ : l'ensemble est soit **vide** ($c < 0$), soit réduit au **point $G$** ($c = 0$), soit un **cercle** de centre $G$ et de rayon $\sqrt{c}$ ($c > 0$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soient $A$ et $B$ deux points tels que $AB = 4$. Déterminer l'ensemble $(\mathscr{E})$ des points $M$ du plan tels que $\|2\overrightarrow{MA} + \overrightarrow{MB}\| = \|3\overrightarrow{MA} - \overrightarrow{MB}\|$.  
**Corrigé :**  
Soit $G = \text{Bar}\{(A ; 2), (B ; 1)\}$ (somme $3$) et $H = \text{Bar}\{(A ; 3), (B ; -1)\}$ (somme $2$).  
La relation devient : $\|3\overrightarrow{MG}\| = \|2\overrightarrow{MH}\| \iff 3MG = 2MH$. (Ou si les coefficients donnent des sommes égales : médiatrice.)  
*Variante classique :* Si $\|2\overrightarrow{MA} + \overrightarrow{MB}\| = 6$, alors $3MG = 6 \iff MG = 2$ : $(\mathscr{E})$ est le cercle de centre $G$ et de rayon $2$.

**Exercice 2 :** Soit $I$ le milieu de $[AB]$ avec $AB = 6$. Déterminer l'ensemble des points $M$ tels que $MA^{2} + MB^{2} = 26$.  
**Corrigé :** D'après le théorème de la médiane : $MA^{2} + MB^{2} = 2MI^{2} + \dfrac{AB^{2}}{2} = 2MI^{2} + 18$.  
Donc $2MI^{2} + 18 = 26 \iff 2MI^{2} = 8 \iff MI^{2} = 4 \iff MI = 2$.  
L'ensemble est le cercle de centre $I$ et de rayon $2$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $G = \text{Bar}\{(A ; 2), (B ; 3)\}$, l'ensemble des points $M$ tels que $\|2\overrightarrow{MA} + 3\overrightarrow{MB}\| = 15$ est :  
A. Une droite  
B. Le cercle de centre $G$ et de rayon $3$  
C. Le cercle de centre $G$ et de rayon $15$  
D. La médiatrice de $[AB]$  
*Réponse correcte :* B — $5MG = 15 \iff MG = 3$.

**Question 2 :** L'ensemble des points $M$ tels que $\|\overrightarrow{MA} + \overrightarrow{MB}\| = \|\overrightarrow{MA} - \overrightarrow{MB}\|$ est :  
A. La médiatrice de $[AB]$  
B. Le cercle de diamètre $[AB]$  
C. La droite $(AB)$  
D. L'ensemble vide  
*Réponse correcte :* B — $2MI = AB \iff MI = \dfrac{AB}{2}$, donc le cercle de centre $I$ et de rayon $\dfrac{AB}{2}$.

**Question 3 :** Si $MG^{2} = -5$, l'ensemble des points $M$ est :  
A. Le point $G$  
B. Un cercle  
C. L'ensemble vide $\emptyset$  
D. Tout le plan  
*Réponse correcte :* C — Un carré de distance est toujours $\ge 0$.

**Question 4 :** Pour démontrer que trois droites sont concourantes en $G$, on utilise :  
A. Le produit scalaire  
B. L'associativité du barycentre  
C. Le théorème de Thalès  
D. La relation de Chasles uniquement  
*Réponse correcte :* B — Le barycentre partiel montre que $G$ appartient à chacune des trois droites.

**Question 5 :** L'ensemble des points $M$ vérifiant $\|3\overrightarrow{MA} - \overrightarrow{MB}\| = \|2\overrightarrow{MC}\|$ est :  
A. Un cercle  
B. Une médiatrice  
C. Un point  
D. Une parabole  
*Réponse correcte :* B — $2MH = 2MC \iff MH = MC$, soit la médiatrice de $[HC]$.

**Question 6 :** Si $MA^{2} - MB^{2} = k$ (où $\alpha + \beta = 1 - 1 = 0$), l'ensemble des points $M$ est :  
A. Un cercle  
B. Une droite perpendiculaire à $(AB)$  
C. Un point  
D. Une ellipse  
*Réponse correcte :* B — $(\overrightarrow{MA} - \overrightarrow{MB}) \cdot (\overrightarrow{MA} + \overrightarrow{MB}) = 2\overrightarrow{BA} \cdot \overrightarrow{IM} = k$, équation d'une droite perpendiculaire à $(AB)$.

**Question 7 :** Si $A, B, C$ sont alignés avec $C = \text{Bar}\{(A ; 1), (B ; 2)\}$, alors $C$ appartient à :  
A. $[AB]$  
B. La médiatrice de $[AB]$  
C. $[AB)$ mais hors $[AB]$  
D. Aucun des deux  
*Réponse correcte :* A — Les deux coefficients $1$ et $2$ sont de même signe.

**Question 8 :** L'ensemble des points $M$ tels que $MA^{2} + MB^{2} = \dfrac{AB^{2}}{2}$ (avec $I$ milieu de $[AB]$) est :  
A. L'ensemble vide  
B. Réduit au point $I$  
C. Le cercle de diamètre $[AB]$  
D. Tout le plan  
*Réponse correcte :* B — $2MI^{2} + \dfrac{AB^{2}}{2} = \dfrac{AB^{2}}{2} \iff MI = 0 \iff M = I$.
