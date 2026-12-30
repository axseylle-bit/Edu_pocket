# TP 6 : RÉSOLUTION D'ÉQUATIONS ET D'INÉQUATIONS COMPORTANT $e^x$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Résoudre des équations et inéquations** de la forme $e^{u(x)} = e^{v(x)}$, $e^{u(x)} = k$, $e^{u(x)} \le k$.
2. **Résoudre des équations du 2nd degré en $e^x$** par changement de variable $X = e^x$ (en pensant à la condition $X > 0$).

---

## I. Activité préparatoire
Résoudre dans $\mathbb{R}$ :
1. $e^{2x - 1} = e^{5}$
2. $e^x = -3$

---

## II. Méthodes de résolution

La fonction exponentielle étant **continue, strictement positive et strictement croissante** sur $\mathbb{R}$ :
- **Équivalence sur $\mathbb{R}$ :** Pour tous réels $a$ et $b$ :
  $$e^a = e^b \Longleftrightarrow a = b \qquad \text{et} \qquad e^a < e^b \Longleftrightarrow a < b$$
- **Avec une constante $k \in \mathbb{R}$ :**
  - Si $k \le 0$ : l'équation $e^{u(x)} = k$ et l'inéquation $e^{u(x)} \le k$ n'ont **aucune solution** ($S = \varnothing$), car $e^{u(x)} > 0$.
  - Si $k > 0$ : $e^{u(x)} = k \Longleftrightarrow u(x) = \ln(k)$ et $e^{u(x)} < k \Longleftrightarrow u(x) < \ln(k)$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Équations et inéquations directes
Résoudre dans $\mathbb{R}$ :
1. $e^{3x - 2} = 1$
2. $e^{2x + 1} \ge 5$
3. $e^{-x} + 2 \le 0$

**Corrigé :**
1. $e^{3x - 2} = e^0 \Leftrightarrow 3x - 2 = 0 \Leftrightarrow x = \dfrac{2}{3}$. Donc $S = \left\{\dfrac{2}{3}\right\}$.
2. $2x + 1 \ge \ln(5) \Leftrightarrow x \ge \dfrac{\ln(5) - 1}{2}$. Donc $S = \left[\dfrac{\ln(5) - 1}{2} ; +\infty\right[$.
3. $e^{-x} \le -2$, impossible car $e^{-x} > 0$ pour tout $x \in \mathbb{R}$. Donc $S = \varnothing$.

### Exercice 2 : Changement de variable $X = e^x$
Résoudre dans $\mathbb{R}$ : $e^{2x} - 2e^x - 3 = 0$.

**Corrigé :**
On pose $X = e^x$ (avec $X > 0$). L'équation devient $X^{2} - 2X - 3 = 0$.
$\Delta = 4 + 12 = 16 \Rightarrow X_1 = -1$ (à rejeter car $X > 0$) et $X_2 = 3$.
$e^x = 3 \Leftrightarrow x = \ln(3)$. Donc $S = \{\ln(3)\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation $e^{x} = 7$ a pour solution dans $\mathbb{R}$ :  
A. $e^7$  
B. $\ln(7)$  
C. $\dfrac{7}{e}$  
D. $\varnothing$  
*Réponse correcte :* B — *Explication :* $e^x = 7 \Leftrightarrow x = \ln(7)$.

**Question 2 :** L'ensemble des solutions de $e^{x} + 1 > 0$ dans $\mathbb{R}$ est :  
A. $\varnothing$  
B. $]0 ; +\infty[$  
C. $\mathbb{R}$  
D. $]-1 ; +\infty[$  
*Réponse correcte :* C — *Explication :* Pour tout $x \in \mathbb{R}$, $e^x > 0$, donc $e^x + 1 > 1 > 0$.
