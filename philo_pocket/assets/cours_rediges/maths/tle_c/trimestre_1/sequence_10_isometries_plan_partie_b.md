# SÉQUENCE 10 : ISOMÉTRIES DU PLAN (PARTIE B : DÉPLACEMENTS, ANTIDÉPLACEMENTS, POINTS INVARIANTS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Distinguer un déplacement** (isométrie conservant les angles orientés) d'un **antidéplacement** (isométrie changeant les angles orientés en leurs opposés).
2. **Classifier les isométries planes** à l'aide de l'ensemble de leurs **points invariants** (Identité, réflexion, rotation/symétrie centrale, translation, symétrie glissée).

---

## I. Activité préparatoire
Soient $A, B$ et $A', B'$ tels que $AB = A'B' > 0$.
Combien existe-t-il d'isométries envoyant $A$ sur $A'$ et $B$ sur $B'$ ? Comment les distingue-t-on à l'aide de l'orientation ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Déplacements et Antidéplacements
- Un **déplacement** est une isométrie qui **conserve les angles orientés** (composée d'un nombre **pair** de réflexions).
  - Ce sont uniquement les **translations** et les **rotations** (dont l'identité et les symétries centrales).
- Un **antidéplacement** est une isométrie qui **transforme tout angle orienté en son opposé** (composée d'un nombre **impair** de réflexions).
  - Ce sont uniquement les **réflexions** (symétries orthogonales) et les **symétries glissées**.

### B. Classification par les points invariants

| Ensemble des points invariants | Déplacement | Antidéplacement |
| :--- | :--- | :--- |
| **Tout le plan** ($\ge 3$ pts non alignés) | Identité ($\text{Id}$) | *(Impossible)* |
| **Une droite $\Delta$** ($\ge 2$ pts distincts) | *(Impossible sauf $\text{Id}$)* | Réflexion $s_\Delta$ |
| **Un unique point $\Omega$** | Rotation $r(\Omega, \theta)$ ($\theta \not\equiv 0\;[2\pi]$) | *(Impossible)* |
| **Vide ($\varnothing$)** | Translation $t_{\vec{u}}$ ($\vec{u} \neq \vec{0}$) | Symétrie glissée $t_{\vec{u}} \circ s_\Delta$ |

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Classification et détermination
Soit $ABCD$ un carré direct de centre $O$.
1. Montrer qu'il existe un unique déplacement $f$ tel que $f(A) = B$ et $f(B) = C$. Préciser sa nature et ses éléments.
2. Montrer qu'il existe un unique antidéplacement $g$ tel que $g(A) = B$ et $g(B) = C$. Préciser sa nature et ses éléments.

**Corrigé :**
1. $AB = BC > 0$, donc $f$ existe et est unique. Comme $\overrightarrow{AB} \neq \overrightarrow{BC}$, $f$ est une **rotation** d'angle $(\overrightarrow{AB}, \overrightarrow{BC}) \equiv \dfrac{\pi}{2}\;[2\pi]$. Comme $O$ est équidistant de $A, B$ et $(\overrightarrow{OA}, \overrightarrow{OB}) = \dfrac{\pi}{2}$ et $(\overrightarrow{OB}, \overrightarrow{OC}) = \dfrac{\pi}{2}$, $f = r\left(O, \dfrac{\pi}{2}\right)$.
2. $g$ est unique. Le milieu de $[AB]$ a pour image le milieu de $[BC]$, donc $g$ n'est pas une réflexion (sinon l'axe serait la médiatrice de $[AB]$ qui est aussi celle de $[BC]$? Non : la médiatrice de $[AB]$ passe par $O$ et est parallèle à $(AD)$, la médiatrice de $[BC]$ est parallèle à $(AB)$ : elles sont distinctes !). Ainsi $g$ est une **symétrie glissée**. Son vecteur est $\vec{u}$ tel que $g \circ g = t_{2\vec{u}}$ : $g(g(A)) = g(B) = C$, donc $2\vec{u} = \overrightarrow{AC} \Rightarrow \vec{u} = \dfrac{1}{2}\overrightarrow{AC} = \overrightarrow{AO}$, et son axe $\Delta$ passe par les milieux de $[AB]$ et $[BC]$ (droite parallèle à $(AC)$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une isométrie plane qui admet exactement deux points invariants distincts $A$ et $B$ est nécessairement :  
A. L'identité  
B. La réflexion d'axe $(AB)$  
C. Une rotation  
D. Une symétrie glissée  
*Réponse correcte :* B — *Explication :* Toute isométrie fixant $A$ et $B$ fixe toute la droite $(AB)$ ; comme elle a au moins deux points invariants sans être l'identité, c'est la réflexion $s_{(AB)}$.

**Question 2 :** La composée d'un déplacement et d'un antidéplacement est toujours :  
A. Un déplacement  
B. Un antidéplacement  
C. Une translation  
D. Une rotation  
*Réponse correcte :* B — *Explication :* Pair + Impair = Impair (donc antidéplacement).
