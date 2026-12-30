# SÉQUENCE 11 : ARGUMENT D'UN NOMBRE COMPLEXE NON NUL ET FORME TRIGONOMÉTRIQUE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Déterminer un argument $\theta = \arg(z)\;[2\pi]$** d'un nombre complexe non nul $z$ et passer de la forme algébrique à la **forme trigonométrique** $z = r(\cos\theta + i\sin\theta)$.
2. **Appliquer les propriétés des arguments** ($\arg(zz')$, $\arg\left(\dfrac{z}{z'}\right)$, $\arg(z^n)$, $\arg(\overline{z})$).
3. **Interpréter géométriquement** le module et l'argument : $\arg\left(\dfrac{z_C - z_A}{z_B - z_A}\right) \equiv (\overrightarrow{AB}, \overrightarrow{AC})\;[2\pi]$.

---

## I. Activité préparatoire
Dans le plan complexe muni du repère $(O ; \vec{u}, \vec{v})$, on place le point $M$ d'affixe $z = 1 + i\sqrt{3}$.
1. Calculer le module $r = |z|$.
2. Factoriser $r$ dans $z$ : $z = 2\left(\dfrac{1}{2} + i\dfrac{\sqrt{3}}{2}\right)$, puis reconnaître un angle remarquable $\theta$ tel que $\cos\theta = \dfrac{1}{2}$ et $\sin\theta = \dfrac{\sqrt{3}}{2}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Argument et forme trigonométrique
Soit $z = a + ib \in \mathbb{C}^{*}$ de point image $M$ et de module $r = |z| = \sqrt{a^{2} + b^{2}} > 0$.
- Un **argument** de $z$, noté $\arg(z)$, est toute mesure $\theta$ de l'angle orienté $(\vec{u}, \overrightarrow{OM})$ modulo $2\pi$ :
  $$\cos\theta = \dfrac{a}{r} \qquad \text{et} \qquad \sin\theta = \dfrac{b}{r}$$
- **Forme trigonométrique :** $z = r(\cos\theta + i\sin\theta)$.
- **Égalité :** Deux complexes non nuls sont égaux s'ils ont le même module et le même argument modulo $2\pi$.

### B. Propriétés des arguments et interprétation géométrique
Pour tous $z, z' \in \mathbb{C}^{*}$ et $n \in \mathbb{Z}$ :
- $\arg(\overline{z}) \equiv -\arg(z)\;[2\pi]$ et $\arg(-z) \equiv \arg(z) + \pi\;[2\pi]$ ;
- $\arg(z \cdot z') \equiv \arg(z) + \arg(z')\;[2\pi]$ ;
- $\arg\left(\dfrac{z}{z'}\right) \equiv \arg(z) - \arg(z')\;[2\pi]$ et $\arg(z^n) \equiv n\,\arg(z)\;[2\pi]$.
- **Angle orienté de deux vecteurs :** Pour $A, B, C$ distincts :
  $$(\overrightarrow{AB}, \overrightarrow{AC}) \equiv \arg\left(\dfrac{z_C - z_A}{z_B - z_A}\right)\;[2\pi]$$
  En particulier, $A, B, C$ sont alignés $\Leftrightarrow \dfrac{z_C - z_A}{z_B - z_A} \in \mathbb{R}$, et $(AB) \perp (AC) \Leftrightarrow \dfrac{z_C - z_A}{z_B - z_A} \in i\mathbb{R}^{*}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Forme trigonométrique et triangle rectangle isocèle
1. Écrire sous forme trigonométrique $z_1 = -1 + i$ et $z_2 = \sqrt{3} - i$, puis $Z = \dfrac{z_1}{z_2}$.
2. On donne $A(1 + i)$, $B(3 + 2i)$ et $C(2i)$ (soit $2i$? Vérifions : $z_C - z_A = -1 + i$? Non, prenons $C(0 ; 3)$ soit $z_C = 3i$). Calculer $\dfrac{z_C - z_A}{z_B - z_A}$ et en déduire la nature du triangle $ABC$.

**Corrigé :**
1. $|z_1| = \sqrt{2}$, $\cos\theta_1 = -\dfrac{\sqrt{2}}{2}$, $\sin\theta_1 = \dfrac{\sqrt{2}}{2} \Rightarrow \theta_1 = \dfrac{3\pi}{4}$, soit $z_1 = \sqrt{2}\left(\cos\dfrac{3\pi}{4} + i\sin\dfrac{3\pi}{4}\right)$.
   $|z_2| = 2$, $\cos\theta_2 = \dfrac{\sqrt{3}}{2}$, $\sin\theta_2 = -\dfrac{1}{2} \Rightarrow \theta_2 = -\dfrac{\pi}{6}$.
   $|Z| = \dfrac{\sqrt{2}}{2}$ et $\arg(Z) \equiv \dfrac{3\pi}{4} - \left(-\dfrac{\pi}{6}\right) = \dfrac{11\pi}{12}\;[2\pi]$.
2. $\dfrac{z_C - z_A}{z_B - z_A} = \dfrac{3i - (1 + i)}{(3 + 2i) - (1 + i)} = \dfrac{-1 + 2i}{2 + i} = \dfrac{(-1 + 2i)(2 - i)}{4 + 1} = \dfrac{-2 + i + 4i + 2}{5} = \dfrac{5i}{5} = i$.
   Comme $|i| = 1$ et $\arg(i) = \dfrac{\pi}{2}$, on a $\dfrac{AC}{AB} = 1$ et $(\overrightarrow{AB}, \overrightarrow{AC}) = \dfrac{\pi}{2}\;[2\pi]$ : le triangle $ABC$ est **rectangle isocèle direct en $A$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Un argument de $z = -3i$ est :  
A. $\dfrac{\pi}{2}$  
B. $-\dfrac{\pi}{2}$  
C. $\pi$  
D. $0$  
*Réponse correcte :* B — *Explication :* $-3i = 3\left(\cos\left(-\dfrac{\pi}{2}\right) + i\sin\left(-\dfrac{\pi}{2}\right)\right)$.

**Question 2 :** Si $\arg(z) = \dfrac{\pi}{3}\;[2\pi]$, alors un argument de $z^{4}$ est :  
A. $\dfrac{4\pi}{3}$  
B. $\dfrac{\pi}{12}$  
C. $-\dfrac{\pi}{3}$  
D. $\dfrac{\pi}{3}$  
*Réponse correcte :* A — *Explication :* $\arg(z^{4}) \equiv 4 \times \dfrac{\pi}{3} = \dfrac{4\pi}{3}\;[2\pi]$ (mesure principale $-\dfrac{2\pi}{3}$).
