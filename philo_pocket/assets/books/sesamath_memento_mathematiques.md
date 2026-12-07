# Sésamath : Mémento & Formulaire des Mathématiques Fondamentales
## Synthèse Didactique pour le Collège (Cycle 4 : 5e, 4e, 3e) et la Classe de Seconde
**Auteurs : Association Sésamath (Collectif libre d'enseignants de mathématiques)**  
*Licence : Creative Commons Attribution - Partage dans les Mêmes Conditions 4.0 International (CC-BY-SA 4.0)*  
*Source de référence : Manuels Libres Sésamath (https://manuel.sesamath.net/)*  
*Public Cible : Collégiens (préparation BEPC), Lycéens (2nde générale et technique) et Enseignants*

---

## Notice Pédagogique & Cadre Libre
L'association Sésamath est une organisation pionnière de professeurs de mathématiques engagés dans la création de manuels scolaires libres, collaboratifs et ouverts à tous. Ce mémento rassemble l'ensemble des définitions, formules, théorèmes fondamentaux et règles opératoires indispensables pour maîtriser les programmes de mathématiques du premier cycle secondaire et de la transition vers le lycée.

---

## PARTIE I : NOMBRES, ARITHMÉTIQUE & CALCUL LITTÉRAL

### 1. Nombres Premiers & Décomposition en Facteurs Premiers
* **Définition :** Un nombre entier naturel est dit **premier** s'il possède exactement deux diviseurs distincts : $1$ et lui-même.
  * Les premiers nombres premiers sont : $2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41\dots$
  * Le nombre $1$ n'est pas premier (il n'a qu'un seul diviseur). Le nombre $2$ est le seul nombre premier pair.
* **Théorème fondamental de l'arithmétique :** Tout nombre entier supérieur ou égal à $2$ se décompose de manière unique (à l'ordre des facteurs près) en un produit de facteurs premiers.
  * *Exemple :* $360 = 2^3 \times 3^2 \times 5$.
* **Plus Grand Commun Diviseur (PGCD) :** Le PGCD de deux nombres est le produit des facteurs premiers communs affectés de leur plus petit exposant. Deux nombres dont le PGCD vaut $1$ sont dits **premiers entre eux** (leur fraction est alors irréductible).

---

### 2. Fractions et Nombres Rationnels
Soient $a, b, c, d$ des nombres avec $b \neq 0$ et $d \neq 0$ :
* **Égalité de fractions :** $\frac{a}{b} = \frac{c}{d} \iff a \cdot d = b \cdot c$ (produit en croix).
* **Addition et soustraction (même dénominateur) :** $\frac{a}{b} + \frac{c}{b} = \frac{a + c}{b}$.
* **Addition (dénominateurs différents) :** Réduire impérativement au même dénominateur commun :
  $$\frac{a}{b} + \frac{c}{d} = \frac{a \cdot d + b \cdot c}{b \cdot d}$$
* **Multiplication :** On multiplie les numérateurs entre eux et les dénominateurs entre eux :
  $$\frac{a}{b} \times \frac{c}{d} = \frac{a \cdot c}{b \cdot d}$$
* **Division :** Diviser par une fraction non nulle revient à multiplier par son inverse :
  $$\frac{\frac{a}{b}}{\frac{c}{d}} = \frac{a}{b} \times \frac{d}{c} = \frac{a \cdot d}{b \cdot c}$$

---

### 3. Puissances et Notation Scientifique
Pour tout nombre relatif $a \neq 0$ et pour tous entiers $n$ et $p$ :
* $a^n = \underbrace{a \times a \times \dots \times a}_{n \text{ facteurs}}$ ; $a^0 = 1$ ; $a^1 = a$ ; $a^{-n} = \frac{1}{a^n}$.
* **Règles opératoires :**
  * $a^n \times a^p = a^{n+p}$
  * $\frac{a^n}{a^p} = a^{n-p}$
  * $(a^n)^p = a^{n \times p}$
  * $(a \times b)^n = a^n \times b^n$
* **Écriture scientifique :** Tout nombre décimal positif s'écrit de manière unique sous la forme :
  $$a \times 10^n \quad \text{avec} \quad 1 \le a < 10 \quad \text{et} \quad n \in \mathbb{Z}$$

---

### 4. Calcul Littéral & Identités Remarquables
* **Distributivité simple :** $k(a + b) = k \cdot a + k \cdot b$ et $k(a - b) = k \cdot a - k \cdot b$.
* **Double distributivité :** $(a + b)(c + d) = a \cdot c + a \cdot d + b \cdot c + b \cdot d$.
* **Les 3 Identités Remarquables Fondamentales :**
  1. $(a + b)^2 = a^2 + 2ab + b^2$ (Carré d'une somme)
  2. $(a - b)^2 = a^2 - 2ab + b^2$ (Carré d'une différence)
  3. $(a - b)(a + b) = a^2 - b^2$ (Différence de deux carrés)
* **Équation produit-nul :** Un produit de facteurs est nul si et seulement si l'un au moins des facteurs est nul :
  $$A \times B = 0 \iff A = 0 \quad \text{ou} \quad B = 0$$

---

## PARTIE II : GÉOMÉTRIE PLANE, THÉORÈMES & TRIGONOMÉTRIE

### 1. Le Théorème de Pythagore (Calcul de Longueur & Triangle Rectangle)
Dans un triangle $ABC$ :
* **Théorème direct :** Si le triangle $ABC$ est rectangle en $A$, alors le carré de l'hypoténuse est égal à la somme des carrés des deux autres côtés :
  $$BC^2 = AB^2 + AC^2$$
* **Réciproque du théorème :** Si dans un triangle $ABC$, le plus grand côté vérifie $BC^2 = AB^2 + AC^2$, alors le triangle est rectangle en $A$.
* **Contraposée :** Si $BC^2 \neq AB^2 + AC^2$, alors le triangle n'est pas rectangle.

---

### 2. Le Théorème de Thalès (Parallélisme & Proportionnalité)
Soient deux droites $(d)$ et $(d')$ sécantes en un point $A$. Soient $B$ et $M$ deux points de $(d)$ distincts de $A$, et $C$ et $N$ deux points de $(d')$ distincts de $A$.
* **Théorème direct :** Si les droites $(BC)$ et $(MN)$ sont parallèles, alors les longueurs des côtés des triangles $ABC$ et $AMN$ sont proportionnelles :
  $$\frac{AM}{AB} = \frac{AN}{AC} = \frac{MN}{BC}$$
* **Réciproque du théorème :** Si les points $A, M, B$ d'une part, et $A, N, C$ d'autre part sont alignés dans le même ordre et si $\frac{AM}{AB} = \frac{AN}{AC}$, alors les droites $(MN)$ et $(BC)$ sont parallèles.

---

### 3. Trigonométrie dans le Triangle Rectangle
Dans un triangle rectangle, pour un angle aigu $\widehat{B}$ :
* **Cosinus :** $\cos(\widehat{B}) = \frac{\text{Côté adjacent}}{\text{Hypoténuse}}$
* **Sinus :** $\sin(\widehat{B}) = \frac{\text{Côté opposé}}{\text{Hypoténuse}}$
* **Tangente :** $\tan(\widehat{B}) = \frac{\text{Côté opposé}}{\text{Côté adjacent}}$
* **Moyen mnémotechnique universel :** **CAH - SOH - TOA**
* **Formules fondamentales :** Pour tout angle aigu $\alpha$ :
  $$\cos^2(\alpha) + \sin^2(\alpha) = 1 \qquad \text{et} \qquad \tan(\alpha) = \frac{\sin(\alpha)}{\cos(\alpha)}$$

---

### 4. Vecteurs & Repérage du Plan (Passage 3e - Seconde)
Dans un repère orthonormé $(O; \vec{i}, \vec{j})$, soient $A(x_A; y_A)$ et $B(x_B; y_B)$ :
* **Coordonnées du vecteur $\vec{AB}$ :** $\vec{AB} \begin{pmatrix} x_B - x_A \\ y_B - y_A \end{pmatrix}$.
* **Distance entre deux points :** $AB = \sqrt{(x_B - x_A)^2 + (y_B - y_A)^2}$.
* **Coordonnées du milieu $I$ du segment $[AB]$ :**
  $$x_I = \frac{x_A + x_B}{2} \qquad \text{et} \qquad y_I = \frac{y_A + y_B}{2}$$
* **Colinéarité de deux vecteurs :** $\vec{u}(x; y)$ et $\vec{v}(x'; y')$ sont colinéaires si et seulement si leur déterminant est nul :
  $$x \cdot y' - y \cdot x' = 0$$

---

## PARTIE III : FONCTIONS, STATISTIQUES & PROBABILITÉS

### 1. Généralités sur les Fonctions
* Une fonction $f$ associe à tout nombre $x$ d'un ensemble de définition un unique nombre noté $f(x)$.
* $f(x)$ est **l'image** de $x$ par la fonction $f$.
* $x$ est un **antécédent** de $f(x)$ par la fonction $f$.

### 2. Fonctions Linéaires et Affines
* **Fonction linéaire :** $f(x) = a \cdot x$
  * Sa représentation graphique est une droite passant par l'origine $(0; 0)$.
  * Elle traduit une situation de proportionnalité ($a$ est le coefficient de proportionnalité).
* **Fonction affine :** $f(x) = a \cdot x + b$
  * Sa représentation graphique est une droite ne passant généralement pas par l'origine.
  * $a$ est le **coefficient directeur** (la pente) : $a = \frac{f(x_2) - f(x_1)}{x_2 - x_1}$.
  * $b$ est **l'ordonnée à l'origine** (la droite coupe l'axe des ordonnées au point $(0; b)$).

### 3. Statistiques & Indicateurs de Position
* **Moyenne pondérée :** $\bar{x} = \frac{\sum (n_i \cdot x_i)}{\sum n_i}$ (somme des valeurs multipliées par leur effectif divisée par l'effectif total).
* **Médiane ($M$) :** Valeur centrale qui partage la série statistique ordonnée en deux groupes de même effectif (au moins 50 % des valeurs sont inférieures ou égales à $M$).
* **Étendue :** Différence entre la valeur maximale et la valeur minimale de la série ($E = x_{\max} - x_{\min}$).

### 4. Probabilités Fondamentales
* La probabilité d'un événement $A$ est un nombre compris entre $0$ et $1$ : $0 \le P(A) \le 1$.
* **Événement certain :** $P(\Omega) = 1$ ; **Événement impossible :** $P(\emptyset) = 0$.
* **Événement contraire ($\bar{A}$) :** $P(\bar{A}) = 1 - P(A)$.
* **Loi d'équiprobabilité :** Si toutes les issues ont la même probabilité d'apparaître :
  $$P(A) = \frac{\text{Nombre d'issues favorables}}{\text{Nombre total d'issues possibles}}$$

---

## PARTIE IV : FORMULAIRE OFFICIEL DES PÉRIMÈTRES, AIRES & VOLUMES

### 1. Figures Géométriques Planes
| Figure | Périmètre ($P$) | Aire ($A$) |
| :--- | :--- | :--- |
| **Carré** de côté $c$ | $P = 4c$ | $A = c^2$ |
| **Rectangle** de longueur $L$ et largeur $l$ | $P = 2(L + l)$ | $A = L \times l$ |
| **Triangle** de base $b$ et hauteur $h$ | Somme des 3 côtés | $A = \frac{b \times h}{2}$ |
| **Parallélogramme** de base $b$ et hauteur $h$ | $P = 2(a + b)$ | $A = b \times h$ |
| **Trapèze** de bases $B$, $b$ et hauteur $h$ | Somme des 4 côtés | $A = \frac{(B + b) \times h}{2}$ |
| **Cercle / Disque** de rayon $R$ | $P = 2 \pi R$ (Périmètre) | $A = \pi R^2$ (Aire) |

### 2. Solides de l'Espace
| Solide | Volume ($V$) | Remarques |
| :--- | :--- | :--- |
| **Cube** d'arête $c$ | $V = c^3$ | $6$ faces carrées |
| **Pavé droit** ($L \times l \times h$) | $V = L \times l \times h$ | Boîte rectangulaire |
| **Prisme droit** d'aire de base $B$ et hauteur $h$ | $V = B \times h$ | Bases polygonales parallèles |
| **Cylindre de révolution** de rayon $R$ et hauteur $h$ | $V = \pi R^2 \times h$ | Aire latérale : $2\pi R \times h$ |
| **Pyramide** d'aire de base $B$ et hauteur $h$ | $V = \frac{1}{3} \times B \times h$ | Sommet unique |
| **Cône de révolution** de rayon $R$ et hauteur $h$ | $V = \frac{1}{3} \pi R^2 \times h$ | Génératrice $g = \sqrt{R^2 + h^2}$ |
| **Boule / Sphère** de rayon $R$ | $V = \frac{4}{3} \pi R^3$ | Aire de la sphère : $A = 4\pi R^2$ |

---

*Document pédagogique de référence libre · Élaboré à partir des ressources éducatives libres de l'Association Sésamath (https://manuel.sesamath.net/) · Diffusé sous licence Creative Commons CC-BY-SA 4.0.*
!!