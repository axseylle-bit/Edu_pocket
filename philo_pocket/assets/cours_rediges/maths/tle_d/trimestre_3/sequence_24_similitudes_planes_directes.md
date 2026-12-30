# SÉQUENCE 24 : SIMILITUDES PLANES DIRECTES

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Déterminer l'écriture complexe $z' = az + b$** ($a \in \mathbb{C}^{*}$) d'une similitude directe donnée par ses éléments caractéristiques ou par **deux points et leurs images**.
2. **Déterminer les éléments caractéristiques** (centre $\Omega$, rapport $k = |a|$, angle $\theta = \arg(a)$), la **composée** et la **réciproque** d'une similitude directe, et sa **décomposition** en homothétie et rotation de même centre.
3. **Utiliser les propriétés de conservation** (angles orientés, alignement, barycentre, orthogonalité, multiplication des longueurs par $k$ et des aires par $k^{2}$).

---

## I. Activité préparatoire
Soit $s$ la transformation d'écriture complexe $z' = (1 + i)z + 2$.
1. Calculer le rapport $k = |1 + i|$ et l'angle $\theta = \arg(1 + i)$.
2. Trouver l'affixe $\omega$ du point invariant $\Omega$ vérifiant $\omega = (1 + i)\omega + 2$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition complexe et éléments caractéristiques
Une **similitude plane directe** $s$ a pour écriture complexe :
$$z' = az + b \qquad (a \in \mathbb{C}^{*},\; b \in \mathbb{C})$$
- **Si $a = 1$ :** $s$ est la translation de vecteur $\vec{u}(b)$.
- **Si $a \neq 1$ :** $s$ admet un unique **centre** $\Omega$ d'affixe $\omega = \dfrac{b}{1 - a}$, un **rapport** $k = |a| > 0$ et un **angle** $\theta = \arg(a)\;[2\pi]$. Elle s'écrit $z' - \omega = a(z - \omega)$.
- **Forme réduite (décomposition) :** $s = h(\Omega, k) \circ r(\Omega, \theta) = r(\Omega, \theta) \circ h(\Omega, k)$ (commutatif car même centre).

### B. Détermination, composée, réciproque et images de figures
- **Détermination unique :** Étant donnés $A \neq B$ et $A' \neq B'$, il existe une **unique** similitude directe $s$ telle que $s(A) = A'$ et $s(B) = B'$ :
  $$a = \dfrac{z_{B'} - z_{A'}}{z_B - z_A}, \qquad k = \dfrac{A'B'}{AB}, \qquad \theta \equiv (\overrightarrow{AB}, \overrightarrow{A'B'})\;[2\pi]$$
- **Réciproque :** La réciproque de $s(\Omega, k, \theta)$ est $s^{-1}\left(\Omega, \dfrac{1}{k}, -\theta\right)$.
- **Composée :** La composée de deux similitudes directes de rapports $k_1, k_2$ et d'angles $\theta_1, \theta_2$ est une similitude directe de rapport $k_1 k_2$ et d'angle $\theta_1 + \theta_2$.
- **Images de figures :** $s$ conserve les angles orientés, le parallélisme, l'orthogonalité et les barycentres ; elle transforme une droite en droite, un cercle de rayon $R$ en cercle de rayon $kR$, et multiplie les aires par $k^{2}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Similitude définie par deux points et leurs images
Déterminer l'écriture complexe et les éléments caractéristiques de la similitude directe $s$ telle que $s(A) = B$ et $s(B) = C$, avec $A(1 ; 0)$, $B(0 ; 1)$ et $C(-1 ; 1)$.

**Corrigé :**
$z_A = 1$, $z_B = i$, $z_C = -1 + i$.
$$a = \dfrac{z_C - z_B}{z_B - z_A} = \dfrac{-1 + i - i}{i - 1} = \dfrac{-1}{-1 + i} = \dfrac{1}{1 - i} = \dfrac{1 + i}{2}$$
Puis $b = z_B - a z_A = i - \dfrac{1 + i}{2}(1) = -\dfrac{1}{2} + \dfrac{1}{2}i$.
Ainsi $z' = \dfrac{1 + i}{2}z + \dfrac{-1 + i}{2}$.
- Rapport : $k = \left|\dfrac{1 + i}{2}\right| = \dfrac{\sqrt{2}}{2}$.
- Angle : $\theta = \arg\left(\dfrac{1 + i}{2}\right) = \dfrac{\pi}{4}\;[2\pi]$.
- Centre $\Omega$ : $\omega = \dfrac{(-1 + i)/2}{1 - (1 + i)/2} = \dfrac{-1 + i}{1 - i} = \dfrac{(-1 + i)(1 + i)}{2} = \dfrac{-2}{2} = -1$, soit $\Omega(-1 ; 0)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une similitude directe de rapport $k = 3$ transforme un triangle d'aire $5\text{ cm}^{2}$ en un triangle d'aire :  
A. $15\text{ cm}^{2}$  
B. $45\text{ cm}^{2}$  
C. $8\text{ cm}^{2}$  
D. $\dfrac{5}{3}\text{ cm}^{2}$  
*Réponse correcte :* B — *Explication :* Les aires sont multipliées par $k^{2} = 3^{2} = 9$, soit $5 \times 9 = 45\text{ cm}^{2}$.

**Question 2 :** La réciproque de la similitude de centre $\Omega$, de rapport $2$ et d'angle $\dfrac{\pi}{3}$ a pour rapport et angle :  
A. $2$ et $-\dfrac{\pi}{3}$  
B. $\dfrac{1}{2}$ et $-\dfrac{\pi}{3}$  
C. $\dfrac{1}{2}$ et $\dfrac{\pi}{3}$  
D. $-2$ et $-\dfrac{\pi}{3}$  
*Réponse correcte :* B — *Explication :* $s^{-1}$ a pour rapport $\dfrac{1}{k} = \dfrac{1}{2}$ et pour angle $-\theta = -\dfrac{\pi}{3}$.
