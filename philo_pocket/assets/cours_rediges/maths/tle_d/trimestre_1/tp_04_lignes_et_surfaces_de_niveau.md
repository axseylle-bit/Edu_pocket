# TP 4 : LIGNES DE NIVEAU ET SURFACES DE NIVEAU

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Déterminer une ligne de niveau dans le plan** (ou **surface de niveau dans l'espace**) associée à $\sum \alpha_i MA_i^{2} = k$ (à l'aide du barycentre ou de la médiane).
2. **Déterminer le lieu des points $M$** vérifiant $\overrightarrow{MA} \cdot \overrightarrow{MB} = k$ ou $\dfrac{MA}{MB} = k$ ($k > 0$).

---

## I. Activité préparatoire
Soit $[AB]$ un segment de longueur $AB = 6$ et $I$ son milieu.
1. Montrer que pour tout point $M$, $\overrightarrow{MA} \cdot \overrightarrow{MB} = MI^{2} - \dfrac{AB^{2}}{4}$.
2. En déduire la nature de l'ensemble des points $M$ tels que $\overrightarrow{MA} \cdot \overrightarrow{MB} = 7$.

---

## II. Savoir-faire essentiels

### A. Ligne/Surface de niveau $\sum_{i=1}^{n} \alpha_i MA_i^{2} = k$
- **Si $\sum \alpha_i \neq 0$ :** On introduit le barycentre $G$ de $\{(A_i, \alpha_i)\}$. Pour tout $M$ :
  $$\sum_{i=1}^{n} \alpha_i MA_i^{2} = \left(\sum_{i=1}^{n} \alpha_i\right) MG^{2} + \sum_{i=1}^{n} \alpha_i GA_i^{2}$$
  On obtient $MG^{2} = R^{2}$ : c'est soit $\varnothing$ ($R^{2} < 0$), soit $\{G\}$ ($R^{2} = 0$), soit le **cercle** (dans le plan) ou la **sphère** (dans l'espace) de centre $G$ et de rayon $R$.
- **Si $\sum \alpha_i = 0$ :** On pose $\vec{u} = \sum \alpha_i \overrightarrow{GA_i}$ (vecteur constant). On obtient un produit scalaire $\overrightarrow{OM} \cdot \vec{u} = c$ : c'est une **droite** (dans le plan) ou un **plan** (dans l'espace) orthogonal à $\vec{u}$.

### B. Autres lieux classiques
- $MA^{2} + MB^{2} = k \Longleftrightarrow 2MI^{2} + \dfrac{AB^{2}}{2} = k$ ($I$ milieu de $[AB]$).
- $MA^{2} - MB^{2} = k \Longleftrightarrow 2\overrightarrow{IM} \cdot \overrightarrow{AB} = k$ (droite ou plan perpendiculaire à $(AB)$).
- $\dfrac{MA}{MB} = k$ ($k \neq 1$) $\Longleftrightarrow MA^{2} - k^{2}MB^{2} = 0$ (cercle ou sphère de diamètre $[G_1 G_2]$ où $G_1 = \text{bar}\{(A,1),(B,k)\}$ et $G_2 = \text{bar}\{(A,1),(B,-k)\}$).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Barycentre et ligne de niveau dans le plan
Soit $ABC$ un triangle équilatéral de côté $a = 4$. Déterminer l'ensemble $(E)$ des points $M$ du plan tels que $MA^{2} + MB^{2} + MC^{2} = 28$.

**Corrigé :**
Soit $G$ l'isobarycentre de $A, B, C$ ($3 \neq 0$).
$MA^{2} + MB^{2} + MC^{2} = 3MG^{2} + GA^{2} + GB^{2} + GC^{2}$.
Dans un triangle équilatéral de côté $a$, la hauteur vaut $h = \dfrac{a\sqrt{3}}{2}$, donc $GA = GB = GC = \dfrac{2}{3}h = \dfrac{a}{\sqrt{3}}$.
Ainsi $GA^{2} = GB^{2} = GC^{2} = \dfrac{a^{2}}{3} = \dfrac{16}{3}$, et $GA^{2} + GB^{2} + GC^{2} = 16$.
L'équation devient $3MG^{2} + 16 = 28 \Leftrightarrow 3MG^{2} = 12 \Leftrightarrow MG^{2} = 4 \Leftrightarrow MG = 2$.
$(E)$ est donc le **cercle de centre $G$ et de rayon $2$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans le plan, l'ensemble des points $M$ tels que $MA^{2} - MB^{2} = 10$ ($A \neq B$) est :  
A. Un cercle  
B. Une droite perpendiculaire à $(AB)$  
C. Le milieu de $[AB]$  
D. L'ensemble vide  
*Réponse correcte :* B — *Explication :* La somme des coefficients est $1 - 1 = 0$, donc $2\overrightarrow{IM} \cdot \overrightarrow{AB} = 10$ décrit une droite perpendiculaire à $(AB)$.

**Question 2 :** Dans l'espace, l'ensemble des points $M$ tels que $\overrightarrow{MA} \cdot \overrightarrow{MB} = 0$ est :  
A. La médiatrice de $[AB]$  
B. Le cercle de diamètre $[AB]$  
C. La sphère de diamètre $[AB]$  
D. Le plan médiateur de $[AB]$  
*Réponse correcte :* C — *Explication :* Dans l'espace, $MI = \dfrac{AB}{2}$ décrit une sphère.
