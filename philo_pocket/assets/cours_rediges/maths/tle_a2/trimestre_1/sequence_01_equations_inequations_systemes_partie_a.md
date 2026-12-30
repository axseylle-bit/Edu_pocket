# SÉQUENCE 1 : ÉQUATIONS, INÉQUATIONS ET SYSTÈMES (PARTIE A : DEGRÉS 1, 2 ET SUPÉRIEUR À 2)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaines 1–2 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Résoudre des équations et inéquations du 1er et du 2nd degré** à une inconnue dans $\mathbb{R}$ à l'aide du discriminant $\Delta$ et du tableau de signes.
2. **Factoriser un polynôme de degré 3** à partir d'une racine évidente $\alpha$ pour résoudre des équations et inéquations de degré supérieur à $2$.
3. **Mettre en équation et résoudre un problème concret** issu de la vie courante.

---

## I. Activité préparatoire
On considère le polynôme $P(x) = x^{3} - 6x^{2} + 11x - 6$.
1. Calculer $P(1)$. Que peut-on en déduire pour la factorisation de $P(x)$ ?
2. Vérifier que $P(x) = (x - 1)(x^{2} - 5x + 6)$ et en déduire toutes les solutions de $P(x) = 0$.

---

## II. Savoir-faire essentiels et Rappels de méthode

### A. 1er et 2nd degré dans $\mathbb{R}$
- **1er degré ($ax + b = 0$, $a \neq 0$) :** solution $x = -\dfrac{b}{a}$. Attention au changement de sens de l'inégalité lorsqu'on multiplie ou divise par un nombre négatif.
- **2nd degré ($ax^{2} + bx + c = 0$, $a \neq 0$) :** $\Delta = b^{2} - 4ac$.
  - Si $\Delta > 0$ : deux racines $x_1 = \dfrac{-b - \sqrt{\Delta}}{2a}$ et $x_2 = \dfrac{-b + \sqrt{\Delta}}{2a}$. Le trinôme est du signe de $a$ à l'extérieur des racines et du signe de $-a$ entre les racines.
  - Si $\Delta = 0$ : une racine double $x_0 = -\dfrac{b}{2a}$ ; signe de $a$ partout ailleurs.
  - Si $\Delta < 0$ : pas de racine réelle ; toujours du signe de $a$.

### B. Équations et inéquations de degré supérieur à 2
Pour résoudre $P(x) = 0$ ou $P(x) \ge 0$ lorsque $\deg(P) \ge 3$ :
1. **Chercher une racine évidente $\alpha$** (souvent parmi $-2, -1, 0, 1, 2$) telle que $P(\alpha) = 0$.
2. **Factoriser** $P(x) = (x - \alpha)\,Q(x)$ par identification des coefficients ou division euclidienne, où $\deg(Q) = \deg(P) - 1$.
3. **Résoudre** $Q(x) = 0$ (trinôme du 2nd degré) puis dresser un **tableau de signes** complet pour les inéquations.
- *Cas bicarré ($ax^{4} + bx^{2} + c = 0$) :* poser $X = x^{2} \ge 0$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Degré 3 et tableau de signes
Soit $P(x) = 2x^{3} - 3x^{2} - 8x - 3$.
1. Vérifier que $-1$ est racine de $P$.
2. Déterminer les réels $a$, $b$, $c$ tels que $P(x) = (x + 1)(ax^{2} + bx + c)$.
3. Résoudre dans $\mathbb{R}$ : $P(x) = 0$, puis $P(x) \ge 0$.

**Corrigé :**
1. $P(-1) = 2(-1)^{3} - 3(-1)^{2} - 8(-1) - 3 = -2 - 3 + 8 - 3 = 0$. Donc $-1$ est racine.
2. En développant $(x + 1)(ax^{2} + bx + c) = ax^{3} + (a + b)x^{2} + (b + c)x + c$, par identification : $a = 2$, $a + b = -3 \Rightarrow b = -5$, et $c = -3$ (vérification : $b + c = -8$). Donc $P(x) = (x + 1)(2x^{2} - 5x - 3)$.
3. Pour $2x^{2} - 5x - 3 = 0$ : $\Delta = 25 + 24 = 49$, d'où $x_1 = -\dfrac{1}{2}$ et $x_2 = 3$.
   Solutions de $P(x) = 0$ : $S = \left\{-1 ; -\dfrac{1}{2} ; 3\right\}$.
   Par tableau de signes de $(x + 1)$ et $(2x^{2} - 5x - 3)$ :
   $P(x) \ge 0 \Longleftrightarrow x \in \left[-1 ; -\dfrac{1}{2}\right] \cup [3 ; +\infty[$.

### Exercice 2 : Équation bicarrée
Résoudre dans $\mathbb{R}$ : $x^{4} - 5x^{2} + 4 = 0$.

**Corrigé :**
On pose $X = x^{2} \ge 0$ : $X^{2} - 5X + 4 = 0 \Leftrightarrow (X - 1)(X - 4) = 0 \Leftrightarrow X = 1$ ou $X = 4$.
$x^{2} = 1 \Leftrightarrow x = \pm 1$, et $x^{2} = 4 \Leftrightarrow x = \pm 2$. Donc $S = \{-2 ; -1 ; 1 ; 2\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(2) = 0$ pour un polynôme $P$, alors $P(x)$ est factorisable par :  
A. $(x + 2)$  
B. $(x - 2)$  
C. $x^{2} - 2$  
D. $2x$  
*Réponse correcte :* B — *Explication :* $\alpha$ est racine de $P$ si et seulement si $(x - \alpha)$ divise $P(x)$.

**Question 2 :** L'équation $x^{4} + 3x^{2} + 2 = 0$ possède dans $\mathbb{R}$ :  
A. $4$ solutions  
B. $2$ solutions  
C. $1$ solution  
D. $0$ solution  
*Réponse correcte :* D — *Explication :* $x^{4} + 3x^{2} + 2 \ge 2 > 0$ pour tout $x \in \mathbb{R}$.
