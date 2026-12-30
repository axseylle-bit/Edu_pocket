# SÉQUENCE 7 : VECTEURS ET POINTS DU PLAN (CALCUL VECTORIEL, COLINÉARITÉ)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 (Semaine 6 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Maîtriser les opérations sur les vecteurs** : somme (relation de Chasles, règle du parallélogramme), opposé et multiplication d'un vecteur par un réel $k \in \mathbb{R}$.
2. **Caractériser le milieu d'un segment** et traduire vectoriellement des configurations géométriques (parallélogramme, parallélisme, alignement).
3. **Définir et utiliser la colinéarité de deux vecteurs** ($\vec{v} = k\,\vec{u}$) pour démontrer l'alignement de trois points ou le parallélisme de deux droites.

---

## I. Activité préparatoire
Sur une carte de la côte gabonaise, un navire effectue un déplacement $\overrightarrow{AB}$ puis un second déplacement $\overrightarrow{BC} = 2\,\overrightarrow{AB}$.
1. Représenter les points $A$, $B$ et $C$. Que peut-on dire de la position des trois points ?
2. Exprimer le déplacement total $\overrightarrow{AC}$ en fonction de $\overrightarrow{AB}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Somme de vecteurs et relation de Chasles
- **Relation de Chasles :** Pour tous points $A$, $B$ et $C$ du plan :
  $$\overrightarrow{AB} + \overrightarrow{BC} = \overrightarrow{AC}$$
- **Règle du parallélogramme :** $\overrightarrow{AB} + \overrightarrow{AD} = \overrightarrow{AC}$ si et seulement si $ABCD$ est un parallélogramme (éventuellement aplati).
- **Vecteur nul et opposé :** $\overrightarrow{AA} = \vec{0}$ et $-\overrightarrow{AB} = \overrightarrow{BA}$.
- **Caractérisation du milieu :** $I$ est le milieu du segment $[AB]$ si et seulement si $\overrightarrow{IA} + \overrightarrow{IB} = \vec{0}$ (ou encore $\overrightarrow{AI} = \dfrac{1}{2}\,\overrightarrow{AB}$).

