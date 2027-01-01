# TP 6 : NOMBRES COMPLEXES ET CONFIGURATIONS DU PLAN

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Caractériser les configurations géométriques** (alignement, orthogonalité, triangle isocèle, rectangle, équilatéral, parallélogramme, cocyclicité) à l'aide du quotient $Z = \dfrac{z_C - z_A}{z_B - z_A}$.
2. **Déterminer des ensembles de points** dans le plan complexe à partir de modules ou d'arguments.

---

## I. Activité préparatoire
Soient $A(z_A)$, $B(z_B)$, $C(z_C)$ trois points distincts du plan complexe tels que $\dfrac{z_C - z_A}{z_B - z_A} = e^{i\dfrac{\pi}{3}}$.
1. Calculer $\left|\dfrac{z_C - z_A}{z_B - z_A}\right|$ et $\arg\left(\dfrac{z_C - z_A}{z_B - z_A}\right)$.
2. Quelle est la nature exacte du triangle $ABC$ ?

---

## II. Tableau des caractérisations complexes

Pour $A, B, C, D$ distincts, on pose $Z = \dfrac{z_C - z_A}{z_B - z_A}$ (soit $|Z| = \dfrac{AC}{AB}$ et $\arg(Z) \equiv (\overrightarrow{AB}, \overrightarrow{AC})\;[2\pi]$) :

| Configuration | Caractérisation sur $Z$ ou les affixes |
| :--- | :--- |
| **$A, B, C$ alignés** | $Z \in \mathbb{R}$ (soit $\arg(Z) \equiv 0\;[\pi]$) |
| **$(AB) \perp (AC)$** | $Z \in i\mathbb{R}^{*}$ (soit $\arg(Z) \equiv \pm\dfrac{\pi}{2}\;[2\pi]$) |
| **$ABC$ isocèle en $A$** | $|Z| = 1$ (soit $AB = AC$) |
| **$ABC$ rectangle isocèle en $A$** | $Z = i$ (direct) ou $Z = -i$ (indirect) |
| **$ABC$ équilatéral** | $Z = e^{i\dfrac{\pi}{3}}$ (direct) ou $Z = e^{-i\dfrac{\pi}{3}}$ (indirect) |
| **$ABCD$ parallélogramme** | $z_B - z_A = z_C - z_D$ (soit $z_A + z_C = z_B + z_D$) |
| **$A, B, C, D$ cocycliques** | $\dfrac{z_C - z_A}{z_B - z_A} : \dfrac{z_C - z_D}{z_B - z_D} \in \mathbb{R}^{*}$ |

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Nature d'un triangle et cocyclicité
Dans le plan complexe, on donne $A(1 + i)$, $B(2 + 3i)$, $C(-1 + 2i)$ et $D(0 ; 0)$.
1. Calculer $Z = \dfrac{z_C - z_A}{z_B - z_A}$ et en déduire la nature du triangle $ABC$.
2. Montrer que les points $A, B, C, D$ sont cocycliques (ou préciser s'ils appartiennent à un même cercle).

**Corrigé :**
1. $z_B - z_A = (2 + 3i) - (1 + i) = 1 + 2i$ et $z_C - z_A = (-1 + 2i) - (1 + i) = -2 + i$.
   $$Z = \dfrac{-2 + i}{1 + 2i} = \dfrac{(-2 + i)(1 - 2i)}{1 + 4} = \dfrac{-2 + 4i + i + 2}{5} = \dfrac{5i}{5} = i$$
   Donc $ABC$ est **rectangle isocèle direct en $A$**.
2. Vérifions si $D(0)$ appartient au cercle de diamètre $[BC]$ :
   $\dfrac{z_C - z_D}{z_B - z_D} = \dfrac{-1 + 2i}{2 + 3i} = \dfrac{(-1 + 2i)(2 - 3i)}{4 + 9} = \dfrac{4 + 7i}{13} \notin i\mathbb{R}$, donc $D$ n'est pas sur le cercle de diamètre $[BC]$ (alors que $A$ y est).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\dfrac{z_C - z_A}{z_B - z_A} = -3$, alors les points $A, B, C$ sont :  
A. Cocycliques sur un cercle  
B. Alignés (avec $A \in [BC]$)  
C. Sommets d'un triangle rectangle  
D. Sommets d'un triangle équilatéral  
*Réponse correcte :* B — *Explication :* Le quotient est un réel négatif ($-3 \in \mathbb{R}$), donc $\overrightarrow{AC} = -3\overrightarrow{AB}$.

**Question 2 :** L'ensemble des points $M(z)$ tels que $\arg(z - 1) \equiv \dfrac{\pi}{4}\;[2\pi]$ est :  
A. Une droite entière  
B. Une demi-droite ouverte d'origine $A(1 ; 0)$  
C. Un cercle  
D. Un segment  
*Réponse correcte :* B — *Explication :* $(\vec{u}, \overrightarrow{AM}) \equiv \dfrac{\pi}{4}\;[2\pi]$ avec $M \neq A$ décrit une demi-droite ouverte.
