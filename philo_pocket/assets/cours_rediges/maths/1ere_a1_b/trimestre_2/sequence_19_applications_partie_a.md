# SÉQUENCE 19 : APPLICATIONS (PARTIE A : INJECTION, SURJECTION, BIJECTION)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Distinguer application injective, surjective et bijective** à partir de l'équation $f(x) = y$.
2. **Résoudre l'équation $f(x) = a$** pour établir ou infirmer l'injectivité, la surjectivité ou la bijectivité.
3. **Interpréter graphiquement** ces notions avec des droites horizontales $y = a$.

---

## I. Activité préparatoire
On considère l'application $f : \mathbb{R} \to \mathbb{R}$ définie par $f(x) = x^{2}$.
1. Pour $y = 4$, combien de solutions possède l'équation $f(x) = 4$ ?
2. Pour $y = -1$, combien de solutions possède l'équation $f(x) = -1$ ?
3. Que se passe-t-il si l'on restreint $f$ de $[0 ; +\infty[$ vers $[0 ; +\infty[$ ?

---

## II. Cours structuré et Savoirs fondamentaux

Soit $f : E \to F$ une application d'un ensemble de départ $E$ vers un ensemble d'arrivée $F$ :

### 1. Application injective (injection)
$f$ est **injective** si tout élément $y \in F$ admet **au plus un** antécédent dans $E$.  
De façon équivalente :
$$\forall x_1, x_2 \in E,\quad f(x_1) = f(x_2) \implies x_1 = x_2$$
*(Graphiquement : toute droite horizontale $y = a$ coupe la courbe en au plus un point.)*

### 2. Application surjective (surjection)
$f$ est **surjective** si tout élément $y \in F$ admet **au moins un** antécédent dans $E$ :
$$\forall y \in F,\; \exists x \in E \text{ tel que } f(x) = y$$

### 3. Application bijective (bijection)
$f$ est **bijective** si elle est à la fois **injective et surjective**, c'est-à-dire si tout élément $y \in F$ admet **un unique** antécédent $x \in E$ (l'équation $f(x) = y$ admet exactement une solution dans $E$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f : \mathbb{R} \to \mathbb{R}$ définie par $f(x) = 3x - 5$. Montrer que $f$ est bijective.  
**Corrigé :** Soit $y \in \mathbb{R}$. Résolvons $f(x) = y$ :
$3x - 5 = y \iff 3x = y + 5 \iff x = \dfrac{y + 5}{3} \in \mathbb{R}$.  
Pour tout $y \in \mathbb{R}$, l'équation $f(x) = y$ admet une **unique** solution dans $\mathbb{R}$. Donc $f$ est bijective.

**Exercice 2 :** L'application $g : \mathbb{R} \to \mathbb{R}$ définie par $g(x) = x^{2} + 1$ est-elle injective ? Surjective ?  
**Corrigé :**  
- $g(-2) = 5$ et $g(2) = 5$ avec $-2 \neq 2$ : $g$ n'est **pas injective**.  
- L'équation $x^{2} + 1 = 0$ n'a pas de solution dans $\mathbb{R}$ ($0$ n'a pas d'antécédent) : $g$ n'est **pas surjective**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une application $f : E \to F$ est **injective** si tout $y \in F$ admet dans $E$ :  
A. Au moins un antécédent  
B. Au plus un antécédent  
C. Exactement un antécédent  
D. Aucun antécédent  
*Réponse correcte :* B — Deux éléments distincts de $E$ ont toujours des images distinctes.

**Question 2 :** Une application $f : E \to F$ est **surjective** si tout $y \in F$ admet dans $E$ :  
A. Au moins un antécédent  
B. Au plus un antécédent  
C. Exactement deux antécédents  
D. Aucun antécédent  
*Réponse correcte :* A — Tout élément de l'ensemble d'arrivée est atteint au moins une fois.

**Question 3 :** Une application $f : E \to F$ est **bijective** si elle est :  
A. Seulement injective  
B. Seulement surjective  
C. Injective et surjective  
D. Ni injective ni surjective  
*Réponse correcte :* C — Tout $y \in F$ admet un antécédent unique dans $E$.

**Question 4 :** L'application $f : \mathbb{R} \to \mathbb{R}$, $f(x) = -2x + 7$ est :  
A. Injective seulement  
B. Surjective seulement  
C. Bijective  
D. Ni injective ni surjective  
*Réponse correcte :* C — $y = -2x + 7 \iff x = \dfrac{7 - y}{2}$ (unique solution).

**Question 5 :** L'application $f : \mathbb{R} \to [0 ; +\infty[$, $f(x) = x^{2}$ est :  
A. Injective mais pas surjective  
B. Surjective mais pas injective  
C. Bijective  
D. Ni l'un ni l'autre  
*Réponse correcte :* B — Tout $y \ge 0$ a un antécédent ($\sqrt{y}$), mais $(-1)^{2} = 1^{2}$ donc pas injective.

**Question 6 :** L'application $f : [0 ; +\infty[ \to [0 ; +\infty[$, $f(x) = x^{2}$ est :  
A. Bijective  
B. Non injective  
C. Non surjective  
D. Constante  
*Réponse correcte :* A — Pour tout $y \ge 0$, l'unique antécédent positif est $x = \sqrt{y}$.

**Question 7 :** Si $f(1) = 4$ et $f(3) = 4$, alors $f$ est :  
A. Injective  
B. Non injective  
C. Surjective  
D. Bijective  
*Réponse correcte :* B — $4$ possède deux antécédents distincts ($1$ et $3$).

**Question 8 :** Graphiquement, une droite horizontale coupe la courbe d'une bijection de $\mathbb{R}$ sur $\mathbb{R}$ en :  
A. Au moins deux points  
B. Exactement un point  
C. Zéro point  
D. Une infinité de points  
*Réponse correcte :* B — Unicité et existence de l'antécédent.
