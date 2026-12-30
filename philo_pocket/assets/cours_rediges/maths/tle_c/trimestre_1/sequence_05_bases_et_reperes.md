# SÉQUENCE 5 : BASES ET REPÈRES (ORIENTATION, DÉTERMINANT, ANGLES ORIENTÉS, COCYCLICITÉ)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser l'orientation du plan et de l'espace** et la notion de base/repère orthonormé direct (b.o.n.d.).
2. **Calculer et exploiter le déterminant** $\det(\vec{u}, \vec{v}) = \|\vec{u}\|\,\|\vec{v}\|\,\sin(\vec{u}, \vec{v})$ dans une b.o.n.d.
3. **Manipuler les angles orientés** (mesure principale, relation de Chasles, sinus/cosinus/tangente) et **caractériser la cocyclicité de $4$ points**.

---

## I. Activité préparatoire
Dans une b.o.n.d. $(\vec{i}, \vec{j})$, on donne $\vec{u}(2 ; 2)$ et $\vec{v}(-1 ; \sqrt{3})$.
1. Calculer $\|\vec{u}\|$, $\|\vec{v}\|$, $\vec{u} \cdot \vec{v}$ et $\det(\vec{u}, \vec{v})$.
2. En déduire $\cos(\vec{u}, \vec{v})$, $\sin(\vec{u}, \vec{v})$ et la mesure principale de $(\vec{u}, \vec{v})$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Déterminant dans une b.o.n.d. :** Pour $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ :
  $$\det(\vec{u}, \vec{v}) = xy' - yx' = \|\vec{u}\|\,\|\vec{v}\|\,\sin(\vec{u}, \vec{v})$$
  $\vec{u}$ et $\vec{v}$ sont colinéaires $\Leftrightarrow \det(\vec{u}, \vec{v}) = 0$.
- **Angles orientés :** Mesure principale dans $]-\pi ; \pi]$. Relation de Chasles : $(\vec{u}, \vec{v}) + (\vec{v}, \vec{w}) \equiv (\vec{u}, \vec{w})\;[2\pi]$.
- **Cocyclicité :** Quatre points distincts $A, B, C, D$ (non alignés) sont cocycliques si et seulement si $(\overrightarrow{CA}, \overrightarrow{CB}) \equiv (\overrightarrow{DA}, \overrightarrow{DB})\;[\pi]$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Cocyclicité et déterminant
Dans une b.o.n.d., soient $A(1 ; 0)$, $B(0 ; 1)$, $C(-1 ; 0)$ et $D\left(\dfrac{3}{5} ; \dfrac{4}{5}\right)$.
1. Calculer $\mathcal{A}_{ABC} = \dfrac{1}{2}|\det(\overrightarrow{AB}, \overrightarrow{AC})|$.
2. Montrer que $A, B, C, D$ appartiennent au cercle de diamètre $[AC]$.

**Corrigé :**
1. $\overrightarrow{AB}(-1 ; 1)$, $\overrightarrow{AC}(-2 ; 0)$, donc $\det(\overrightarrow{AB}, \overrightarrow{AC}) = (-1)(0) - 1(-2) = 2$, d'où $\mathcal{A}_{ABC} = \dfrac{1}{2}|2| = 1$.
2. $\overrightarrow{BA} \cdot \overrightarrow{BC} = (1)(-1) + (-1)(-1) = 0$ et $\overrightarrow{DA} \cdot \overrightarrow{DC} = \left(\dfrac{2}{5}\right)\left(-\dfrac{8}{5}\right) + \left(-\dfrac{4}{5}\right)\left(-\dfrac{4}{5}\right) = -\dfrac{16}{25} + \dfrac{16}{25} = 0$.
   Donc $(\overrightarrow{BA}, \overrightarrow{BC}) \equiv (\overrightarrow{DA}, \overrightarrow{DC}) \equiv \dfrac{\pi}{2}\;[\pi]$ : les $4$ points sont cocycliques sur le cercle de diamètre $[AC]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\det(\vec{u}, \vec{v}) = -3$ et $\vec{u} \cdot \vec{v} = 3$, alors $\tan(\vec{u}, \vec{v})$ vaut :  
A. $1$  
B. $-1$  
C. $0$  
D. $\sqrt{3}$  
*Réponse correcte :* B — *Explication :* $\tan(\vec{u}, \vec{v}) = \dfrac{\sin(\vec{u}, \vec{v})}{\cos(\vec{u}, \vec{v})} = \dfrac{\det(\vec{u}, \vec{v})}{\vec{u} \cdot \vec{v}} = \dfrac{-3}{3} = -1$.

**Question 2 :** L'angle orienté $(-\vec{u}, \vec{v})$ est égal modulo $2\pi$ à :  
A. $-(\vec{u}, \vec{v})$  
B. $(\vec{u}, \vec{v}) + \pi$  
C. $(\vec{u}, \vec{v})$  
D. $\pi - (\vec{u}, \vec{v})$  
*Réponse correcte :* B — *Explication :* $(-\vec{u}, \vec{v}) \equiv (-\vec{u}, \vec{u}) + (\vec{u}, \vec{v}) \equiv \pi + (\vec{u}, \vec{v})\;[2\pi]$.
