# SÉQUENCE 43 : SIMILITUDES PLANES DIRECTES (PARTIE B : DÉFINITION COMPLEXE ET DÉTERMINATION)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Passer de la définition géométrique à l'écriture complexe** $z' = az + b$ ($a \in \mathbb{C}^{*}$) et réciproquement.
2. **Déterminer l'unique similitude directe** envoyant deux points distincts $A, B$ sur deux points distincts $A', B'$, et déterminer les **images de figures simples** (droite, cercle, triangle).

---

## I. Activité préparatoire
Soit $s$ la similitude directe telle que $s(O) = A(1 + i)$ et $s(A) = B(2i)$.
1. Calculer $a = \dfrac{z_B - z_A}{z_A - z_O}$ et $b$.
2. En déduire le centre $\Omega$, le rapport $k$ et l'angle $\theta$ de $s$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Écriture complexe :** $z' = az + b$ ($a \in \mathbb{C}^{*}$, $b \in \mathbb{C}$).
  - Si $a = 1$ : translation de vecteur $\vec{u}(b)$.
  - Si $a \neq 1$ : similitude directe de centre $\Omega\left(\dfrac{b}{1 - a}\right)$, rapport $k = |a|$ et angle $\theta = \arg(a)\;[2\pi]$.
- **Théorème d'existence et d'unicité :** Étant donnés $A \neq B$ et $A' \neq B'$, il existe une unique similitude directe $s$ telle que $s(A) = A'$ et $s(B) = B'$, donnée par $a = \dfrac{z_{B'} - z_{A'}}{z_B - z_A}$ et $b = z_{A'} - a z_A$.
- **Images de figures :** Un cercle $(C)$ de centre $I$ et de rayon $R$ a pour image le cercle $(C')$ de centre $I' = s(I)$ et de rayon $kR$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Similitude directe et image d'un cercle
Dans le plan complexe, soit $s$ la similitude directe définie par $z' = (1 + i\sqrt{3})z - 2i\sqrt{3}$.
1. Déterminer ses éléments caractéristiques ($\Omega, k, \theta$).
2. Déterminer l'image $(C')$ par $s$ du cercle $(C)$ d'équation $|z - 1| = 2$.

**Corrigé :**
1. $a = 1 + i\sqrt{3} = 2e^{i\dfrac{\pi}{3}} \Rightarrow k = 2$ et $\theta = \dfrac{\pi}{3}\;[2\pi]$.
   Centre $\Omega$ : $\omega = \dfrac{-2i\sqrt{3}}{1 - (1 + i\sqrt{3})} = \dfrac{-2i\sqrt{3}}{-i\sqrt{3}} = 2$, soit $\Omega(2 ; 0)$.
2. $(C)$ a pour centre $I(1 ; 0)$ et rayon $R = 2$.
   Son image $(C')$ est le cercle de centre $I' = s(I)$ d'affixe $z_{I'} = (1 + i\sqrt{3})(1) - 2i\sqrt{3} = 1 - i\sqrt{3}$ et de rayon $R' = kR = 2 \times 2 = 4$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'unique similitude directe envoyant $O(0)$ sur $O(0)$ et $A(1)$ sur $B(2i)$ a pour écriture complexe :  
A. $z' = 2z$  
B. $z' = 2iz$  
C. $z' = z + 2i$  
D. $z' = -2iz$  
*Réponse correcte :* B — *Explication :* $s(0) = 0 \Rightarrow b = 0$, et $a = \dfrac{2i - 0}{1 - 0} = 2i$.

**Question 2 :** Si $s$ a pour rapport $k = \dfrac{1}{3}$ et angle $\dfrac{\pi}{2}$, son écriture complexe est de la forme :  
A. $z' = \dfrac{1}{3}iz + b$  
B. $z' = \dfrac{1}{3}z + b$  
C. $z' = 3iz + b$  
D. $z' = -\dfrac{1}{3}iz + b$  
*Réponse correcte :* A — *Explication :* $a = k\,e^{i\theta} = \dfrac{1}{3}e^{i\dfrac{\pi}{2}} = \dfrac{1}{3}i$.
