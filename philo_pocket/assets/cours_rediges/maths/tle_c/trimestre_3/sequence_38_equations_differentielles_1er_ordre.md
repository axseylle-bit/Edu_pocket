# SÉQUENCE 38 : ÉQUATIONS DIFFÉRENTIELLES DU 1ER ORDRE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Résoudre toute équation différentielle linéaire du 1er ordre** $y' + ay = 0$, $y' + ay = b$ et $y' + ay = f(x)$ (avec recherche d'une solution particulière).
2. **Déterminer l'unique solution** vérifiant une condition initiale $y(x_0) = y_0$.

---

## I. Activité préparatoire
On considère $(E) : y' - 2y = x\,e^{x}$.
1. Chercher une solution particulière de la forme $y_p(x) = (ax + b)e^{x}$.
2. Montrer que $y$ est solution de $(E)$ si et seulement si $y - y_p$ est solution de $y' - 2y = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Équation homogène $y' + ay = 0$ ($a \in \mathbb{R}$) :** solutions sur $\mathbb{R}$ : $y(x) = C\,e^{-ax}$ ($C \in \mathbb{R}$).
- **Équation avec second membre $y' + ay = f(x)$ :**
  1. Trouver une solution particulière $y_p$ (constante $-\dfrac{b}{a}$ si $f(x) = b$ et $a \neq 0$, ou par identification).
  2. La solution générale est $y(x) = C\,e^{-ax} + y_p(x)$ ($C \in \mathbb{R}$).
- **Unicité :** Pour tout $(x_0 ; y_0) \in \mathbb{R}^{2}$, il existe une unique solution telle que $y(x_0) = y_0$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Résolution avec second membre trigonométrique
Résoudre sur $\mathbb{R}$ l'équation $(E) : y' + y = \cos(x)$.

**Corrigé :**
1. Équation homogène $y' + y = 0$ : $y_h(x) = C\,e^{-x}$ ($C \in \mathbb{R}$).
2. Solution particulière de la forme $y_p(x) = \alpha\cos(x) + \beta\sin(x)$ :
   $y_p'(x) + y_p(x) = (-\alpha\sin x + \beta\cos x) + (\alpha\cos x + \beta\sin x) = (\alpha + \beta)\cos x + (\beta - \alpha)\sin x = \cos x$.
   Par identification : $\alpha + \beta = 1$ et $\beta - \alpha = 0 \Rightarrow \alpha = \beta = \dfrac{1}{2}$.
   D'où $y_p(x) = \dfrac{1}{2}(\cos x + \sin x)$.
3. Solutions générales : $y(x) = C\,e^{-x} + \dfrac{1}{2}(\cos x + \sin x)$ ($C \in \mathbb{R}$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La solution générale de $3y' - 9y = 0$ sur $\mathbb{R}$ est :  
A. $C\,e^{-3x}$  
B. $C\,e^{3x}$  
C. $C\,e^{9x}$  
D. $C\,e^{\dfrac{x}{3}}$  
*Réponse correcte :* B — *Explication :* $y' = 3y \Rightarrow y(x) = C\,e^{3x}$.

**Question 2 :** Une solution particulière constante de $y' + 4y = 12$ est :  
A. $y_p = 3$  
B. $y_p = -3$  
C. $y_p = 12$  
D. $y_p = 4$  
*Réponse correcte :* A — *Explication :* $0 + 4(3) = 12$.
