# SÉQUENCE 11 : DÉRIVATION (PARTIE A : NOMBRE DÉRIVÉ, TANGENTE ET APPROXIMATION AFFINE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le taux d'accroissement** d'une fonction entre $a$ et $a + h$ et en déduire le **nombre dérivé $f'(a)$**.
2. **Déterminer l'équation de la tangente** à la courbe $\mathscr{C}_f$ au point d'abscisse $a$.
3. **Utiliser l'approximation affine** locale de $f(a + h)$ pour $h$ proche de $0$.

---

## I. Activité préparatoire
En économie, le coût total de production (en milliers de FCFA) de $x$ unités est donné par $C(x) = x^{2} + 10$.
1. Calculer le taux d'accroissement moyen $\dfrac{C(5 + h) - C(5)}{h}$ pour $h \neq 0$.
2. Quelle est sa limite lorsque $h \to 0$ ? *(En économie, ce nombre est le coût marginal pour $5$ unités.)*

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Taux d'accroissement et nombre dérivé
Soit $f$ définie sur un intervalle ouvert contenant $a$. Pour $h \neq 0$, le **taux d'accroissement** entre $a$ et $a + h$ est :
$$\tau(h) = \dfrac{f(a + h) - f(a)}{h}$$
Si $\lim_{h \to 0} \dfrac{f(a + h) - f(a)}{h}$ existe et est un nombre réel fini, on dit que $f$ est **dérivable en $a$** et on note cette limite **$f'(a)$** (nombre dérivé de $f$ en $a$).

### 2. Tangente à la courbe
Si $f$ est dérivable en $a$, sa courbe $\mathscr{C}_f$ admet au point $A(a ; f(a))$ une **tangente** $(T)$ de coefficient directeur $f'(a)$, dont l'équation réduite est :
$$y = f'(a)(x - a) + f(a)$$

### 3. Approximation affine locale
Pour $h$ proche de $0$, la courbe $\mathscr{C}_f$ est très proche de sa tangente en $a$. On obtient l'**approximation affine** de $f$ au voisinage de $a$ :
$$f(a + h) \approx f(a) + h \cdot f'(a)$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f(x) = 2x^{2} - 1$. Calculer $f'(3)$ par la définition, écrire l'équation de la tangente en $3$, puis estimer $f(3{,}02)$.  
**Corrigé :**  
$f(3) = 2(9) - 1 = 17$.  
$f(3 + h) = 2(3 + h)^{2} - 1 = 2(9 + 6h + h^{2}) - 1 = 17 + 12h + 2h^{2}$.  
$\dfrac{f(3 + h) - f(3)}{h} = \dfrac{12h + 2h^{2}}{h} = 12 + 2h \xrightarrow[h \to 0]{} 12$. Donc $f'(3) = 12$.  
Tangente en $3$ : $y = 12(x - 3) + 17 = 12x - 19$.  
Approximation affine pour $h = 0{,}02$ : $f(3{,}02) \approx f(3) + 0{,}02 \times f'(3) = 17 + 0{,}02 \times 12 = 17{,}24$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le nombre dérivé $f'(a)$ est la limite quand $h \to 0$ de :  
A. $f(a + h) - f(a)$  
B. $\dfrac{f(a + h) - f(a)}{h}$  
C. $\dfrac{h}{f(a + h) - f(a)}$  
D. $\dfrac{f(a) + f(h)}{2}$  
*Réponse correcte :* B — Limite du taux d'accroissement.

**Question 2 :** L'équation de la tangente à $\mathscr{C}_f$ au point d'abscisse $a$ est :  
A. $y = f(a)(x - a) + f'(a)$  
B. $y = f'(a)(x - a) + f(a)$  
C. $y = f'(a)x + f(a)$  
D. $y = ax + f'(a)$  
*Réponse correcte :* B — Coefficient directeur $f'(a)$ et passage par $(a ; f(a))$.

**Question 3 :** Si $f(2) = 5$ et $f'(2) = 3$, l'équation de la tangente en $2$ est :  
A. $y = 3x - 1$  
B. $y = 3x + 5$  
C. $y = 5x + 3$  
D. $y = 3x + 1$  
*Réponse correcte :* A — $y = 3(x - 2) + 5 = 3x - 1$.

**Question 4 :** Avec $f(2) = 5$ et $f'(2) = 3$, l'approximation affine de $f(2{,}01)$ est :  
A. $5{,}01$  
B. $5{,}03$  
C. $5{,}30$  
D. $8{,}01$  
*Réponse correcte :* B — $f(2) + 0{,}01 \times f'(2) = 5 + 0{,}01 \times 3 = 5{,}03$.

**Question 5 :** Pour $f(x) = x^{2}$, que vaut $f'(5)$ ?  
A. $5$  
B. $25$  
C. $10$  
D. $2$  
*Réponse correcte :* C — $\dfrac{(5 + h)^{2} - 25}{h} = 10 + h \to 10$.

**Question 6 :** Si la tangente en $a$ est horizontale, alors :  
A. $f(a) = 0$  
B. $f'(a) = 0$  
C. $f'(a) = 1$  
D. $a = 0$  
*Réponse correcte :* B — Une droite horizontale a une pente nulle.

**Question 7 :** Le coefficient directeur de la tangente en $A(1 ; 4)$ qui passe par $B(3 ; 10)$ vaut :  
A. $2$  
B. $3$  
C. $6$  
D. $4$  
*Réponse correcte :* B — $f'(1) = \dfrac{10 - 4}{3 - 1} = \dfrac{6}{2} = 3$.

**Question 8 :** En économie, si $C(x)$ est le coût total, le nombre dérivé $C'(x)$ représente :  
A. Le coût fixe  
B. Le coût moyen  
C. Le coût marginal  
D. Le bénéfice  
*Réponse correcte :* C — Le coût marginal mesure la variation instantanée du coût total.
