# SÉQUENCE 41 : APPLICATIONS AFFINES (PARTIE B : AFFINITÉ ORTHOGONALE ET CONSERVATION)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir une affinité orthogonale** d'axe $(D)$ et de rapport $k \in \mathbb{R}$ ($k \neq 0$) et écrire son expression analytique.
2. **Exploiter les propriétés de conservation** des transformations affines (barycentres, alignement, parallélisme, rapport de longueurs sur des droites parallèles, rapport des aires $|\det(\varphi)|$).

---

## I. Activité préparatoire
Dans un repère orthonormé, on considère la transformation $f$ qui à $M(x ; y)$ associe $M'(x ; 2y)$.
1. Quelle est l'image du cercle $x^{2} + y^{2} = 1$ par $f$ ?
2. Comment appelle-t-on la courbe obtenue ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Affinité orthogonale d'axe $(D)$ et de rapport $k$
Soit $(D)$ une droite du plan et $k \in \mathbb{R}$. Pour tout point $M$, soit $H$ son projeté orthogonal sur $(D)$.
- L'**affinité orthogonale** $f$ d'axe $(D)$ et de rapport $k$ associe à $M$ le point $M'$ tel que :
  $$\overrightarrow{HM'} = k\,\overrightarrow{HM}$$
- *Cas particuliers :*
  - $k = 1$ : Identité ($\text{Id}$).
  - $k = 0$ : Projection orthogonale sur $(D)$.
  - $k = -1$ : Réflexion d'axe $(D)$.
- Dans un repère orthonormé où $(D)$ est l'axe $(Ox)$, $f(x ; y) = (x ; ky)$.

### B. Propriétés de conservation des transformations affines
- Toute transformation affine bijective conserve les **barycentres**, l'**alignement**, le **parallélisme** et les **rapports de mesures algébriques** sur des droites parallèles.
- Elle multiplie les **aires** par une constante égale à $|\det(\varphi)|$ (pour l'affinité orthogonale de rapport $k$, les aires sont multipliées par $|k|$).
- *Application aux coniques :* L'image d'un cercle de rayon $R$ par une affinité orthogonale de rapport $k \neq 0, \pm 1$ est une **ellipse** d'aire $\pi |k| R^{2}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Image d'un cercle par affinité orthogonale
Soit $(C)$ le cercle de centre $O$ et de rayon $a > 0$, et $f$ l'affinité orthogonale d'axe $(Ox)$ et de rapport $k = \dfrac{b}{a}$ ($0 < b < a$).
1. Donner l'expression analytique de $f$ dans $(O ; \vec{i}, \vec{j})$.
2. Montrer que l'image $(E) = f(C)$ a pour équation $\dfrac{x^{2}}{a^{2}} + \dfrac{y^{2}}{b^{2}} = 1$ et calculer son aire.

**Corrigé :**
1. Pour $M(x ; y)$, $H(x ; 0)$, donc $\overrightarrow{HM'} = \dfrac{b}{a}\overrightarrow{HM} \Longleftrightarrow \begin{cases} x' = x \\ y' = \dfrac{b}{a}y \end{cases}$.
2. $M(x ; y) \in (C) \Longleftrightarrow x^{2} + y^{2} = a^{2}$. En remplaçant $x = x'$ et $y = \dfrac{a}{b}y'$ :
   $$(x')^{2} + \dfrac{a^{2}}{b^{2}}(y')^{2} = a^{2} \Longleftrightarrow \dfrac{(x')^{2}}{a^{2}} + \dfrac{(y')^{2}}{b^{2}} = 1$$
   C'est l'équation d'une **ellipse** de demi-axes $a$ et $b$. Comme l'aire de $(C)$ est $\pi a^{2}$, l'aire de l'ellipse est $|k| \times \pi a^{2} = \dfrac{b}{a}\pi a^{2} = \pi a b$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'affinité orthogonale d'axe $(D)$ et de rapport $k = -1$ est :  
A. L'identité  
B. La projection orthogonale sur $(D)$  
C. La réflexion d'axe $(D)$  
D. Une homothétie  
*Réponse correcte :* C — *Explication :* $\overrightarrow{HM'} = -\overrightarrow{HM}$ signifie que $H$ est le milieu de $[MM']$.

**Question 2 :** L'aire de l'ellipse $\dfrac{x^{2}}{9} + \dfrac{y^{2}}{4} = 1$ ($a = 3, b = 2$) vaut :  
A. $6\pi$  
B. $13\pi$  
C. $36\pi$  
D. $5\pi$  
*Réponse correcte :* A — *Explication :* $\mathcal{A} = \pi ab = \pi \times 3 \times 2 = 6\pi$.
