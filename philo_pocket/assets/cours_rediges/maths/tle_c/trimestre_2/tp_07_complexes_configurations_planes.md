# TP 7 : UTILISATIONS DES NOMBRES COMPLEXES POUR LES CONFIGURATIONS PLANES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Démontrer des propriétés géométriques** (alignement, orthogonalité, nature d'un triangle ou quadrilatère, cocyclicité) à l'aide des affixes.
2. **Déterminer des lieux géométriques** (médiatrices, cercles, demi-droites, arcs capables) par le calcul complexe.

---

## I. Activité préparatoire
Soit $f(z) = \dfrac{z - 2i}{z + 1}$ pour $z \neq -1$. On note $A(-1 ; 0)$ et $B(0 ; 2)$.
Interpréter géométriquement $|f(z)|$ et $\arg(f(z))$ à l'aide de $M(z)$, $A$ et $B$.

---

## II. Savoir-faire essentiels

- **Alignement :** $A, B, C$ alignés $\Leftrightarrow \dfrac{z_C - z_A}{z_B - z_A} \in \mathbb{R}$.
- **Orthogonalité :** $(AB) \perp (CD) \Leftrightarrow \dfrac{z_D - z_C}{z_B - z_A} \in i\mathbb{R}^{*}$.
- **Cocyclicité de $A, B, C, D$ (non alignés) :** $\dfrac{z_C - z_A}{z_B - z_A} : \dfrac{z_C - z_D}{z_B - z_D} \in \mathbb{R}^{*}$.
- **Triangle équilatéral direct $ABC$ :** $z_C - z_A = e^{i\dfrac{\pi}{3}}(z_B - z_A)$, ou de façon équivalente $z_A + j z_B + j^{2} z_C = 0$ avec $j = e^{i\dfrac{2\pi}{3}}$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Lieux géométriques et cocyclicité
On pose $A(1)$, $B(i)$, $C(-1)$ et $D(-i)$.
1. Calculer $\dfrac{z_C - z_A}{z_B - z_A}$ et $\dfrac{z_C - z_D}{z_B - z_D}$, puis conclure sur $A, B, C, D$.
2. Déterminer l'ensemble des points $M(z)$ tels que $\left|\dfrac{z - 1}{z - i}\right| = 1$.

**Corrigé :**
1. $\dfrac{z_C - z_A}{z_B - z_A} = \dfrac{-2}{i - 1} = \dfrac{-2(-1 - i)}{2} = 1 + i$, et $\dfrac{z_C - z_D}{z_B - z_D} = \dfrac{-1 + i}{2i} = \dfrac{1 + i}{2}$.
   Le rapport vaut $\dfrac{1 + i}{(1 + i)/2} = 2 \in \mathbb{R}^{*}$ : les points $A, B, C, D$ sont **cocycliques** (sur le cercle unité).
2. $|z - 1| = |z - i| \Leftrightarrow AM = BM$ : c'est la **médiatrice de $[AB]$** (la droite $y = x$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $z_A + j z_B + j^{2} z_C = 0$ (avec $j = e^{i\dfrac{2\pi}{3}}$), le triangle $ABC$ est :  
A. Rectangle  
B. Équilatéral  
C. Plat  
D. Quelconque  
*Réponse correcte :* B — *Explication :* Caractérisation classique des triangles équilatéraux directs.

**Question 2 :** L'ensemble des points $M(z)$ tels que $\arg\left(\dfrac{z - 1}{z + 1}\right) \equiv \dfrac{\pi}{2}\;[2\pi]$ est :  
A. Le cercle de diamètre $[AB]$ privé de $A, B$  
B. Un demi-cercle ouvert de diamètre $[AB]$  
C. La médiatrice de $[AB]$  
D. Une droite  
*Réponse correcte :* B — *Explication :* Congruence modulo $2\pi$ (et non $\pi$), donc un seul demi-cercle ouvert.
