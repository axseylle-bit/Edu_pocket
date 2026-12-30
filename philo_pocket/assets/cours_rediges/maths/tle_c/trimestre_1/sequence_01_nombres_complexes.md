# SÉQUENCE 1 : ENSEMBLE DES NOMBRES COMPLEXES (ALGÉBRIQUE, MODULE, ARGUMENT)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser la forme algébrique $z = a + ib$**, le conjugué $\overline{z}$ et les conditions de réalité ($z = \overline{z}$) ou d'imaginaire pur ($z = -\overline{z}$).
2. **Calculer le module $|z|$ et un argument $\arg(z)\;[2\pi]$** d'un nombre complexe non nul et les **interpréter géométriquement** ($AM = |z_M - z_A|$, $(\overrightarrow{AB}, \overrightarrow{AC}) \equiv \arg\left(\dfrac{z_C - z_A}{z_B - z_A}\right)\;[2\pi]$).

---

## I. Activité préparatoire
Soit $z = \dfrac{1 + i\sqrt{3}}{1 - i}$.
1. Écrire $z$ sous forme algébrique.
2. Calculer $|z|$ et un argument de $z$ en utilisant les propriétés du quotient.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Forme algébrique, conjugué et affixes
- Tout $z \in \mathbb{C}$ s'écrit de manière unique $z = a + ib$ ($a, b \in \mathbb{R}$, $i^{2} = -1$), représenté par le point $M(a ; b)$ d'affixe $z_M$.
- **Affixes :** $z_{\overrightarrow{AB}} = z_B - z_A$, $z_{\text{bar}\{(A,\alpha),(B,\beta)\}} = \dfrac{\alpha z_A + \beta z_B}{\alpha + \beta}$.
- **Conjugué :** $\overline{z} = a - ib$ ; $z \in \mathbb{R} \Leftrightarrow \overline{z} = z$ ; $z \in i\mathbb{R} \Leftrightarrow \overline{z} = -z$.

### B. Module et Argument
- **Module :** $|z| = \sqrt{a^{2} + b^{2}} = OM$, $z\overline{z} = |z|^{2}$, $|z + z'| \le |z| + |z'|$, $AB = |z_B - z_A|$.
- **Argument ($z \neq 0$) :** $\theta = \arg(z)\;[2\pi]$ vérifie $\cos\theta = \dfrac{a}{|z|}$ et $\sin\theta = \dfrac{b}{|z|}$.
  - $\arg(zz') \equiv \arg(z) + \arg(z')\;[2\pi]$, $\arg\left(\dfrac{z}{z'}\right) \equiv \arg(z) - \arg(z')\;[2\pi]$, $\arg(z^n) \equiv n\,\arg(z)\;[2\pi]$.
  - **Angle orienté :** $(\overrightarrow{AB}, \overrightarrow{CD}) \equiv \arg\left(\dfrac{z_D - z_C}{z_B - z_A}\right)\;[2\pi]$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Ensemble de points
Déterminer dans le plan complexe l'ensemble des points $M(z)$ ($z \neq 1$) tels que $Z = \dfrac{z + i}{z - 1}$ soit :
1. Un nombre réel.
2. Un nombre imaginaire pur.

**Corrigé :**
Posons $A(1 ; 0)$ ($z_A = 1$) et $B(0 ; -1)$ ($z_B = -i$). Alors $Z = \dfrac{z - z_B}{z - z_A}$.
1. $Z \in \mathbb{R} \Leftrightarrow M = B$ ou $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv 0\;[\pi]$. L'ensemble est donc la **droite $(AB)$ privée du point $A$**.
2. $Z \in i\mathbb{R} \Leftrightarrow M = B$ ou $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \dfrac{\pi}{2}\;[\pi]$. L'ensemble est donc le **cercle de diamètre $[AB]$ privé du point $A$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout $z \in \mathbb{C}$, l'expression $z + \overline{z}$ vaut :  
A. $2i\,\text{Im}(z)$  
B. $2\,\text{Re}(z)$  
C. $|z|^{2}$  
D. $0$  
*Réponse correcte :* B — *Explication :* $(a + ib) + (a - ib) = 2a = 2\,\text{Re}(z)$.

**Question 2 :** L'affixe du vecteur $\overrightarrow{AB}$ avec $A(2 - i)$ et $B(-1 + 3i)$ est :  
A. $1 + 2i$  
B. $-3 + 4i$  
C. $3 - 4i$  
D. $-3 + 2i$  
*Réponse correcte :* B — *Explication :* $z_B - z_A = (-1 + 3i) - (2 - i) = -3 + 4i$.
