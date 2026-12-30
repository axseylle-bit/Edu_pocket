# SÉQUENCE 15 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE C : FONCTIONS ASSOCIÉES, PARITÉ, PÉRIODICITÉ)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Étudier la parité et la périodicité** d'une fonction afin de réduire son domaine d'étude.
2. **Déterminer les éléments de symétrie** d'une courbe (axe de symétrie $x = a$, centre de symétrie $\Omega(a ; b)$).
3. **Construire la courbe d'une fonction associée** ($f(x + a)$, $f(x) + b$, $-f(x)$, $f(-x)$, $|f(x)|$) à partir de celle de $f$.

---

## I. Activité préparatoire
On donne la courbe $\mathscr{C}_f$ de la fonction carré $f(x) = x^{2}$.
1. Comparer $f(-x)$ et $f(x)$ pour tout réel $x$. Quelle symétrie observe-t-on sur $\mathscr{C}_f$ ?
2. Comment obtient-on la courbe de $g(x) = (x - 2)^{2} + 3$ à partir de $\mathscr{C}_f$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Parité et périodicité
- **Domaine symétrique :** $D_f$ est symétrique par rapport à $0$ si $\forall x \in D_f,\; -x \in D_f$.
- **Fonction paire :** $D_f$ symétrique par rapport à $0$ et $\forall x \in D_f,\; f(-x) = f(x)$. Sa courbe est symétrique par rapport à l'axe des ordonnées $(Oy)$.
- **Fonction impaire :** $D_f$ symétrique par rapport à $0$ et $\forall x \in D_f,\; f(-x) = -f(x)$. Sa courbe est symétrique par rapport à l'origine $O$.
- **Fonction périodique :** $f$ est périodique de période $T > 0$ si $\forall x \in D_f,\; x + T \in D_f$ et $f(x + T) = f(x)$.

### 2. Axes et centres de symétrie
- **Axe de symétrie :** La droite d'équation $x = a$ est axe de symétrie de $\mathscr{C}_f$ si et seulement si $\forall h$ tel que $a + h \in D_f$, on a $a - h \in D_f$ et :
  $$f(a + h) = f(a - h)$$
- **Centre de symétrie :** Le point $\Omega(a ; b)$ est centre de symétrie de $\mathscr{C}_f$ si et seulement si $\forall h$ tel que $a + h \in D_f$, on a $a - h \in D_f$ et :
  $$f(a + h) + f(a - h) = 2b$$

### 3. Courbes des fonctions associées
À partir de $\mathscr{C}_f$ dans un repère orthogonal $(O ; \vec{i}, \vec{j})$ :
- $g(x) = f(x - a) + b$ : translation de vecteur $\vec{u}(a ; b)$.
- $g(x) = -f(x)$ : symétrie par rapport à l'axe des abscisses $(Ox)$.
- $g(x) = f(-x)$ : symétrie par rapport à l'axe des ordonnées $(Oy)$.
- $g(x) = |f(x)|$ : on garde $\mathscr{C}_f$ là où $f(x) \ge 0$, et on prend le symétrique par rapport à $(Ox)$ là où $f(x) < 0$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Montrer que la courbe de $f(x) = \dfrac{2x - 1}{x - 1}$ admet le point $\Omega(1 ; 2)$ pour centre de symétrie.  
**Corrigé :**  
$D_f = \mathbb{R} \setminus \{1\}$. Pour tout $h \neq 0$, $1 + h \in D_f$ et $1 - h \in D_f$.  
$$f(1 + h) = \dfrac{2(1 + h) - 1}{h} = \dfrac{2h + 1}{h} = 2 + \dfrac{1}{h}$$
$$f(1 - h) = \dfrac{2(1 - h) - 1}{-h} = \dfrac{1 - 2h}{-h} = 2 - \dfrac{1}{h}$$
Ainsi, $f(1 + h) + f(1 - h) = 4 = 2 \times 2$. Donc $\Omega(1 ; 2)$ est centre de symétrie de $\mathscr{C}_f$.

**Exercice 2 :** Étudier la parité de $g(x) = \dfrac{x^{3}}{x^{2} + 1}$.  
**Corrigé :** $D_g = \mathbb{R}$, qui est symétrique par rapport à $0$.  
$g(-x) = \dfrac{(-x)^{3}}{(-x)^{2} + 1} = \dfrac{-x^{3}}{x^{2} + 1} = -g(x)$. Donc $g$ est impaire.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La courbe d'une fonction paire est symétrique par rapport à :  
A. L'axe des abscisses $(Ox)$  
B. L'axe des ordonnées $(Oy)$  
C. L'origine $O$  
D. La droite $y = x$  
*Réponse correcte :* B — Car $M(x ; f(x))$ et $M'(-x ; f(x))$ sont symétriques par rapport à $(Oy)$.

**Question 2 :** Laquelle de ces fonctions est impaire sur $\mathbb{R}$ ?  
A. $f(x) = x^{2} + 1$  
B. $f(x) = \cos x$  
C. $f(x) = x^{3} - 2x$  
D. $f(x) = |x|$  
*Réponse correcte :* C — $(-x)^{3} - 2(-x) = -(x^{3} - 2x)$.

**Question 3 :** La courbe de $g(x) = f(x - 3) + 2$ s'obtient à partir de $\mathscr{C}_f$ par translation de vecteur :  
A. $\vec{u}(-3 ; 2)$  
B. $\vec{u}(3 ; 2)$  
C. $\vec{u}(3 ; -2)$  
D. $\vec{u}(-3 ; -2)$  
*Réponse correcte :* B — $f(x - a) + b$ correspond au vecteur $(a ; b)$.

**Question 4 :** La droite $x = 2$ est axe de symétrie de $\mathscr{C}_f$ si pour tout $h$ admissible :  
A. $f(2 + h) + f(2 - h) = 0$  
B. $f(2 + h) = f(2 - h)$  
C. $f(2 - h) = -f(2 + h)$  
D. $f(x + 2) = f(x)$  
*Réponse correcte :* B — Deux points d'abscisses $a - h$ et $a + h$ ont même ordonnée.

**Question 5 :** Le point $\Omega(1 ; -3)$ est centre de symétrie de $\mathscr{C}_f$ si :  
A. $f(1 + h) + f(1 - h) = -6$  
B. $f(1 + h) + f(1 - h) = -3$  
C. $f(1 + h) = f(1 - h)$  
D. $f(-3 + h) + f(-3 - h) = 2$  
*Réponse correcte :* A — $f(a + h) + f(a - h) = 2b = 2(-3) = -6$.

**Question 6 :** La courbe de $g(x) = -f(x)$ s'obtient à partir de $\mathscr{C}_f$ par :  
A. Symétrie par rapport à $(Oy)$  
B. Symétrie par rapport à $(Ox)$  
C. Symétrie par rapport à $O$  
D. Translation de vecteur $-\vec{j}$  
*Réponse correcte :* B — Les ordonnées changent de signe.

**Question 7 :** La fonction $f(x) = \cos(2x)$ est périodique de période :  
A. $2\pi$  
B. $\pi$  
C. $\dfrac{\pi}{2}$  
D. $4\pi$  
*Réponse correcte :* B — $\cos(2(x + \pi)) = \cos(2x + 2\pi) = \cos(2x)$.

**Question 8 :** La fonction $f(x) = x^{2} + x$ est :  
A. Paire  
B. Impaire  
C. Ni paire ni impaire  
D. Périodique  
*Réponse correcte :* C — $f(1) = 2$ et $f(-1) = 0$, donc $f(-1) \neq f(1)$ et $f(-1) \neq -f(1)$.
