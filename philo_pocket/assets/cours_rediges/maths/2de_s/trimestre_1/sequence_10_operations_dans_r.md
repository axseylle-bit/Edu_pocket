# SÉQUENCE 10 : OPÉRATIONS DANS $\mathbb{R}$

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 (Semaine 9 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer avec rigueur** sur les quotients, les puissances entières relatives et les radicaux dans $\mathbb{R}$.
2. **Rendre rationnel le dénominateur** d'un quotient en utilisant la quantité conjuguée.
3. **Comparer deux réels** (différence, carrés, inverses) et **encadrer** une somme, une différence, un produit ou un quotient.

---

## I. Activité préparatoire
On donne $a = \sqrt{5} - 2$ et $b = \sqrt{5} + 2$.
1. Calculer le produit $a \times b$.
2. En déduire une écriture sans radical au dénominateur de $\dfrac{1}{\sqrt{5} - 2}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Règles de calcul sur les puissances et les racines carrées
- Pour tous réels non nuls $a, b$ et tous entiers relatifs $m, n$ :
  $$a^{m} \times a^{n} = a^{m+n}, \qquad \dfrac{a^{m}}{a^{n}} = a^{m-n}, \qquad (a^{m})^{n} = a^{mn}, \qquad a^{-n} = \dfrac{1}{a^{n}}$$
- Pour tous réels $a \ge 0$ et $b > 0$ :
  $$\sqrt{ab} = \sqrt{a}\sqrt{b}, \qquad \sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}, \qquad \sqrt{a^{2}} = |a|$$
  *Attention :* Pour $x \in \mathbb{R}$, $\sqrt{x^{2}} = |x|$ (et non $x$ si $x < 0$).

### B. Ordre et opérations dans $\mathbb{R}$
- **Addition :** Si $a \le b$, alors pour tout $c \in \mathbb{R}$, $a + c \le b + c$.
- **Multiplication :**
  - Si $a \le b$ et $c > 0$, alors $ac \le bc$ (le sens est conservé).
  - Si $a \le b$ et $c < 0$, alors $ac \ge bc$ (le sens est **inversé**).
- **Passage à l'inverse :** Pour $a$ et $b$ de **même signe** et non nuls : $a \le b \Leftrightarrow \dfrac{1}{a} \ge \dfrac{1}{b}$.
- **Passage au carré :** Pour $a \ge 0$ et $b \ge 0$ : $a \le b \Leftrightarrow a^{2} \le b^{2}$.

### C. Encadrements
Soient $a \le x \le b$ et $c \le y \le d$ :
- **Somme :** $a + c \le x + y \le b + d$.
- **Différence ($x - y = x + (-y)$) :** On encadre d'abord $-d \le -y \le -c$, puis on additionne : $a - d \le x - y \le b - c$ *(ne jamais soustraire membre à membre !)*.
- **Produit (si $a, b, c, d \ge 0$) :** $ac \le xy \le bd$.
- **Quotient (si $a, b \ge 0$ et $c, d > 0$) :** $\dfrac{a}{d} \le \dfrac{x}{y} \le \dfrac{b}{c}$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Puissances et radicaux
1. Simplifier $A = \dfrac{2^{5} \times 3^{-2} \times 6^{3}}{2^{4} \times 3^{2}}$.
2. Écrire sans radical au dénominateur : $B = \dfrac{3}{\sqrt{7} - 2}$ et $C = \dfrac{\sqrt{3} + 1}{\sqrt{3} - 1}$.

### Exercice 2 : Encadrements
Sachant que $2{,}1 \le x \le 2{,}2$ et $-3{,}5 \le y \le -3{,}4$, encadrer :
1. $x + y$
2. $x - y$
3. $xy$ (en passant par $-y > 0$)
4. $\dfrac{x}{y}$

---

## Corrigés détaillés

### Exercice 1
1. $6^{3} = 2^{3} \times 3^{3}$, donc $A = \dfrac{2^{8} \times 3^{1}}{2^{4} \times 3^{2}} = 2^{4} \times 3^{-1} = \dfrac{16}{3}$.
2. $B = \dfrac{3(\sqrt{7} + 2)}{(\sqrt{7} - 2)(\sqrt{7} + 2)} = \dfrac{3(\sqrt{7} + 2)}{7 - 4} = \sqrt{7} + 2$.  
   $C = \dfrac{(\sqrt{3} + 1)^{2}}{3 - 1} = \dfrac{3 + 2\sqrt{3} + 1}{2} = 2 + \sqrt{3}$.

