# SÉQUENCE 23 : ÉQUATIONS DIFFÉRENTIELLES DU 2ND ORDRE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Former l'équation caractéristique** $ar^{2} + br + c = 0$ associée à l'équation différentielle $ay'' + by' + cy = 0$ ($a \neq 0$).
2. **Donner la forme générale des solutions** selon le signe du discriminant $\Delta = b^{2} - 4ac$ ($\Delta > 0$, $\Delta = 0$, $\Delta < 0$).
3. **Déterminer l'unique solution** vérifiant deux conditions initiales $y(x_0) = y_0$ et $y'(x_0) = y_1$.

---

## I. Activité préparatoire
On considère l'équation différentielle $y'' + 4y = 0$.
1. Vérifier que $y_1(x) = \cos(2x)$ et $y_2(x) = \sin(2x)$ sont solutions sur $\mathbb{R}$.
2. Plus généralement, montrer que $y(x) = A\cos(2x) + B\sin(2x)$ ($A, B \in \mathbb{R}$) est solution.

---

## II. Cours structuré et Savoirs fondamentaux

Soit l'équation différentielle linéaire du 2nd ordre à coefficients constants réels et second membre nul :
$$(E) : a y'' + b y' + c y = 0 \qquad (a \neq 0)$$
On lui associe son **équation caractéristique** : $a r^{2} + b r + c = 0$, de discriminant $\Delta = b^{2} - 4ac$ :

1. **Si $\Delta > 0$ :** deux racines réelles distinctes $r_1$ et $r_2$.
   $$y(x) = A\,e^{r_1 x} + B\,e^{r_2 x} \qquad (A, B \in \mathbb{R})$$
2. **Si $\Delta = 0$ :** une racine réelle double $r_0 = -\dfrac{b}{2a}$.
   $$y(x) = (Ax + B)\,e^{r_0 x} \qquad (A, B \in \mathbb{R})$$
3. **Si $\Delta < 0$ :** deux racines complexes conjuguées $r_1 = \alpha + i\beta$ et $r_2 = \alpha - i\beta$ ($\beta > 0$).
   $$y(x) = e^{\alpha x}\left(A\cos(\beta x) + B\sin(\beta x)\right) \qquad (A, B \in \mathbb{R})$$
   *(Cas particulier $y'' + \omega^{2} y = 0$ : $\alpha = 0, \beta = \omega$, d'où $y(x) = A\cos(\omega x) + B\sin(\omega x)$.)*

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Les trois cas et conditions initiales
Résoudre sur $\mathbb{R}$ :
1. $y'' - 3y' + 2y = 0$
2. $y'' + 4y' + 4y = 0$
3. $y'' + 9y = 0$ avec $y(0) = 2$ et $y'(0) = 6$.

**Corrigé :**
1. Équation caractéristique : $r^{2} - 3r + 2 = 0 \Rightarrow r_1 = 1$, $r_2 = 2$.
   Solutions : $y(x) = A\,e^{x} + B\,e^{2x}$ ($A, B \in \mathbb{R}$).
2. Équation caractéristique : $r^{2} + 4r + 4 = (r + 2)^{2} = 0 \Rightarrow r_0 = -2$.
   Solutions : $y(x) = (Ax + B)\,e^{-2x}$ ($A, B \in \mathbb{R}$).
3. Équation caractéristique : $r^{2} + 9 = 0 \Rightarrow r = \pm 3i$ ($\alpha = 0, \beta = 3$).
   Forme générale : $y(x) = A\cos(3x) + B\sin(3x)$, donc $y'(x) = -3A\sin(3x) + 3B\cos(3x)$.
   - $y(0) = 2 \Rightarrow A = 2$ ;
   - $y'(0) = 6 \Rightarrow 3B = 6 \Rightarrow B = 2$.
   Solution unique : $y(x) = 2\cos(3x) + 2\sin(3x)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation caractéristique de $y'' - 2y' + 5y = 0$ admet pour racines :  
A. $1$ et $5$  
B. $1 + 2i$ et $1 - 2i$  
C. $-1 + 2i$ et $-1 - 2i$  
D. $2$ et $-5$  
*Réponse correcte :* B — *Explication :* $\Delta = 4 - 20 = -16 = (4i)^{2} \Rightarrow r = \dfrac{2 \pm 4i}{2} = 1 \pm 2i$.

**Question 2 :** Les solutions de $y'' + 16y = 0$ sont de la forme :  
A. $A\,e^{4x} + B\,e^{-4x}$  
B. $(Ax + B)e^{4x}$  
C. $A\cos(4x) + B\sin(4x)$  
D. $A\cos(16x) + B\sin(16x)$  
*Réponse correcte :* C — *Explication :* $\omega^{2} = 16 \Rightarrow \omega = 4$.
