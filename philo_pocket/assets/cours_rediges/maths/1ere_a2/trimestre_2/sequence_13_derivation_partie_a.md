# SÉQUENCE 13 : DÉRIVATION (PARTIE A : NOMBRE DÉRIVÉ, TANGENTE ET APPROXIMATION AFFINE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le taux d'accroissement** entre $a$ et $a + h$ et déterminer le **nombre dérivé $f'(a)$**.
2. **Écrire l'équation de la tangente** $(T)$ à la courbe $\mathscr{C}_f$ au point d'abscisse $a$.
3. **Utiliser l'approximation affine locale** $f(a + h) \approx f(a) + h f'(a)$.

---

## I. Activité préparatoire
Soit $f(x) = x^{2} + 3$.
1. Calculer $f(2)$ et $\dfrac{f(2 + h) - f(2)}{h}$ pour $h \neq 0$.
2. En faisant tendre $h$ vers $0$, trouver la pente limite de la sécante : c'est le nombre dérivé $f'(2)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Taux d'accroissement et nombre dérivé
Pour $h \neq 0$, le **taux d'accroissement** de $f$ entre $a$ et $a + h$ est :
$$\tau(h) = \dfrac{f(a + h) - f(a)}{h}$$
Si $\lim_{h \to 0} \dfrac{f(a + h) - f(a)}{h}$ est un réel fini, $f$ est **dérivable en $a$** et cette limite est notée **$f'(a)$**.

### 2. Tangente et approximation affine
- **Équation de la tangente** au point $A(a ; f(a))$ :
  $$y = f'(a)(x - a) + f(a)$$
- **Approximation affine** pour $h$ proche de $0$ :
  $$f(a + h) \approx f(a) + h \cdot f'(a)$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f(x) = 3x^{2} - 2x$. Calculer $f'(1)$, déterminer l'équation de la tangente en $1$, puis estimer $f(1{,}01)$.  
**Corrigé :**  
$f(1) = 3 - 2 = 1$.  
$f(1 + h) = 3(1 + h)^{2} - 2(1 + h) = 3(1 + 2h + h^{2}) - 2 - 2h = 1 + 4h + 3h^{2}$.  
$\dfrac{f(1 + h) - f(1)}{h} = \dfrac{4h + 3h^{2}}{h} = 4 + 3h \xrightarrow[h \to 0]{} 4$, donc $f'(1) = 4$.  
Tangente en $1$ : $y = 4(x - 1) + 1 = 4x - 3$.  
Approximation affine : $f(1{,}01) \approx f(1) + 0{,}01 \times f'(1) = 1 + 0{,}01 \times 4 = 1{,}04$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le nombre dérivé $f'(a)$ est la limite quand $h \to 0$ de :  
A. $f(a + h) - f(a)$  
B. $\dfrac{f(a + h) - f(a)}{h}$  
C. $\dfrac{f(a) + h}{h}$  
D. $h f(a)$  
*Réponse correcte :* B — Limite du taux d'accroissement.

**Question 2 :** L'équation de la tangente à $\mathscr{C}_f$ en $a$ est :  
A. $y = f'(a)(x - a) + f(a)$  
B. $y = f(a)(x - a) + f'(a)$  
C. $y = f'(a)x - f(a)$  
D. $y = ax + f(a)$  
*Réponse correcte :* A — Pente $f'(a)$ et point $(a ; f(a))$.

**Question 3 :** Si $f(3) = 2$ et $f'(3) = -1$, la tangente en $3$ a pour équation :  
A. $y = -x + 5$  
B. $y = -x + 2$  
C. $y = 2x - 1$  
D. $y = -x - 1$  
*Réponse correcte :* A — $y = -1(x - 3) + 2 = -x + 5$.

**Question 4 :** Avec $f(3) = 2$ et $f'(3) = -1$, l'approximation affine de $f(3{,}02)$ est :  
A. $2{,}02$  
B. $1{,}98$  
C. $2{,}00$  
D. $1{,}96$  
*Réponse correcte :* B — $f(3) + 0{,}02 \times (-1) = 2 - 0{,}02 = 1{,}98$.

**Question 5 :** Pour $f(x) = x^{2}$, que vaut $f'(4)$ ?  
A. $4$  
B. $8$  
C. $16$  
D. $2$  
*Réponse correcte :* B — $\dfrac{(4 + h)^{2} - 16}{h} = 8 + h \to 8$.

**Question 6 :** Si la tangente en $a$ est horizontale, alors :  
A. $f'(a) = 0$  
B. $f(a) = 0$  
C. $f'(a) = 1$  
D. $a = 0$  
*Réponse correcte :* A — Coefficient directeur nul.

**Question 7 :** La tangente en $A(0 ; 1)$ passe par $B(2 ; 5)$. Que vaut $f'(0)$ ?  
A. $1$  
B. $2$  
C. $4$  
D. $5$  
*Réponse correcte :* B — $\dfrac{5 - 1}{2 - 0} = \dfrac{4}{2} = 2$.

**Question 8 :** Si $f(x) = 4x - 7$, que vaut $f'(10)$ ?  
A. $33$  
B. $4$  
C. $-7$  
D. $0$  
*Réponse correcte :* B — Le taux d'accroissement d'une fonction affine vaut toujours $a = 4$.
