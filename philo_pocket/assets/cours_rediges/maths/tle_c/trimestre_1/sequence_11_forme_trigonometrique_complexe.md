# SÉQUENCE 11 : FORME TRIGONOMÉTRIQUE D'UN NOMBRE COMPLEXE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Passer de la forme algébrique à la forme trigonométrique** $z = r(\cos\theta + i\sin\theta)$ et réciproquement.
2. **Appliquer les propriétés sur les modules et les arguments** (produit, inverse, quotient, puissance $z^n$).

---

## I. Activité préparatoire
Soit $z_1 = 1 + i$ et $z_2 = \sqrt{3} + i$.
1. Écrire $z_1$ et $z_2$ sous forme trigonométrique.
2. En déduire la forme trigonométrique de $z_1 \cdot z_2$, puis les valeurs exactes de $\cos\dfrac{5\pi}{12}$ et $\sin\dfrac{5\pi}{12}$.

---

## II. Cours structuré et Savoirs fondamentaux

Tout complexe $z = a + ib \neq 0$ de module $r = |z| > 0$ et d'argument $\theta$ s'écrit :
$$z = r(\cos\theta + i\sin\theta)$$
Pour $z = r(\cos\theta + i\sin\theta)$ et $z' = r'(\cos\theta' + i\sin\theta')$ non nuls :
- **Produit :** $z \cdot z' = rr'\left(\cos(\theta + \theta') + i\sin(\theta + \theta')\right)$ ;
- **Inverse :** $\dfrac{1}{z} = \dfrac{1}{r}\left(\cos(-\theta) + i\sin(-\theta)\right)$ ;
- **Quotient :** $\dfrac{z}{z'} = \dfrac{r}{r'}\left(\cos(\theta - \theta') + i\sin(\theta - \theta')\right)$ ;
- **Puissance ($n \in \mathbb{Z}$) :** $z^n = r^n\left(\cos(n\theta) + i\sin(n\theta)\right)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Application aux lignes trigonométriques de $\dfrac{\pi}{12}$
Soient $z_1 = \sqrt{6} - i\sqrt{2}$ et $z_2 = 2 - 2i$.
1. Mettre $z_1$ et $z_2$ sous forme trigonométrique.
2. Calculer $Z = \dfrac{z_1}{z_2}$ sous forme algébrique puis sous forme trigonométrique, et en déduire $\cos\dfrac{\pi}{12}$ et $\sin\dfrac{\pi}{12}$.

**Corrigé :**
1. $|z_1| = \sqrt{6 + 2} = 2\sqrt{2}$ et $\cos\theta_1 = \dfrac{\sqrt{3}}{2}$, $\sin\theta_1 = -\dfrac{1}{2} \Rightarrow \theta_1 = -\dfrac{\pi}{6}$.
   $|z_2| = 2\sqrt{2}$ et $\cos\theta_2 = \dfrac{\sqrt{2}}{2}$, $\sin\theta_2 = -\dfrac{\sqrt{2}}{2} \Rightarrow \theta_2 = -\dfrac{\pi}{4}$.
2. - Forme trigonométrique : $|Z| = \dfrac{2\sqrt{2}}{2\sqrt{2}} = 1$ et $\arg(Z) \equiv -\dfrac{\pi}{6} - \left(-\dfrac{\pi}{4}\right) = \dfrac{\pi}{12}\;[2\pi]$, soit $Z = \cos\dfrac{\pi}{12} + i\sin\dfrac{\pi}{12}$.
   - Forme algébrique : $Z = \dfrac{(\sqrt{6} - i\sqrt{2})(1 + i)}{2(1 - i)(1 + i)} = \dfrac{(\sqrt{6} + \sqrt{2}) + i(\sqrt{6} - \sqrt{2})}{4}$.
   Par identification : $\cos\dfrac{\pi}{12} = \dfrac{\sqrt{6} + \sqrt{2}}{4}$ et $\sin\dfrac{\pi}{12} = \dfrac{\sqrt{6} - \sqrt{2}}{4}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour quelles valeurs de $n \in \mathbb{N}^{*}$ le complexe $(1 + i\sqrt{3})^n$ est-il un réel positif ?  
A. $n$ multiple de $3$  
B. $n$ multiple de $6$  
C. $n$ pair  
D. $n = 2$  
*Réponse correcte :* B — *Explication :* $\arg(1 + i\sqrt{3}) = \dfrac{\pi}{3}$, donc $n\dfrac{\pi}{3} \equiv 0\;[2\pi] \Leftrightarrow n$ multiple de $6$.

**Question 2 :** Le module de $\dfrac{(1 + i)^{4}}{(1 - i\sqrt{3})^{2}}$ est :  
A. $1$  
B. $2$  
C. $4$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* A — *Explication :* $\dfrac{(\sqrt{2})^{4}}{2^{2}} = \dfrac{4}{4} = 1$.
