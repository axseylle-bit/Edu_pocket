# TP 3 : RÉSOLUTION DANS $\mathbb{C}$ D'ÉQUATIONS DU 1ER ET 2ND DEGRÉ ET FACTORISATION

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Résoudre dans $\mathbb{C}$ une équation du 1er degré** ($az + b = cz + d$ ou faisant intervenir $\overline{z}$).
2. **Résoudre dans $\mathbb{C}$ toute équation du 2nd degré à coefficients réels** ($az^{2} + bz + c = 0$, y compris lorsque $\Delta < 0$).
3. **Factoriser un polynôme de degré 3 dans $\mathbb{C}$** à l'aide d'une racine (réelle ou imaginaire pure) et résoudre $P(z) = 0$.

---

## I. Activité préparatoire
On souhaite résoudre dans $\mathbb{C}$ l'équation $z^{2} - 2z + 5 = 0$.
1. Vérifier que $z^{2} - 2z + 5 = (z - 1)^{2} + 4 = (z - 1)^{2} - (2i)^{2}$.
2. En déduire les deux solutions complexes conjuguées de cette équation.

---

## II. Méthodes de résolution dans $\mathbb{C}$

1. **Équation du 2nd degré à coefficients réels ($az^{2} + bz + c = 0$, $a \neq 0$) :**
   On calcule $\Delta = b^{2} - 4ac$ :
   - Si $\Delta > 0$ : deux racines réelles $z_1 = \dfrac{-b - \sqrt{\Delta}}{2a}$ et $z_2 = \dfrac{-b + \sqrt{\Delta}}{2a}$.
   - Si $\Delta = 0$ : une racine double réelle $z_0 = -\dfrac{b}{2a}$.
   - Si $\Delta < 0$ : on écrit $\Delta = i^{2}|\Delta|$ et l'équation admet **deux racines complexes conjuguées** :
     $$z_1 = \dfrac{-b - i\sqrt{|\Delta|}}{2a} \qquad \text{et} \qquad z_2 = \overline{z_1} = \dfrac{-b + i\sqrt{|\Delta|}}{2a}$$
2. **Factorisation d'un polynôme $P(z)$ de degré $3$ :**
   Si $z_0$ est racine de $P(z)$ ($P(z_0) = 0$), alors $P(z) = (z - z_0)(az^{2} + bz + c)$ où $a, b, c \in \mathbb{C}$ s'obtiennent par identification.
3. **Équation avec $z$ et $\overline{z}$ :** Poser $z = x + iy$ ($x, y \in \mathbb{R}$) et identifier parties réelle et imaginaire.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Équation du 2nd degré et degré 3 dans $\mathbb{C}$
1. Résoudre dans $\mathbb{C}$ : $z^{2} + 4z + 13 = 0$.
2. Soit $P(z) = z^{3} - (2 + i)z^{2} + (5 + 2i)z - 5i$.
   a) Vérifier que $z_0 = i$ est racine de $P$.
   b) Déterminer $a, b, c$ tels que $P(z) = (z - i)(az^{2} + bz + c)$, puis résoudre $P(z) = 0$ dans $\mathbb{C}$.

**Corrigé :**
1. $\Delta = 16 - 52 = -36 = (6i)^{2}$. Solutions : $z_1 = \dfrac{-4 - 6i}{2} = -2 - 3i$ et $z_2 = -2 + 3i$.
2. a) $P(i) = i^{3} - (2 + i)(-1) + (5 + 2i)i - 5i = -i + 2 + i + 5i - 2 - 5i = 0$.
   b) Par identification dans $(z - i)(az^{2} + bz + c) = az^{3} + (b - ia)z^{2} + (c - ib)z - ic$ :
      $a = 1$, $b - i = -2 - i \Rightarrow b = -2$, et $-ic = -5i \Rightarrow c = 5$.
      Donc $P(z) = (z - i)(z^{2} - 2z + 5)$.
      Pour $z^{2} - 2z + 5 = 0$ : $\Delta = 4 - 20 = -16 = (4i)^{2}$, d'où $z = 1 \pm 2i$.
      Finalement, $S = \{i ; 1 - 2i ; 1 + 2i\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Les solutions dans $\mathbb{C}$ de $z^{2} + 9 = 0$ sont :  
A. $\varnothing$  
B. $-3$ et $3$  
C. $-3i$ et $3i$  
D. $9i$ et $-9i$  
*Réponse correcte :* C — *Explication :* $z^{2} = -9 = (3i)^{2} \Leftrightarrow z = 3i$ ou $z = -3i$.

**Question 2 :** Si $2 - 5i$ est racine d'une équation du 2nd degré à coefficients **réels**, l'autre racine est :  
A. $-2 + 5i$  
B. $2 + 5i$  
C. $-2 - 5i$  
D. $5 - 2i$  
*Réponse correcte :* B — *Explication :* Les racines non réelles d'un polynôme à coefficients réels sont conjuguées.
