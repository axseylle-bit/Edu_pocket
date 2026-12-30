# SÉQUENCE 24 : DÉRIVATION (PARTIE E : EXTREMUMS ET TANGENTE HORIZONTALE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître la propriété du nombre dérivé en un extremum local** ($f'(x_0) = 0$).
2. **Distinguer maximum local et minimum local** par le changement de signe de $f'$.
3. **Écrire l'équation de la tangente horizontale** en un extremum.

---

## I. Activité préparatoire
Soit $f(x) = x^{2} - 8x + 19$ définie sur $\mathbb{R}$.
1. Calculer $f'(x)$ et trouver la valeur $x_0$ telle que $f'(x_0) = 0$.
2. Quelle est l'équation de la tangente à $\mathscr{C}_f$ en $x_0$ ? Que représente $f(x_0)$ pour la fonction ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Condition nécessaire d'extremum
Si une fonction dérivable $f$ admet un extremum local (maximum ou minimum) en un réel $x_0$ intérieur à son intervalle de définition, alors :
$$f'(x_0) = 0$$
La tangente à $\mathscr{C}_f$ au point $(x_0 ; f(x_0))$ est **horizontale**, d'équation $y = f(x_0)$.

### 2. Changement de signe de $f'$
- Si $f'(x)$ s'annule en $x_0$ en passant de **$+$ à $-$**, alors $f(x_0)$ est un **maximum local**.
- Si $f'(x)$ s'annule en $x_0$ en passant de **$-$ à $+$**, alors $f(x_0)$ est un **minimum local**.
- Si $f'(x_0) = 0$ sans changer de signe (ex. $f(x) = x^{3}$ en $0$), il n'y a **pas d'extremum**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Trouver les extremums locaux de $f(x) = 2x^{3} - 6x + 1$ sur $\mathbb{R}$.  
**Corrigé :** $f'(x) = 6x^{2} - 6 = 6(x - 1)(x + 1)$.  
$f'(x) = 0 \iff x = -1$ ou $x = 1$.  
- En $-1$, $f'$ passe de $+$ à $-$ : **maximum local** $f(-1) = -2 + 6 + 1 = 5$.  
- En $1$, $f'$ passe de $-$ à $+$ : **minimum local** $f(1) = 2 - 6 + 1 = -3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f$ dérivable admet un minimum local en $x_0 = 2$, alors nécessairement :  
A. $f(2) = 0$  
B. $f'(2) = 0$  
C. $f'(2) > 0$  
D. $f'(2) < 0$  
*Réponse correcte :* B — La dérivée s'annule en tout extremum local intérieur.

**Question 2 :** En un extremum local d'une fonction dérivable, la tangente est :  
A. Verticale  
B. Horizontale  
C. De pente $1$  
D. De pente $-1$  
*Réponse correcte :* B — $f'(x_0) = 0$ signifie une tangente horizontale.

**Question 3 :** Si $f'$ passe du signe $+$ au signe $-$ en $x_0 = 3$, alors $f(3)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Nul  
D. Indéfini  
*Réponse correcte :* A — $f$ croît jusqu'à $3$ puis décroît : c'est un maximum local.

**Question 4 :** Si $f'$ passe du signe $-$ au signe $+$ en $x_0 = -2$, alors $f(-2)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Positif  
D. Nul  
*Réponse correcte :* B — $f$ décroît jusqu'à $-2$ puis croît : c'est un minimum local.

**Question 5 :** Pour $f(x) = x^{3}$, on a $f'(0) = 0$. En $0$, $f$ admet-elle un extremum ?  
A. Oui, un minimum  
B. Oui, un maximum  
C. Non, car $f'(x) = 3x^{2} \ge 0$ ne change pas de signe  
D. Oui, car $f(0) = 0$  
*Réponse correcte :* C — Il faut un changement de signe de $f'$.

**Question 6 :** L'équation de la tangente horizontale en $x_0 = 4$ sachant que $f(4) = 9$ est :  
A. $x = 4$  
B. $y = 9$  
C. $y = 4$  
D. $y = 4x + 9$  
*Réponse correcte :* B — Droite horizontale d'ordonnée $f(4) = 9$.

**Question 7 :** Le minimum de $f(x) = x^{2} - 4x + 7$ sur $\mathbb{R}$ vaut :  
A. $2$  
B. $3$  
C. $7$  
D. $-4$  
*Réponse correcte :* B — $f'(x) = 2x - 4 = 0 \Rightarrow x = 2$, et $f(2) = 4 - 8 + 7 = 3$.

**Question 8 :** Le maximum de $f(x) = -x^{2} + 10x - 20$ sur $\mathbb{R}$ vaut :  
A. $5$  
B. $5$ (en $x = 5$)  
C. $25$  
D. $-20$  
*Réponse correcte :* B — $f'(x) = -2x + 10 = 0 \Rightarrow x = 5$, et $f(5) = -25 + 50 - 20 = 5$.
