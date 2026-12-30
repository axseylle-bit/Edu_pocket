# SÉQUENCE 6 : CONTINUITÉ (PROLONGEMENT, BIJECTION, FONCTION RÉCIPROQUE)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Étudier la continuité en un point**, sur un intervalle et réaliser un **prolongement par continuité**.
2. **Déterminer l'image d'un intervalle** par une fonction continue (notamment strictement monotone) et appliquer le **théorème de la bijection (TVI)**.
3. **Définir la fonction réciproque $f^{-1}$** d'une fonction continue strictement monotone et calculer sa **dérivée** $(f^{-1})'(y_0) = \dfrac{1}{f'(f^{-1}(y_0))}$.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{x^{2} - 9}{x - 3}$ définie sur $\mathbb{R} \setminus \{3\}$.
1. Calculer $\lim\limits_{x \to 3} f(x)$.
2. Quelle valeur donner à $g(3)$ pour que la fonction $g$ coïncidant avec $f$ sur $\mathbb{R} \setminus \{3\}$ soit continue sur tout $\mathbb{R}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Continuité et prolongement par continuité
- $f$ est **continue en $a$** si $\lim\limits_{x \to a} f(x) = f(a)$.
- **Prolongement par continuité :** Si $f$ n'est pas définie en $a$ mais admet une limite finie $\ell = \lim\limits_{x \to a} f(x)$, la fonction $\tilde{f}$ définie par $\tilde{f}(x) = f(x)$ pour $x \neq a$ et $\tilde{f}(a) = \ell$ est continue en $a$.
- La composée de deux fonctions continues est continue.

### B. Image d'un intervalle, bijection et fonction réciproque
- L'image d'un intervalle fermé $[a ; b]$ par une fonction continue est un intervalle fermé $[m ; M]$.
- **Théorème de la bijection :** Si $f$ est **continue et strictement monotone** sur un intervalle $I$, alors $f$ réalise une **bijection** de $I$ sur $J = f(I)$ : pour tout $k \in J$, l'équation $f(x) = k$ admet une **unique solution $\alpha \in I$**.
- **Fonction réciproque $f^{-1}$ :** $f^{-1}$ est définie sur $J = f(I)$ à valeurs dans $I$, est continue et a le **même sens de variation** que $f$. Dans un repère orthonormé, $\mathcal{C}_{f^{-1}}$ est symétrique de $\mathcal{C}_f$ par rapport à la droite $y = x$.
- **Dérivée de $f^{-1}$ :** Si $f$ est dérivable en $x_0$ et $f'(x_0) \neq 0$, alors $f^{-1}$ est dérivable en $y_0 = f(x_0)$ et :
  $$(f^{-1})'(y_0) = \dfrac{1}{f'(x_0)} = \dfrac{1}{f'(f^{-1}(y_0))}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Bijection et dérivée de la réciproque
Soit $f(x) = x^{3} + 2x - 1$ définie sur $\mathbb{R}$.
1. Montrer que $f$ réalise une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
2. Calculer $f(1)$ et en déduire $(f^{-1})'(2)$.

**Corrigé :**
1. $f$ est dérivable (donc continue) sur $\mathbb{R}$ et $f'(x) = 3x^{2} + 2 > 0$. Donc $f$ est strictement croissante sur $\mathbb{R}$. De plus, $\lim\limits_{x \to -\infty} f(x) = -\infty$ et $\lim\limits_{x \to +\infty} f(x) = +\infty$. Ainsi $f$ réalise une bijection de $\mathbb{R}$ sur $\mathbb{R}$.
2. $f(1) = 1 + 2 - 1 = 2$, donc $f^{-1}(2) = 1$. Comme $f'(1) = 3(1)^{2} + 2 = 5 \neq 0$ :
   $$(f^{-1})'(2) = \dfrac{1}{f'(1)} = \dfrac{1}{5}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un repère orthonormé, les courbes $\mathcal{C}_f$ et $\mathcal{C}_{f^{-1}}$ sont symétriques par rapport à :  
A. L'axe $(Ox)$  
B. L'axe $(Oy)$  
C. La première bissectrice $y = x$  
D. L'origine $O$  
*Réponse correcte :* C — *Explication :* $(x ; y) \in \mathcal{C}_f \Leftrightarrow (y ; x) \in \mathcal{C}_{f^{-1}}$.

**Question 2 :** Si $f(2) = 5$ et $f'(2) = 4$, alors $(f^{-1})'(5)$ vaut :  
A. $4$  
B. $\dfrac{1}{4}$  
C. $\dfrac{1}{5}$  
D. $-4$  
*Réponse correcte :* B — *Explication :* $(f^{-1})'(5) = \dfrac{1}{f'(2)} = \dfrac{1}{4}$.
