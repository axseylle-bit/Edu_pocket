# SÉQUENCE 13 : DÉRIVÉES (PARTIE A : NOMBRE DÉRIVÉ ET TANGENTE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le taux d'accroissement** d'une fonction entre $a$ et $a + h$.
2. **Définir et calculer le nombre dérivé** $f'(a)$ comme limite du taux d'accroissement.
3. **Déterminer l'équation réduite de la tangente** à une courbe en un point d'abscisse $a$.

---

## I. Activité préparatoire
Un mobile se déplace sur un axe selon la loi horaire $d(t) = 5t^{2}$ (distance en mètres, temps $t$ en secondes).
1. Calculer la vitesse moyenne du mobile entre $t = 2\text{ s}$ et $t = 2 + h\text{ s}$ pour $h = 1$, $h = 0{,}1$, $h = 0{,}01$.
2. Simplifier le quotient $\dfrac{d(2 + h) - d(2)}{h}$ pour $h \neq 0$, puis trouver sa limite quand $h \to 0$. Que représente ce nombre ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Taux d'accroissement et nombre dérivé
Soit $f$ une fonction définie sur un intervalle ouvert $I$ contenant $a$.  
Pour $h \neq 0$ tel que $a + h \in I$, le **taux d'accroissement** de $f$ entre $a$ et $a + h$ est :
$$\tau(h) = \dfrac{f(a + h) - f(a)}{h}$$
On dit que $f$ est **dérivable en $a$** si $\lim_{h \to 0} \dfrac{f(a + h) - f(a)}{h}$ existe et est un nombre réel fini.  
Cette limite est appelée **nombre dérivé de $f$ en $a$** et se note $f'(a)$ :
$$f'(a) = \lim_{h \to 0} \dfrac{f(a + h) - f(a)}{h} = \lim_{x \to a} \dfrac{f(x) - f(a)}{x - a}$$

### 2. Interprétation géométrique et tangente
Si $f$ est dérivable en $a$, alors sa courbe représentative $\mathscr{C}_f$ admet au point $A(a ; f(a))$ une **tangente** $(T)$ dont le **coefficient directeur** est $f'(a)$.  
L'équation réduite de la tangente $(T)$ en $a$ est :
$$y = f'(a)(x - a) + f(a)$$
- Si $f'(a) = 0$, la tangente est **horizontale** ($y = f(a)$).
- Si le taux d'accroissement tend vers $\pm\infty$, $f$ n'est pas dérivable en $a$ et la courbe admet une tangente verticale.

### 3. Dérivabilité et continuité
**Propriété :** Toute fonction dérivable en $a$ est continue en $a$. *(La réciproque est fausse : par exemple $x \mapsto |x|$ est continue en $0$ mais non dérivable en $0$.)*

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f(x) = x^{2} - 3x + 1$. Calculer $f'(2)$ à l'aide de la définition, puis donner l'équation de la tangente à $\mathscr{C}_f$ au point d'abscisse $2$.  
**Corrigé :**  
$f(2) = 4 - 6 + 1 = -1$.  
$f(2 + h) = (2 + h)^{2} - 3(2 + h) + 1 = 4 + 4h + h^{2} - 6 - 3h + 1 = h^{2} + h - 1$.  
Pour $h \neq 0$ : $\dfrac{f(2 + h) - f(2)}{h} = \dfrac{h^{2} + h - 1 - (-1)}{h} = \dfrac{h^{2} + h}{h} = h + 1$.  
Lorsque $h \to 0$, $h + 1 \to 1$, donc $f'(2) = 1$.  
Équation de la tangente en $2$ : $y = f'(2)(x - 2) + f(2) = 1(x - 2) - 1 = x - 3$.

**Exercice 2 :** Étudier la dérivabilité de $g(x) = \sqrt{x}$ en $0$.  
**Corrigé :** Pour $h > 0$, $\dfrac{g(0 + h) - g(0)}{h} = \dfrac{\sqrt{h}}{h} = \dfrac{1}{\sqrt{h}} \xrightarrow[h \to 0^{+}]{} +\infty$.  
Donc $g$ n'est pas dérivable en $0$ ($\mathscr{C}_g$ admet une tangente verticale en $0$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le taux d'accroissement de $f$ entre $a$ et $a + h$ ($h \neq 0$) est :  
A. $\dfrac{f(a + h) + f(a)}{h}$  
B. $\dfrac{f(a + h) - f(a)}{h}$  
C. $\dfrac{h}{f(a + h) - f(a)}$  
D. $f(a + h) - f(a)$  
*Réponse correcte :* B — C'est la définition du taux d'accroissement.

**Question 2 :** Graphiquement, $f'(a)$ représente :  
A. L'ordonnée à l'origine de la tangente  
B. L'abscisse du point d'intersection avec l'axe $(Ox)$  
C. Le coefficient directeur de la tangente en $A(a ; f(a))$  
D. L'aire sous la courbe  
*Réponse correcte :* C — Le nombre dérivé est la pente de la tangente.

**Question 3 :** Si $f(1) = 4$ et $f'(1) = -2$, l'équation de la tangente en $1$ est :  
A. $y = -2x + 6$  
B. $y = -2x + 4$  
C. $y = 4x - 2$  
D. $y = -2x + 2$  
*Réponse correcte :* A — $y = -2(x - 1) + 4 = -2x + 6$.

**Question 4 :** Pour $f(x) = x^{2}$, le nombre dérivé $f'(3)$ vaut :  
A. $3$  
B. $9$  
C. $6$  
D. $2$  
*Réponse correcte :* C — $\dfrac{(3+h)^{2} - 9}{h} = 6 + h \to 6$.

**Question 5 :** Si la tangente à $\mathscr{C}_f$ en $a$ est parallèle à l'axe des abscisses, alors :  
A. $f(a) = 0$  
B. $f'(a) = 0$  
C. $f'(a) = 1$  
D. $f$ n'est pas dérivable en $a$  
*Réponse correcte :* B — Une droite horizontale a un coefficient directeur nul.

**Question 6 :** La fonction $f(x) = |x|$ en $0$ est :  
A. Dérivable et continue  
B. Continue mais non dérivable  
C. Dérivable mais non continue  
D. Ni continue ni dérivable  
*Réponse correcte :* B — Dérivée à droite $= 1$, dérivée à gauche $= -1$.

**Question 7 :** Si $f$ est dérivable en $a$, alors $f$ est nécessairement :  
A. Croissante en $a$  
B. Positive en $a$  
C. Continue en $a$  
D. Paire  
*Réponse correcte :* C — La dérivabilité implique la continuité.

**Question 8 :** La tangente à $\mathscr{C}_f$ en $A(0 ; 3)$ passe par $B(2 ; 7)$. Que vaut $f'(0)$ ?  
A. $2$  
B. $3$  
C. $4$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* A — Coefficient directeur de $(AB)$ : $\dfrac{7 - 3}{2 - 0} = 2$.
