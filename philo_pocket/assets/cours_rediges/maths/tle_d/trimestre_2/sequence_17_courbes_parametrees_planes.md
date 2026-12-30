# SÉQUENCE 17 : COURBES PARAMÉTRÉES PLANES (CINÉMATIQUE, TANGENTE, ÉTUDE)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Étudier une courbe paramétrée** $t \mapsto \overrightarrow{OM}(t) = x(t)\vec{i} + y(t)\vec{j}$ (réduction du domaine par périodicité/parité/symétries, tableau de variations conjointes de $x(t)$ et $y(t)$).
2. **Calculer le vecteur dérivé (vitesse) $\overrightarrow{V}(t)$ et le vecteur dérivé second (accélération) $\overrightarrow{A}(t)$**.
3. **Déterminer la tangente** en un point régulier ($\overrightarrow{V}(t_0) \neq \vec{0}$) et tracer la trajectoire.

---

## I. Activité préparatoire
Un mobile se déplace dans le plan selon les équations horaires $x(t) = 2\cos(t)$ et $y(t) = 2\sin(t)$ pour $t \in [0 ; 2\pi]$.
1. Calculer $x(t)^{2} + y(t)^{2}$. Quelle est la nature de la trajectoire ?
2. Calculer les coordonnées du vecteur vitesse $\overrightarrow{V}(t) = x'(t)\vec{i} + y'(t)\vec{j}$ et vérifier que $\overrightarrow{OM}(t) \perp \overrightarrow{V}(t)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Vecteur dérivé, cinématique et tangente
Soit $(C)$ la courbe définie par $t \mapsto M(x(t) ; y(t))$ pour $t \in I$ :
- **Vecteur dérivé (vitesse) :** $\overrightarrow{V}(t) = \dfrac{d\overrightarrow{OM}}{dt} = x'(t)\vec{i} + y'(t)\vec{j}$.
- **Vecteur dérivé second (accélération) :** $\overrightarrow{A}(t) = x''(t)\vec{i} + y''(t)\vec{j}$.
- **Tangente en un point régulier ($\overrightarrow{V}(t_0) \neq \vec{0}$) :** La tangente en $M(t_0)$ est dirigée par $\overrightarrow{V}(t_0)$ :
  - Si $x'(t_0) = 0$ et $y'(t_0) \neq 0$ : **tangente verticale**.
  - Si $y'(t_0) = 0$ et $x'(t_0) \neq 0$ : **tangente horizontale**.
  - Si $x'(t_0) \neq 0$ et $y'(t_0) \neq 0$ : pente (coefficient directeur) égale à $\dfrac{y'(t_0)}{x'(t_0)}$.

### B. Plan d'étude d'une courbe paramétrée
1. **Domaine de définition $D$** et réduction éventuelle (périodicité de $x$ et $y$, parité : si $x(-t) = x(t)$ et $y(-t) = -y(t)$, symétrie par rapport à $(Ox)$).
2. **Dérivées $x'(t)$ et $y'(t)$**, puis **tableau de variations conjointes** (indiquant $x'(t), x(t), y'(t), y(t)$).
3. **Points remarquables et tangentes**, branches infinies éventuelles, puis tracé.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de courbe paramétrée et tangente
On considère la courbe définie sur $\mathbb{R}$ par $\begin{cases} x(t) = t^{2} - 1 \\ y(t) = t^{3} - 3t \end{cases}$.
1. Comparer $M(-t)$ et $M(t)$ pour réduire l'intervalle d'étude à $[0 ; +\infty[$.
2. Calculer $x'(t)$ et $y'(t)$, puis déterminer les tangentes aux points de paramètres $t = 0$ et $t = 1$.

**Corrigé :**
1. $x(-t) = (-t)^{2} - 1 = x(t)$ et $y(-t) = (-t)^{3} - 3(-t) = -y(t)$.
   Donc $M(-t)$ est le symétrique de $M(t)$ par rapport à l'**axe $(Ox)$**. On étudie sur $[0 ; +\infty[$ puis on complète par symétrie axiale par rapport à $(Ox)$.
2. $x'(t) = 2t$ et $y'(t) = 3t^{2} - 3 = 3(t^{2} - 1)$.
   - En $t = 0$ : $M(0) = (-1 ; 0)$, $\overrightarrow{V}(0) = (0 ; -3) \neq \vec{0}$ ($x'(0) = 0$). La tangente en $(-1 ; 0)$ est **verticale** ($x = -1$).
   - En $t = 1$ : $M(1) = (0 ; -2)$, $\overrightarrow{V}(1) = (2 ; 0) \neq \vec{0}$ ($y'(1) = 0$). La tangente en $(0 ; -2)$ est **horizontale** ($y = -2$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si pour tout $t$, $x(-t) = -x(t)$ et $y(-t) = -y(t)$, la courbe est symétrique par rapport à :  
A. L'axe $(Ox)$  
B. L'axe $(Oy)$  
C. L'origine $O(0 ; 0)$  
D. La droite $y = x$  
*Réponse correcte :* C — *Explication :* $M(-t)$ et $M(t)$ ont des coordonnées opposées, donc sont symétriques par rapport à $O$.

**Question 2 :** Si $x'(t_0) = 2$ et $y'(t_0) = -6$, le coefficient directeur de la tangente en $M(t_0)$ vaut :  
A. $-3$  
B. $-\dfrac{1}{3}$  
C. $12$  
D. $-4$  
*Réponse correcte :* A — *Explication :* Pente $= \dfrac{y'(t_0)}{x'(t_0)} = \dfrac{-6}{2} = -3$.
