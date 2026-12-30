# SÉQUENCE 33 : APPLICATIONS DE L'ESPACE (PARTIE C : CONSERVATION ET IMAGES DE CONFIGURATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Exploiter les propriétés de conservation** des transformations de l'espace (alignement, parallélisme, orthogonalité, barycentre, longueurs, aires, volumes).
2. **Déterminer l'image de configurations simples** (droite, plan, sphère, cube, tétraèdre) par une translation, homothétie, réflexion ou demi-tour.

---

## I. Activité préparatoire
Soit $ABCDEFGH$ un cube de centre $O$.
1. Quelle est l'image du sommet $A$ par le demi-tour autour de la droite passant par les milieux de $[AB]$ et $[HG]$ ?
2. Quelle est l'image du plan $(ABC)$ par la réflexion par rapport au plan médiateur de $[AE]$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Tableau de conservation des transformations de l'espace

| Propriété conservée | Translation / Réflexion / Demi-tour | Homothétie ($k \neq 0$) |
| :--- | :--- | :--- |
| **Alignement & Barycentre** | Oui | Oui |
| **Parallélisme & Orthogonalité** | Oui | Oui |
| **Distances** | Oui ($\times 1$) | Multipliées par $|k|$ |
| **Aires / Volumes** | Oui ($\times 1$) | Aires $\times k^{2}$, Volumes $\times |k|^{3}$ |

### B. Images de configurations simples
- **Droite $(AB)$ / Plan $(ABC)$ :** transformés en $(A'B')$ / $(A'B'C')$. Pour une translation ou homothétie, la droite image est **parallèle** à $(AB)$ et le plan image est **parallèle** à $(ABC)$.
- **Sphère $\mathcal{S}(\Omega, R)$ :** transformée en la sphère $\mathcal{S}(\Omega', R)$ (isométrie) ou $\mathcal{S}(\Omega', |k|R)$ (homothétie).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Image d'une sphère et d'un plan
Dans l'espace, soit $(S)$ la sphère de centre $\Omega(2 ; -1 ; 3)$ et de rayon $R = 4$, et $(P)$ le plan d'équation $x + 2y - 2z + 1 = 0$.
Déterminer les images $(S')$ et $(P')$ de $(S)$ et $(P)$ par l'homothétie $h$ de centre $O(0 ; 0 ; 0)$ et de rapport $k = -\dfrac{1}{2}$.

**Corrigé :**
- Pour $(S')$ : le centre $\Omega' = h(\Omega)$ a pour coordonnées $\left(-1 ; \dfrac{1}{2} ; -\dfrac{3}{2}\right)$, et le rayon vaut $R' = |k|R = \dfrac{1}{2} \times 4 = 2$.
- Pour $(P')$ : tout point $M'(x' ; y' ; z') \in (P')$ est l'image d'un $M(x ; y ; z) \in (P)$ avec $x = -2x'$, $y = -2y'$, $z = -2z'$.
  En remplaçant dans $(P)$ : $(-2x') + 2(-2y') - 2(-2z') + 1 = 0 \Leftrightarrow -2x' - 4y' + 4z' + 1 = 0 \Leftrightarrow 2x' + 4y' - 4z' - 1 = 0$.
  $(P')$ est donc le plan parallèle à $(P)$ d'équation $2x + 4y - 4z - 1 = 0$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Toute isométrie de l'espace qui laisse invariants trois points non alignés $A, B, C$ mais n'est pas l'identité est :  
A. Un demi-tour  
B. La réflexion par rapport au plan $(ABC)$  
C. Une translation  
D. Une homothétie  
*Réponse correcte :* B — *Explication :* Elle fixe tout le plan $(ABC)$ et inverse le demi-espace.

**Question 2 :** L'image d'un cube d'arête $2\text{ cm}$ par une homothétie de rapport $-3$ a pour volume :  
A. $24\text{ cm}^{3}$  
B. $72\text{ cm}^{3}$  
C. $216\text{ cm}^{3}$  
D. $54\text{ cm}^{3}$  
*Réponse correcte :* C — *Explication :* Volume initial $V = 2^{3} = 8\text{ cm}^{3}$, multiplié par $|-3|^{3} = 27 \Rightarrow 8 \times 27 = 216\text{ cm}^{3}$.
