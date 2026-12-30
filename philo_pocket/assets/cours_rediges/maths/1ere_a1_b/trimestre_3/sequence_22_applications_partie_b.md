# SÉQUENCE 22 : APPLICATIONS (PARTIE B : RÉCIPROQUE, COMPOSITION, RESTRICTION)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Déterminer l'application réciproque $f^{-1}$** d'une bijection et construire sa courbe par symétrie par rapport à $y = x$.
2. **Composer deux applications** $g \circ f$ et lire graphiquement l'image directe ou l'image réciproque d'un intervalle.
3. **Définir et utiliser la restriction** d'une application pour obtenir une bijection.

---

## I. Activité préparatoire
Soit $f : [0 ; +\infty[ \to [0 ; +\infty[$ définie par $f(x) = x^{2}$.
1. Pour tout $y \ge 0$, exprimer l'unique antécédent $x \ge 0$ tel que $f(x) = y$.
2. Comment appelle-t-on la fonction $y \mapsto \sqrt{y}$ par rapport à $f$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Application réciproque d'une bijection
Si $f : E \to F$ est **bijective**, tout $y \in F$ admet un unique antécédent $x \in E$. On définit l'**application réciproque**, notée $f^{-1} : F \to E$, par :
$$y = f(x) \iff x = f^{-1}(y)$$
- **Propriété graphique :** Dans un repère orthonormé, les courbes de $f$ et $f^{-1}$ sont **symétriques par rapport à la première bissectrice** d'équation $y = x$.

### 2. Composition et restriction d'applications
- **Composition :** Si $f : E \to F$ et $g : F \to G$, la composée $g \circ f : E \to G$ est définie par $(g \circ f)(x) = g(f(x))$. En particulier, $(f^{-1} \circ f)(x) = x$.
- **Restriction :** La restriction de $f : E \to F$ à une partie $A \subset E$, notée $f|_A$, est l'application de $A$ vers $F$ vérifiant $\forall x \in A,\; f|_A(x) = f(x)$.

### 3. Image directe et image réciproque (lecture graphique)
- **Image directe $f(I)$ :** ensemble des ordonnées $f(x)$ lorsque $x$ parcourt $I$.
- **Image réciproque $f^{-1}(J)$ :** ensemble des abscisses $x$ dont l'image $f(x)$ appartient à $J$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f : \mathbb{R} \setminus \{1\} \to \mathbb{R} \setminus \{2\}$ définie par $f(x) = \dfrac{2x + 1}{x - 1}$. Déterminer $f^{-1}(y)$.  
**Corrigé :** Résolvons $y = \dfrac{2x + 1}{x - 1}$ :
$y(x - 1) = 2x + 1 \iff xy - y = 2x + 1 \iff x(y - 2) = y + 1 \iff x = \dfrac{y + 1}{y - 2}$.  
Donc $f^{-1}(y) = \dfrac{y + 1}{y - 2}$ (ou $f^{-1}(x) = \dfrac{x + 1}{x - 2}$).

**Exercice 2 :** Avec $f(x) = 3x - 1$ et $g(x) = x^{2}$, calculer $(g \circ f)(2)$ et $(f \circ g)(2)$.  
**Corrigé :** $(g \circ f)(2) = g(f(2)) = g(5) = 25$. $(f \circ g)(2) = f(g(2)) = f(4) = 11$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une application $f : E \to F$ admet une application réciproque $f^{-1}$ si et seulement si :  
A. $f$ est croissante  
B. $f$ est bijective  
C. $f$ est paire  
D. $f$ est positive  
*Réponse correcte :* B — La bijectivité garantit l'existence et l'unicité de l'antécédent.

**Question 2 :** Dans un repère orthonormé, $\mathscr{C}_f$ et $\mathscr{C}_{f^{-1}}$ sont symétriques par rapport à :  
A. L'axe $(Ox)$  
B. L'axe $(Oy)$  
C. La droite d'équation $y = x$  
D. L'origine $O$  
*Réponse correcte :* C — Échanger $x$ et $y$ revient à effectuer la symétrie par rapport à $y = x$.

**Question 3 :** Si $f(3) = 7$ pour une bijection $f$, alors $f^{-1}(7)$ vaut :  
A. $\dfrac{1}{7}$  
B. $3$  
C. $-3$  
D. $\dfrac{3}{7}$  
*Réponse correcte :* B — $f(3) = 7 \iff f^{-1}(7) = 3$.

**Question 4 :** La réciproque de $f(x) = 2x + 4$ sur $\mathbb{R}$ est :  
A. $f^{-1}(x) = \dfrac{x - 4}{2}$  
B. $f^{-1}(x) = \dfrac{1}{2x + 4}$  
C. $f^{-1}(x) = 2x - 4$  
D. $f^{-1}(x) = \dfrac{x + 4}{2}$  
*Réponse correcte :* A — $y = 2x + 4 \iff x = \dfrac{y - 4}{2}$.

**Question 5 :** Pour $f(x) = x^{2}$, l'image directe de l'intervalle $[-2 ; 3]$ est :  
A. $[4 ; 9]$  
B. $[0 ; 9]$  
C. $[0 ; 4]$  
D. $[-4 ; 9]$  
*Réponse correcte :* B — Sur $[-2 ; 3]$, le minimum de $x^{2}$ est $0$ (en $0$) et le maximum est $9$ (en $3$).

**Question 6 :** Si $f(x) = x + 1$ et $g(x) = 2x$, alors $(g \circ f)(x)$ vaut :  
A. $2x + 1$  
B. $2x + 2$  
C. $x + 2$  
D. $2x^{2} + 2x$  
*Réponse correcte :* B — $g(f(x)) = 2(x + 1) = 2x + 2$.

**Question 7 :** Que vaut $(f^{-1} \circ f)(5)$ ?  
A. $0$  
B. $1$  
C. $5$  
D. $\dfrac{1}{5}$  
*Réponse correcte :* C — $f^{-1}(f(x)) = x$.

**Question 8 :** Pour rendre bijective $f(x) = x^{2}$ vers $[0 ; +\infty[$, on peut prendre sa restriction à :  
A. $\mathbb{R}$  
B. $[-1 ; 1]$  
C. $[0 ; +\infty[$  
D. $\mathbb{R}^{*}$  
*Réponse correcte :* C — Sur $[0 ; +\infty[$, $x \mapsto x^{2}$ est strictement croissante et bijective sur $[0 ; +\infty[$.
