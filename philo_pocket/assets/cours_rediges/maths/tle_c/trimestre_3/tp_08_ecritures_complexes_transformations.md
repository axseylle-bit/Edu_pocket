# TP 8 : ÉCRITURES COMPLEXES DES TRANSFORMATIONS DU PLAN

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Reconnaître et écrire l'expression complexe** des déplacements ($z' = e^{i\theta}z + b$), homothéties, similitudes directes ($z' = az + b$) et **antidéplacements / similitudes indirectes** ($z' = a\overline{z} + b$).
2. **Déterminer les éléments caractéristiques** d'une réflexion, d'une symétrie glissée ou d'une similitude à partir de son écriture complexe.

---

## I. Activité préparatoire
Soit $f$ l'application d'écriture complexe $z' = i\overline{z} + 1 - i$.
1. Vérifier que $|f(z_1) - f(z_2)| = |z_1 - z_2|$ et que $f$ inverse les angles orientés.
2. Résoudre $z = i\overline{z} + 1 - i$ (en posant $z = x + iy$) pour trouver l'ensemble des points invariants.

---

## II. Savoir-faire essentiels

- **$z' = az + b$ ($a \in \mathbb{C}^{*}$) :** similitude **directe** (déplacement si $|a| = 1$).
- **$z' = a\overline{z} + b$ ($a \in \mathbb{C}^{*}$) :** similitude **indirecte** de rapport $k = |a|$ (antidéplacement si $|a| = 1$).
  - Si $|a| = 1$ :
    - Si $a\overline{b} + b = 0$ : c'est une **réflexion** dont l'axe est la droite des points invariants ($z = a\overline{z} + b$).
    - Si $a\overline{b} + b \neq 0$ : c'est une **symétrie glissée** de vecteur $\vec{u}$ d'affixe $\dfrac{a\overline{b} + b}{2}$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Antidéplacement et similitude directe
Identifier les transformations suivantes :
1. $z' = e^{i\dfrac{\pi}{2}}\overline{z} + 2$
2. $z' = (1 - i\sqrt{3})z + 2\sqrt{3}i$

**Corrigé :**
1. Ici $a = i$ ($|a| = 1$), écriture avec $\overline{z}$ : c'est un **antidéplacement**.
   Calculons $a\overline{b} + b = i(2) + 2 = 2 + 2i \neq 0$ : c'est donc une **symétrie glissée** de vecteur $\vec{u}$ d'affixe $\dfrac{2 + 2i}{2} = 1 + i$.
   L'axe $\Delta$ est dirigé par $\vec{u}(1 ; 1)$ et passe par le milieu de $(0 ; f(0))$ : $f(0) = 2$, milieu $(1 ; 0)$, donc $\Delta$ passe par $(1 ; 0)$ et a pour équation $y = x - 1$.
2. $a = 1 - i\sqrt{3} = 2e^{-i\dfrac{\pi}{3}}$ : **similitude directe** de rapport $k = 2$ et d'angle $\theta = -\dfrac{\pi}{3}$.
   Centre $\omega = \dfrac{2\sqrt{3}i}{1 - (1 - i\sqrt{3})} = \dfrac{2\sqrt{3}i}{i\sqrt{3}} = 2$, soit $\Omega(2 ; 0)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écriture complexe $z' = \overline{z} + 4$ représente :  
A. Une translation  
B. Une réflexion d'axe $(Ox)$  
C. Une symétrie glissée d'axe $(Ox)$ et de vecteur $4\vec{u}$  
D. Une rotation  
*Réponse correcte :* C — *Explication :* $z' = s_{(Ox)}(z)$ suivi de $t_{4\vec{u}}$ ($a = 1, b = 4 \Rightarrow a\overline{b} + b = 8 \neq 0$).

**Question 2 :** La transformation $z' = -i\overline{z}$ est une réflexion par rapport à la droite :  
A. $y = x$  
B. $y = -x$  
C. $x = 0$  
D. $y = 0$  
*Réponse correcte :* B — *Explication :* $x + iy = -i(x - iy) = -y - ix \Leftrightarrow y = -x$.