### Exercice 2
1. $2{,}1 - 3{,}5 \le x + y \le 2{,}2 - 3{,}4 \Rightarrow -1{,}4 \le x + y \le -1{,}2$.
2. $3{,}4 \le -y \le 3{,}5 \Rightarrow 5{,}5 \le x - y \le 5{,}7$.
3. $2{,}1 \times 3{,}4 \le x(-y) \le 2{,}2 \times 3{,}5 \Rightarrow 7{,}14 \le -xy \le 7{,}70 \Rightarrow -7{,}70 \le xy \le -7{,}14$.
4. $\dfrac{2{,}1}{3{,}5} \le \dfrac{x}{-y} \le \dfrac{2{,}2}{3{,}4} \Rightarrow 0{,}6 \le -\dfrac{x}{y} \le \dfrac{11}{17} \Rightarrow -\dfrac{11}{17} \le \dfrac{x}{y} \le -0{,}6$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout réel $x < 0$, $\sqrt{x^{2}}$ vaut :  
A. $x$  
B. $-x$  
C. $x^{2}$  
D. N'existe pas  
*Réponse correcte :* B — $\sqrt{x^{2}} = |x| = -x$ lorsque $x < 0$.

**Question 2 :** Si $1 \le x \le 2$ et $3 \le y \le 5$, un encadrement de $x - y$ est :  
A. $-2 \le x - y \le -3$  
B. $-4 \le x - y \le -1$  
C. $-2 \le x - y \le 3$  
D. $4 \le x - y \le 7$  
*Réponse correcte :* B — $1 - 5 \le x - y \le 2 - 3$.

**Question 3 :** Que vaut $\dfrac{1}{\sqrt{3} - \sqrt{2}}$ ?  
A. $\sqrt{3} - \sqrt{2}$  
B. $\sqrt{3} + \sqrt{2}$  
C. $\dfrac{\sqrt{3} + \sqrt{2}}{5}$  
D. $1$  
*Réponse correcte :* B — En multipliant par $\sqrt{3} + \sqrt{2}$, le dénominateur vaut $3 - 2 = 1$.

**Question 4 :** Si $-5 \le a \le -2$, alors :  
A. $4 \le a^{2} \le 25$  
B. $25 \le a^{2} \le 4$  
C. $-25 \le a^{2} \le -4$  
D. $0 \le a^{2} \le 25$  
*Réponse correcte :* A — Sur $\mathbb{R}_{-}$, la fonction carré est décroissante.

**Question 5 :** Que vaut $(10^{-3})^{2} \times 10^{8}$ ?  
A. $10^{2}$  
B. $10^{3}$  
C. $10^{14}$  
D. $10^{-2}$  
*Réponse correcte :* A — $10^{-6} \times 10^{8} = 10^{2}$.

**Question 6 :** Si $0 < a < b$, alors :  
A. $\dfrac{1}{a} < \dfrac{1}{b}$  
B. $\dfrac{1}{a} > \dfrac{1}{b}$  
C. $a^{2} > b^{2}$  
D. $-a < -b$  
*Réponse correcte :* B — La fonction inverse est décroissante sur $]0 ; +\infty[$.

**Question 7 :** $\sqrt{18} + \sqrt{8}$ est égal à :  
A. $\sqrt{26}$  
B. $5\sqrt{2}$  
C. $6\sqrt{2}$  
D. $13\sqrt{2}$  
*Réponse correcte :* B — $3\sqrt{2} + 2\sqrt{2} = 5\sqrt{2}$.

**Question 8 :** Pour comparer $a = 2\sqrt{5}$ et $b = 3\sqrt{2}$, on compare leurs carrés :  
A. $a^{2} = 10$ et $b^{2} = 12$, donc $a < b$  
B. $a^{2} = 20$ et $b^{2} = 18$, donc $a > b$  
C. $a^{2} = 20$ et $b^{2} = 6$, donc $a > b$  
D. Ils sont égaux  
*Réponse correcte :* B — $4 \times 5 = 20 > 9 \times 2 = 18$, et $a, b > 0 \Rightarrow a > b$.
