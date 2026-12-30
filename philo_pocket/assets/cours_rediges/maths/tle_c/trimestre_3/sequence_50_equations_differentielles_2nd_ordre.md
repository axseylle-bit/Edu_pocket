# SÉQUENCE 50 : ÉQUATIONS DIFFÉRENTIELLES DU 2ND ORDRE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Résoudre toute équation différentielle linéaire homogène du 2nd ordre** à coefficients constants $ay'' + by' + cy = 0$ via l'**équation caractéristique** $ar^{2} + br + c = 0$.
2. **Résoudre une équation avec second membre** (recherche d'une solution particulière) et déterminer l'unique solution vérifiant des **conditions initiales** $y(x_0) = y_0$, $y'(x_0) = y_1$.

---

## I. Activité préparatoire
On donne $(E) : y'' - 2y' + 2y = 0$.
1. Résoudre l'équation caractéristique $r^{2} - 2r + 2 = 0$ dans $\mathbb{C}$.
2. En déduire la forme générale des solutions réelles sur $\mathbb{R}$.

---

## II. Cours structuré et Savoirs fondamentaux

Pour $ay'' + by' + cy = 0$ ($a \neq 0$, $a, b, c \in \mathbb{R}$), on forme l'équation caractéristique $ar^{2} + br + c = 0$ ($\Delta = b^{2} - 4ac$) :
- **$\Delta > 0$** (racines réelles $r_1, r_2$) : $y(x) = A e^{r_1 x} + B e^{r_2 x}$ ($A, B \in \mathbb{R}$).
- **$\Delta = 0$** (racine double $r_0$) : $y(x) = (Ax + B)e^{r_0 x}$ ($A, B \in \mathbb{R}$).
- **$\Delta < 0$** (racines conjuguées $\alpha \pm i\beta$, $\beta > 0$) : $y(x) = e^{\alpha x}(A\cos(\beta x) + B\sin(\beta x))$ ($A, B \in \mathbb{R}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Second membre et conditions initiales
Résoudre sur $\mathbb{R}$ l'équation $(E) : y'' + 4y' + 4y = 8x + 4$, puis trouver la solution vérifiant $y(0) = 1$ et $y'(0) = 0$.

**Corrigé :**
1. Équation homogène : $r^{2} + 4r + 4 = (r + 2)^{2} = 0 \Rightarrow r_0 = -2$, d'où $y_h(x) = (Ax + B)e^{-2x}$.
2. Solution particulière polynôme de degré 1 : $y_p(x) = ax + b \Rightarrow y_p'(x) = a$, $y_p''(x) = 0$.
   $4a + 4(ax + b) = 8x + 4 \Leftrightarrow 4ax + (4a + 4b) = 8x + 4 \Rightarrow a = 2$, $8 + 4b = 4 \Rightarrow b = -1$.
   Donc $y(x) = (Ax + B)e^{-2x} + 2x - 1$.
3. $y(0) = 1 \Rightarrow B - 1 = 1 \Rightarrow B = 2$.
   $y'(x) = (A - 2Ax - 2B)e^{-2x} + 2 \Rightarrow y'(0) = A - 2(2) + 2 = A - 2 = 0 \Rightarrow A = 2$.
   Solution unique : $y(x) = (2x + 2)e^{-2x} + 2x - 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La solution générale de $y'' - 4y = 0$ est :  
A. $A\cos(2x) + B\sin(2x)$  
B. $A\,e^{2x} + B\,e^{-2x}$  
C. $(Ax + B)e^{2x}$  
D. $A\,e^{4x} + B$  
*Réponse correcte :* B — *Explication :* $r^{2} - 4 = 0 \Rightarrow r = \pm 2$.

**Question 2 :** La solution générale de $y'' - 2y' + 2y = 0$ est :  
A. $e^{x}(A\cos x + B\sin x)$  
B. $e^{-x}(A\cos x + B\sin x)$  
C. $(Ax + B)e^{x}$  
D. $A\cos(2x) + B\sin(2x)$  
*Réponse correcte :* A — *Explication :* $r = 1 \pm i$, donc $\alpha = 1, \beta = 1$.