### B. Multiplication d'un vecteur par un nombre réel
Soit $\vec{u}$ un vecteur non nul et $k \in \mathbb{R}^{*}$. Le vecteur $k\,\vec{u}$ a :
- la **même direction** que $\vec{u}$ ;
- le **même sens** que $\vec{u}$ si $k > 0$, et le **sens contraire** si $k < 0$ ;
- une norme égale à $|k| \times \|\vec{u}\|$.
Si $k = 0$ ou $\vec{u} = \vec{0}$, alors $k\,\vec{u} = \vec{0}$.
- **Règles de calcul :** Pour tous réels $k, k'$ et tous vecteurs $\vec{u}, \vec{v}$ :
  $$k(\vec{u} + \vec{v}) = k\,\vec{u} + k\,\vec{v}, \qquad (k + k')\vec{u} = k\,\vec{u} + k'\vec{u}, \qquad k(k'\vec{u}) = (kk')\vec{u}$$

### C. Colinéarité, parallélisme et alignement
- **Définition :** Deux vecteurs $\vec{u}$ et $\vec{v}$ sont **colinéaires** s'il existe un réel $k$ tel que $\vec{v} = k\,\vec{u}$ ou $\vec{u} = k\,\vec{v}$ (le vecteur nul $\vec{0}$ est colinéaire à tout vecteur).
- **Parallélisme :** Deux droites $(AB)$ et $(CD)$ sont parallèles si et seulement si les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{CD}$ sont colinéaires.
- **Alignement :** Trois points $A$, $B$ et $C$ sont alignés si et seulement si les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{AC}$ sont colinéaires.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Simplification d'expressions vectorielles
Simplifier les expressions suivantes à l'aide de la relation de Chasles :
1. $\vec{u} = \overrightarrow{AB} + \overrightarrow{CD} + \overrightarrow{BC} + \overrightarrow{DA}$
2. $\vec{v} = 2\,\overrightarrow{AB} - \overrightarrow{CB} + \overrightarrow{CA}$

### Exercice 2 : Alignement de points dans un triangle
Soit $ABC$ un triangle. On place les points $M$ et $N$ tels que $\overrightarrow{AM} = \dfrac{1}{3}\,\overrightarrow{AB}$ et $\overrightarrow{AN} = 3\,\overrightarrow{AC}$.
1. Exprimer $\overrightarrow{CM}$ et $\overrightarrow{BN}$ en fonction de $\overrightarrow{AB}$ et $\overrightarrow{AC}$.
2. Montrer que les droites $(CM)$ et $(BN)$ sont parallèles.

### Exercice 3 : Problème de synthèse
Soit $ABCD$ un parallélogramme. Les points $E$ et $F$ sont définis par $\overrightarrow{AE} = \dfrac{3}{2}\,\overrightarrow{AB}$ et $\overrightarrow{DF} = -2\,\overrightarrow{DA}$.
1. Exprimer $\overrightarrow{CE}$ et $\overrightarrow{CF}$ en fonction de $\overrightarrow{AB}$ et $\overrightarrow{AD}$.
2. En déduire que les points $C$, $E$ et $F$ sont alignés.

---

## Corrigés détaillés

### Exercice 1
1. $\vec{u} = (\overrightarrow{AB} + \overrightarrow{BC}) + (\overrightarrow{CD} + \overrightarrow{DA}) = \overrightarrow{AC} + \overrightarrow{CA} = \vec{0}$.
2. $\vec{v} = 2\,\overrightarrow{AB} + \overrightarrow{BC} + \overrightarrow{CA} = 2\,\overrightarrow{AB} + \overrightarrow{BA} = 2\,\overrightarrow{AB} - \overrightarrow{AB} = \overrightarrow{AB}$.

### Exercice 2
1. $\overrightarrow{CM} = \overrightarrow{CA} + \overrightarrow{AM} = -\overrightarrow{AC} + \dfrac{1}{3}\,\overrightarrow{AB}$.  
   $\overrightarrow{BN} = \overrightarrow{BA} + \overrightarrow{AN} = -\overrightarrow{AB} + 3\,\overrightarrow{AC}$.
2. On remarque que $\overrightarrow{BN} = -3\left(-\overrightarrow{AC} + \dfrac{1}{3}\,\overrightarrow{AB}\right) = -3\,\overrightarrow{CM}$. Les vecteurs $\overrightarrow{BN}$ et $\overrightarrow{CM}$ sont colinéaires, donc $(CM) // (BN)$.

### Exercice 3
1. $\overrightarrow{CE} = \overrightarrow{CB} + \overrightarrow{BA} + \overrightarrow{AE} = -\overrightarrow{AD} - \overrightarrow{AB} + \dfrac{3}{2}\,\overrightarrow{AB} = \dfrac{1}{2}\,\overrightarrow{AB} - \overrightarrow{AD}$.  
   $\overrightarrow{CF} = \overrightarrow{CD} + \overrightarrow{DF} = -\overrightarrow{AB} + 2\,\overrightarrow{AD}$.
2. On a $\overrightarrow{CF} = -2\left(\dfrac{1}{2}\,\overrightarrow{AB} - \overrightarrow{AD}\right) = -2\,\overrightarrow{CE}$. Les vecteurs $\overrightarrow{CF}$ et $\overrightarrow{CE}$ sont colinéaires, donc les points $C$, $E$ et $F$ sont alignés.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tous points $A, B, C$, $\overrightarrow{AB} - \overrightarrow{AC}$ est égal à :  
A. $\overrightarrow{BC}$  
B. $\overrightarrow{CB}$  
C. $\overrightarrow{AB} + \overrightarrow{AC}$  
D. $\vec{0}$  
*Réponse correcte :* B — $\overrightarrow{AB} - \overrightarrow{AC} = \overrightarrow{CA} + \overrightarrow{AB} = \overrightarrow{CB}$.

**Question 2 :** Si $\overrightarrow{MN} = -3\,\overrightarrow{PQ}$, alors les droites $(MN)$ et $(PQ)$ sont :  
A. Perpendiculaires  
B. Sécantes  
C. Parallèles  
D. Confondues uniquement  
*Réponse correcte :* C — $\overrightarrow{MN}$ et $\overrightarrow{PQ}$ sont colinéaires.

**Question 3 :** $I$ est le milieu de $[AB]$ si et seulement si :  
A. $\overrightarrow{AI} = \overrightarrow{BI}$  
B. $\overrightarrow{IA} + \overrightarrow{IB} = \vec{0}$  
C. $\overrightarrow{AB} = \overrightarrow{AI}$  
D. $AI = IB$ sans alignement  
*Réponse correcte :* B — $\overrightarrow{IA}$ et $\overrightarrow{IB}$ sont opposés.

**Question 4 :** La norme du vecteur $-4\,\vec{u}$ vaut :  
A. $-4\,\|\vec{u}\|$  
B. $4\,\|\vec{u}\|$  
C. $\dfrac{1}{4}\,\|\vec{u}\|$  
D. $16\,\|\vec{u}\|$  
*Réponse correcte :* B — $\|k\,\vec{u}\| = |k|\,\|\vec{u}\|$.

**Question 5 :** Trois points $A, B, C$ sont alignés si et seulement si :  
A. $AB = BC$  
B. $\overrightarrow{AB}$ et $\overrightarrow{AC}$ sont colinéaires  
C. $\overrightarrow{AB} + \overrightarrow{BC} = \vec{0}$  
D. $ABC$ est isocèle  
*Réponse correcte :* B — Définition vectorielle de l'alignement.

**Question 6 :** Dans un parallélogramme $ABCD$, on a toujours :  
A. $\overrightarrow{AB} = \overrightarrow{CD}$  
B. $\overrightarrow{AB} = \overrightarrow{DC}$  
C. $\overrightarrow{AC} = \overrightarrow{BD}$  
D. $\overrightarrow{AD} = \overrightarrow{CB}$  
*Réponse correcte :* B — Même direction, même sens et même longueur.

**Question 7 :** Le vecteur $\overrightarrow{AB} + \overrightarrow{BC} + \overrightarrow{CA}$ vaut :  
A. $2\,\overrightarrow{AB}$  
B. $\overrightarrow{AC}$  
C. $\vec{0}$  
D. $\overrightarrow{AA}$ non nul  
*Réponse correcte :* C — Par la relation de Chasles, $\overrightarrow{AB} + \overrightarrow{BC} + \overrightarrow{CA} = \overrightarrow{AA} = \vec{0}$.

**Question 8 :** Si $\vec{u} = 2\,\vec{w}$ et $\vec{v} = -6\,\vec{w}$, alors :  
A. $\vec{v} = 3\,\vec{u}$  
B. $\vec{v} = -3\,\vec{u}$  
C. $\vec{u}$ et $\vec{v}$ ne sont pas colinéaires  
D. $\vec{u} + \vec{v} = \vec{0}$  
*Réponse correcte :* B — $\vec{v} = -3(2\,\vec{w}) = -3\,\vec{u}$.
