# SÉQUENCE 1 : ENSEMBLE DES NOMBRES COMPLEXES (FORME ALGÉBRIQUE, CONJUGUÉ, MODULE)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 1 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Maîtriser l'écriture algébrique $z = a + ib$** ($a, b \in \mathbb{R}$, $i^{2} = -1$) et les opérations dans $\mathbb{C}$ (somme, produit, inverse, quotient).
2. **Utiliser la représentation géométrique** d'un complexe : point image $M(a ; b)$ d'affixe $z_M$, vecteur image $\vec{u}$ d'affixe $z_{\vec{u}}$, affixe de $\overrightarrow{AB}$ ($z_B - z_A$) et du milieu.
3. **Calculer le conjugué $\overline{z}$ et le module $|z|$** et exploiter leurs propriétés ($z\overline{z} = |z|^{2}$, caractérisation d'un réel ou d'un imaginaire pur, distance $AB = |z_B - z_A|$).

---

## I. Activité préparatoire
On introduit un nombre $i$ tel que $i^{2} = -1$, et l'on considère $z_1 = 3 + 2i$ et $z_2 = 1 - 4i$.
1. Calculer $z_1 + z_2$, $z_1 \times z_2$ et $(3 + 2i)(3 - 2i)$.
2. En utilisant l'identité $(a + ib)(a - ib) = a^{2} + b^{2}$, écrire $\dfrac{1}{3 + 2i}$ sous forme algébrique $x + iy$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Forme algébrique et opérations dans $\mathbb{C}$
Il existe un ensemble $\mathbb{C}$, contenant $\mathbb{R}$, muni d'un élément $i$ vérifiant **$i^{2} = -1$**. Tout nombre complexe $z \in \mathbb{C}$ s'écrit de manière unique sous **forme algébrique** :
$$z = a + ib \qquad (a \in \mathbb{R},\; b \in \mathbb{R})$$
- $a = \text{Re}(z)$ est la **partie réelle** de $z$ ; $b = \text{Im}(z)$ est sa **partie imaginaire**.
- $z$ est **réel** $\Leftrightarrow \text{Im}(z) = 0$ ; $z$ est **imaginaire pur** $\Leftrightarrow \text{Re}(z) = 0$.
- **Égalité :** $a + ib = a' + ib' \Leftrightarrow a = a'$ et $b = b'$.

### B. Représentation géométrique et affixe
Dans le plan muni d'un repère orthonormé direct $(O ; \vec{u}, \vec{v})$ (appelé **plan complexe**) :
- À tout complexe $z = a + ib$ correspond un unique point **image** $M(a ; b)$ et un vecteur $\overrightarrow{OM}(a ; b)$. Réciproquement, $z$ est l'**affixe** de $M$ (notée $z_M$).
- **Affixe d'un vecteur $\overrightarrow{AB}$ :** $z_{\overrightarrow{AB}} = z_B - z_A$.
- **Affixe du milieu $I$ de $[AB]$ :** $z_I = \dfrac{z_A + z_B}{2}$.

### C. Conjugué et module d'un nombre complexe
- **Conjugué :** Le conjugué de $z = a + ib$ est $\overline{z} = a - ib$.
  - $\overline{z + z'} = \overline{z} + \overline{z'}$, $\overline{z \cdot z'} = \overline{z} \cdot \overline{z'}$, $\overline{\left(\dfrac{z}{z'}\right)} = \dfrac{\overline{z}}{\overline{z'}}$ ($z' \neq 0$).
  - $z \in \mathbb{R} \Leftrightarrow \overline{z} = z$ ; $z \in i\mathbb{R} \Leftrightarrow \overline{z} = -z$.
- **Module :** Le module de $z = a + ib$ est le réel positif $|z| = \sqrt{a^{2} + b^{2}} = OM$.
  - $z \cdot \overline{z} = a^{2} + b^{2} = |z|^{2}$ (permet de mettre un quotient $\dfrac{z}{z'} = \dfrac{z\,\overline{z'}}{|z'|^{2}}$ sous forme algébrique).
  - $|z \cdot z'| = |z| \cdot |z'|$, $\left|\dfrac{z}{z'}\right| = \dfrac{|z|}{|z'|}$, $|z + z'| \le |z| + |z'|$ (inégalité triangulaire).
  - **Distance :** $AB = |z_B - z_A|$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Forme algébrique et module
Soient $z_1 = 2 - 3i$ et $z_2 = 1 + i$.
1. Écrire sous forme algébrique $Z_1 = z_1 \cdot z_2$ et $Z_2 = \dfrac{z_1}{z_2}$.
2. Calculer $|z_1|$, $|z_2|$ et vérifier que $|Z_2| = \dfrac{|z_1|}{|z_2|}$.

**Corrigé :**
1. $Z_1 = (2 - 3i)(1 + i) = 2 + 2i - 3i - 3i^{2} = 2 - i + 3 = 5 - i$.
   $Z_2 = \dfrac{(2 - 3i)(1 - i)}{(1 + i)(1 - i)} = \dfrac{2 - 2i - 3i + 3i^{2}}{1^{2} + 1^{2}} = \dfrac{-1 - 5i}{2} = -\dfrac{1}{2} - \dfrac{5}{2}i$.
2. $|z_1| = \sqrt{2^{2} + (-3)^{2}} = \sqrt{13}$ ; $|z_2| = \sqrt{1^{2} + 1^{2}} = \sqrt{2}$.
   $|Z_2| = \sqrt{\left(-\dfrac{1}{2}\right)^{2} + \left(-\dfrac{5}{2}\right)^{2}} = \sqrt{\dfrac{1 + 25}{4}} = \sqrt{\dfrac{26}{4}} = \dfrac{\sqrt{13}}{\sqrt{2}} = \dfrac{|z_1|}{|z_2|}$.

### Exercice 2 : Ensemble de points
Déterminer l'ensemble des points $M(z)$ tels que $|z - 2 + i| = |z + 1 - 3i|$.

**Corrigé :**
On pose $A(2 - i)$ et $B(-1 + 3i)$. L'égalité s'écrit $|z - z_A| = |z - z_B|$, soit $AM = BM$.
L'ensemble des points $M$ est donc la **médiatrice du segment $[AB]$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La forme algébrique de $\dfrac{1 + i}{1 - i}$ est :  
A. $1$  
B. $-i$  
C. $i$  
D. $1 + i$  
*Réponse correcte :* C — *Explication :* $\dfrac{(1 + i)^{2}}{1 + 1} = \dfrac{1 + 2i - 1}{2} = i$.

**Question 2 :** L'ensemble des points $M(z)$ vérifiant $|z - 3i| = 5$ est :  
A. Une droite  
B. Le cercle de centre $A(0 ; 3)$ et de rayon $5$  
C. Le cercle de centre $A(3 ; 0)$ et de rayon $5$  
D. La médiatrice de $[OA]$  
*Réponse correcte :* B — *Explication :* $z_A = 3i$ correspond au point $(0 ; 3)$, et $AM = 5$.
