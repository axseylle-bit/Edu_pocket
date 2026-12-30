# SÉQUENCE 38 : DÉRIVÉES (PARTIE D : ÉTUDE DE FONCTIONS ET EXTREMUMS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Relier le signe de la dérivée $f'$** au sens de variation de $f$ sur un intervalle.
2. **Déterminer les extremums locaux** d'une fonction dérivable (annulation et changement de signe de $f'$).
3. **Mener l'étude complète d'une fonction** (polynôme, rationnelle, trigonométrique) et tracer sa courbe.

---

## I. Activité préparatoire
Soit $f(x) = x^{3} - 3x + 2$ sur $\mathbb{R}$.
1. Calculer $f'(x)$ et étudier son signe sur $\mathbb{R}$.
2. En déduire le tableau de variations de $f$ et identifier son maximum local et son minimum local.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Sens de variation et signe de $f'$
Soit $f$ une fonction dérivable sur un intervalle $I$ :
- Si $\forall x \in I,\; f'(x) \ge 0$ (et ne s'annule qu'en des points isolés), alors $f$ est **strictement croissante** sur $I$.
- Si $\forall x \in I,\; f'(x) \le 0$ (et ne s'annule qu'en des points isolés), alors $f$ est **strictement décroissante** sur $I$.
- Si $\forall x \in I,\; f'(x) = 0$, alors $f$ est **constante** sur $I$.

### 2. Extremums locaux
- Si $f$ admet un extremum local en $x_0$ (intérieur à $I$), alors **$f'(x_0) = 0$**.
- **Réciproque (condition suffisante) :** Si $f'$ s'annule en $x_0$ **en changeant de signe**, alors $f(x_0)$ est un extremum local :
  - De $+$ à $-$ : **maximum local** en $x_0$.
  - De $-$ à $+$ : **minimum local** en $x_0$.

### 3. Plan d'étude complète d'une fonction
1. Domaine de définition $D_f$, parité/périodicité éventuelle.
2. Limites aux bornes de $D_f$ et asymptotes / branches infinies.
3. Calcul de $f'(x)$, étude du signe de $f'$ et **tableau de variations**.
4. Points particuliers, tangentes remarquables et tracé de $\mathscr{C}_f$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier les variations et les extremums de $f(x) = \dfrac{x^{2} + 1}{x}$ sur $\mathbb{R}^{*}$.  
**Corrigé :**  
$f(x) = x + \dfrac{1}{x}$, donc $f'(x) = 1 - \dfrac{1}{x^{2}} = \dfrac{x^{2} - 1}{x^{2}} = \dfrac{(x - 1)(x + 1)}{x^{2}}$.  
Le dénominateur $x^{2} > 0$, donc $f'(x)$ a le signe de $(x - 1)(x + 1)$ :
- $f'(x) > 0$ sur $]-\infty ; -1[$ et $]1 ; +\infty[$ ($f$ croissante).
- $f'(x) < 0$ sur $]-1 ; 0[$ et $]0 ; 1[$ ($f$ décroissante).
- En $x = -1$, $f'$ passe de $+$ à $-$ : maximum local $f(-1) = -2$.
- En $x = 1$, $f'$ passe de $-$ à $+$ : minimum local $f(1) = 2$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f'(x) < 0$ sur $]1 ; 4[$, alors $f$ est sur $]1 ; 4[$ :  
A. Négative  
B. Strictement décroissante  
C. Strictement croissante  
D. Constante  
*Réponse correcte :* B — Le signe de $f'$ donne le sens de variation de $f$.

**Question 2 :** Si $f'(x)$ passe du signe $-$ au signe $+$ en $x_0 = 2$, alors $f(2)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Zéro  
D. Un point d'inflexion  
*Réponse correcte :* B — $f$ décroît avant $2$ puis croît après $2$, donc minimum local.

**Question 3 :** Si $f'(3) = 0$ sans changement de signe (ex. $f(x) = x^{3}$ en $0$), alors en $x_0$ :  
A. $f$ admet un extremum  
B. $f$ n'admet pas d'extremum  
C. $f$ n'est pas continue  
D. La tangente est verticale  
*Réponse correcte :* B — Un changement de signe de $f'$ est nécessaire pour un extremum.

**Question 4 :** Soit $f(x) = 2x^{3} - 6x$. En quels points $f'$ s'annule-t-elle ?  
A. $0$ et $3$  
B. $-1$ et $1$  
C. $0$ uniquement  
D. $-\sqrt{3}$ et $\sqrt{3}$  
*Réponse correcte :* B — $f'(x) = 6x^{2} - 6 = 6(x^{2} - 1) = 0 \Leftrightarrow x = \pm 1$.

**Question 5 :** Pour $f(x) = -x^{2} + 4x + 1$, le maximum sur $\mathbb{R}$ vaut :  
A. $2$  
B. $5$  
C. $1$  
D. $4$  
*Réponse correcte :* B — $f'(x) = -2x + 4 = 0 \Rightarrow x = 2$, et $f(2) = -4 + 8 + 1 = 5$.

**Question 6 :** Si $f'(x) = 0$ pour tout $x \in [0 ; 5]$, alors $f$ est sur $[0 ; 5]$ :  
A. Nulle  
B. Constante  
C. Croissante  
D. Décroissante  
*Réponse correcte :* B — Seules les fonctions constantes ont une dérivée identiquement nulle sur un intervalle.

**Question 7 :** Sur le graphique de $\mathscr{C}_f$, un extremum local correspond à une tangente :  
A. Verticale  
B. Horizontale  
C. Oblique de pente $1$  
D. Passant par $O$  
*Réponse correcte :* B — $f'(x_0) = 0$ signifie une tangente horizontale.

**Question 8 :** La fonction $f(x) = \dfrac{2x + 1}{x - 1}$ a une dérivée $f'(x)$ égale à :  
A. $\dfrac{3}{(x - 1)^{2}}$  
B. $-\dfrac{3}{(x - 1)^{2}}$  
C. $\dfrac{1}{(x - 1)^{2}}$  
D. $2$  
*Réponse correcte :* B — $\dfrac{2(x - 1) - (2x + 1)}{(x - 1)^{2}} = \dfrac{-3}{(x - 1)^{2}} < 0$ (strictement décroissante sur chaque intervalle).
