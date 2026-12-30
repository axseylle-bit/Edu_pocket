# TP 1 : ÉQUATIONS ET INÉQUATIONS (1ER ET 2ND DEGRÉ)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 1 (Semaine 1 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Résoudre rapidement toute équation et inéquation du 1er degré** à une inconnue dans $\mathbb{R}$.
2. **Calculer le discriminant $\Delta = b^{2} - 4ac$** d'un trinôme du second degré et déterminer ses racines éventuelles.
3. **Factoriser un polynôme du second degré** et dresser son tableau de signes pour résoudre des inéquations du 2nd degré et des inéquations produits ou quotients.

---

## I. Activité préparatoire
Un artisan de **Libreville** fabrique et vend $x$ paniers par mois ($x \in [0 ; 50]$). Son bénéfice mensuel (en milliers de FCFA) est modélisé par :
$$B(x) = -x^{2} + 40x - 300$$
1. Calculer $B(10)$ et $B(20)$.
2. Pour quelles valeurs de $x$ le bénéfice est-il nul ? Pour quelles valeurs de $x$ l'artisan réalise-t-il un bénéfice positif ($B(x) > 0$) ?

---

## II. Savoir-faire essentiels et Rappels de méthode

### A. Équations et inéquations du 1er degré
- Toute équation $ax + b = 0$ (avec $a \neq 0$) admet pour unique solution $x = -\dfrac{b}{a}$.
- Pour résoudre $ax + b > 0$ : on isole $x$ en se rappelant que **multiplier ou diviser les deux membres par un nombre strictement négatif change le sens de l'inégalité**.

### B. Équations du 2nd degré : $ax^{2} + bx + c = 0$ ($a \neq 0$)
On calcule le discriminant $\Delta = b^{2} - 4ac$ :
- **Si $\Delta > 0$ :** deux solutions réelles distinctes :
  $$x_1 = \dfrac{-b - \sqrt{\Delta}}{2a} \qquad \text{et} \qquad x_2 = \dfrac{-b + \sqrt{\Delta}}{2a}$$
  Forme factorisée : $ax^{2} + bx + c = a(x - x_1)(x - x_2)$.
- **Si $\Delta = 0$ :** une unique solution (racine double) $x_0 = -\dfrac{b}{2a}$. Forme factorisée : $a(x - x_0)^{2}$.
- **Si $\Delta < 0$ :** aucune solution réelle dans $\mathbb{R}$ ($S = \varnothing$) et pas de factorisation dans $\mathbb{R}$.

### C. Signe du trinôme et inéquations du 2nd degré
- Si $\Delta > 0$ (avec $x_1 < x_2$), le trinôme $ax^{2} + bx + c$ est **du signe de $a$ à l'extérieur des racines** (sur $]-\infty ; x_1[ \cup ]x_2 ; +\infty[$) et **du signe contraire de $a$ entre les racines** (sur $]x_1 ; x_2[$).
- Si $\Delta = 0$, il est toujours du signe de $a$ (sauf en $x_0$ où il s'annule).
- Si $\Delta < 0$, il est strictement du signe de $a$ sur $\mathbb{R}$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Équations et inéquations du 1er degré
Résoudre dans $\mathbb{R}$ :
1. $3(2x - 1) - 4(x + 2) = 5x - 2$
2. $\dfrac{2x - 3}{4} - \dfrac{x + 1}{2} \le 1$

**Corrigé :**
1. $6x - 3 - 4x - 8 = 5x - 2 \Leftrightarrow 2x - 11 = 5x - 2 \Leftrightarrow -3x = 9 \Leftrightarrow x = -3$. Donc $S = \{-3\}$.
2. On multiplie par $4 > 0$ : $(2x - 3) - 2(x + 1) \le 4 \Leftrightarrow 2x - 3 - 2x - 2 \le 4 \Leftrightarrow -5 \le 4$, ce qui est toujours vrai. Donc $S = \mathbb{R}$.

### Exercice 2 : Trinômes du 2nd degré
Résoudre dans $\mathbb{R}$ :
1. $2x^{2} - 5x - 3 = 0$
2. $-x^{2} + 4x - 4 \ge 0$
3. $3x^{2} - 2x + 5 < 0$

**Corrigé :**
1. $\Delta = (-5)^{2} - 4(2)(-3) = 25 + 24 = 49 > 0$ ($\sqrt{\Delta} = 7$). D'où $x_1 = \dfrac{5 - 7}{4} = -\dfrac{1}{2}$ et $x_2 = \dfrac{5 + 7}{4} = 3$. Donc $S = \left\{-\dfrac{1}{2} ; 3\right\}$.
2. $-x^{2} + 4x - 4 = -(x - 2)^{2} \ge 0 \Leftrightarrow (x - 2)^{2} \le 0 \Leftrightarrow x = 2$. Donc $S = \{2\}$.
3. $\Delta = (-2)^{2} - 4(3)(5) = 4 - 60 = -56 < 0$. Comme $a = 3 > 0$, $3x^{2} - 2x + 5 > 0$ pour tout $x \in \mathbb{R}$. Donc $S = \varnothing$.

### Exercice 3 : Inéquation quotient
Résoudre dans $\mathbb{R}$ : $\dfrac{x^{2} - 4}{x - 1} \le 0$.

**Corrigé :**
Valeur interdite : $x = 1$. Numérateur : $x^{2} - 4 = (x - 2)(x + 2)$ s'annule en $-2$ et $2$.
Par tableau de signes sur $\mathbb{R} \setminus \{1\}$, le quotient est négatif ou nul sur $]-\infty ; -2] \cup ]1 ; 2]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Les solutions de l'équation $x^{2} - 7x + 10 = 0$ sont :  
A. $2$ et $5$  
B. $-2$ et $-5$  
C. $1$ et $10$  
D. $-1$ et $-10$  
*Réponse correcte :* A — *Explication :* $2 + 5 = 7$ et $2 \times 5 = 10$ ($\Delta = 49 - 40 = 9$).

**Question 2 :** L'ensemble des solutions de $-2x + 6 > 0$ est :  
A. $]3 ; +\infty[$  
B. $]-\infty ; 3[$  
C. $]-\infty ; -3[$  
D. $[3 ; +\infty[$  
*Réponse correcte :* B — *Explication :* $-2x > -6 \Leftrightarrow x < 3$.

**Question 3 :** L'inéquation $x^{2} + x + 1 > 0$ a pour ensemble de solutions :  
A. $\varnothing$  
B. $\mathbb{R}$  
C. $]0 ; +\infty[$  
D. $\{-1 ; 1\}$  
*Réponse correcte :* B — *Explication :* $\Delta = 1 - 4 = -3 < 0$ et $a = 1 > 0$, donc le trinôme est toujours strictement positif.
