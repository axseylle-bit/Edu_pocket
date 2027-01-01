# SÉQUENCE 21 : ÉQUATIONS DIFFÉRENTIELLES DU 1ER ORDRE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Connaître le vocabulaire des équations différentielles** (ordre, solution, résoudre/intégrer).
2. **Résoudre toute équation différentielle linéaire du 1er ordre** homogène $y' + ay = 0$ ($y(x) = C\,e^{-ax}$), puis avec second membre constant ($y' = ay + b$) ou fonction ($y' = ay + f(x)$ par solution particulière).
3. **Déterminer l'unique solution** vérifiant une condition initiale $y(x_0) = y_0$.

---

## I. Activité préparatoire
On cherche une fonction dérivable $y$ sur $\mathbb{R}$ telle que $y' - 3y = 0$.
1. Vérifier que pour toute constante $C \in \mathbb{R}$, $y(x) = C\,e^{3x}$ est solution.
2. Déterminer $C$ pour que $y(0) = 5$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Équation homogène $y' - ay = 0$ ($a \in \mathbb{R}$)
- L'équation $y' = ay$ (soit $y' - ay = 0$) est une équation différentielle linéaire du **1er ordre** à coefficients constants et à second membre nul.
- **Forme générale des solutions sur $\mathbb{R}$ :**
  $$y(x) = C\,e^{ax} \qquad (C \in \mathbb{R})$$
  (Attention : si l'équation est écrite $y' + ay = 0$, alors $y(x) = C\,e^{-ax}$.)
- **Unicité :** Pour tous $x_0, y_0 \in \mathbb{R}$, il existe une **unique** solution vérifiant $y(x_0) = y_0$.

### B. Équation avec second membre $y' - ay = b$ ($a \neq 0, b \in \mathbb{R}$)
- Une solution particulière constante est $y_p = -\dfrac{b}{a}$.
- **Forme générale des solutions sur $\mathbb{R}$ :**
  $$y(x) = C\,e^{ax} - \dfrac{b}{a} \qquad (C \in \mathbb{R})$$
- *Cas général ($y' - ay = f(x)$) :* Toute solution s'écrit $y = y_h + y_p$ (somme de la solution générale de l'équation homogène et d'une solution particulière).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Équations du 1er ordre et condition initiale
1. Résoudre sur $\mathbb{R}$ : $2y' + 6y = 0$, et déterminer la solution $f$ vérifiant $f(0) = -4$.
2. Résoudre sur $\mathbb{R}$ : $y' - 2y = 6$, puis déterminer la solution $g$ vérifiant $g(1) = 0$.

**Corrigé :**
1. $2y' + 6y = 0 \Leftrightarrow y' = -3y$. Solutions générales : $y(x) = C\,e^{-3x}$ ($C \in \mathbb{R}$).
   $f(0) = -4 \Leftrightarrow C\,e^{0} = -4 \Leftrightarrow C = -4$. Donc $f(x) = -4\,e^{-3x}$.
2. Pour $y' - 2y = 6$ ($a = 2$, $b = 6$) : solution particulière constante $y_p = -\dfrac{6}{2} = -3$.
   Solutions générales : $y(x) = C\,e^{2x} - 3$ ($C \in \mathbb{R}$).
   $g(1) = 0 \Leftrightarrow C\,e^{2} - 3 = 0 \Leftrightarrow C = 3e^{-2}$. Donc $g(x) = 3e^{2x - 2} - 3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Les solutions sur $\mathbb{R}$ de $y' + 5y = 0$ sont les fonctions :  
A. $x \mapsto C\,e^{5x}$  
B. $x \mapsto C\,e^{-5x}$  
C. $x \mapsto 5e^{-x}$  
D. $x \mapsto C\,e^{\dfrac{x}{5}}$  
*Réponse correcte :* B — *Explication :* $y' = -5y \Rightarrow y(x) = C\,e^{-5x}$.

**Question 2 :** La solution de $y' - y = 4$ telle que $y(0) = 1$ est :  
A. $y(x) = 5e^{x} - 4$  
B. $y(x) = e^{x} - 4$  
C. $y(x) = 4e^{x} - 3$  
D. $y(x) = -3e^{x} + 4$  
*Réponse correcte :* A — *Explication :* $y(x) = C\,e^{x} - 4$ et $y(0) = C - 4 = 1 \Rightarrow C = 5$.
