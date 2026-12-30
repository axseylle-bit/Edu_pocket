# SÉQUENCE 26 : DÉRIVATION (PARTIE E : EXTREMUMS ET TANGENTE HORIZONTALE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître la condition nécessaire d'extremum** : en un extremum local intérieur, $f'(x_0) = 0$ (tangente horizontale).
2. **Distinguer maximum local et minimum local** grâce au changement de signe de $f'$.
3. **Résoudre des problèmes d'optimisation** (maximiser un bénéfice, minimiser un coût).

---

## I. Activité préparatoire
Le bénéfice (en milliers de FCFA) réalisé par une entreprise produisant $x$ objets ($x \in [0 ; 20]$) est modélisé par $B(x) = -x^{2} + 16x - 28$.
1. Calculer $B'(x)$ et résoudre $B'(x) = 0$.
2. Pour quelle quantité $x_0$ le bénéfice est-il maximal ? Quel est ce bénéfice maximal ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Extremum local et nombre dérivé
- **Condition nécessaire :** Si une fonction dérivable $f$ admet un extremum local (maximum ou minimum) en un point $x_0$ intérieur à son intervalle d'étude, alors :
  $$f'(x_0) = 0$$
  Graphiquement, la tangente à $\mathscr{C}_f$ au point $(x_0 ; f(x_0))$ est **horizontale** (équation $y = f(x_0)$).
- *Attention :* La réciproque est fausse ! On peut avoir $f'(x_0) = 0$ sans extremum (ex. $f(x) = x^{3}$ en $0$).

### 2. Condition suffisante (changement de signe de $f'$)
- Si $f'$ s'annule en $x_0$ en passant de **$+$ à $-$**, alors $f(x_0)$ est un **maximum local**.
- Si $f'$ s'annule en $x_0$ en passant de **$-$ à $+$**, alors $f(x_0)$ est un **minimum local**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f(x) = x^{3} - 12x + 5$ sur $\mathbb{R}$. Trouver les extremums locaux de $f$ et les équations des tangentes horizontales.  
**Corrigé :**  
$f'(x) = 3x^{2} - 12 = 3(x^{2} - 4) = 3(x - 2)(x + 2)$.  
$f'$ s'annule en $-2$ et $2$.  
- Sur $]-\infty ; -2[$, $f' > 0$ ; sur $]-2 ; 2[$, $f' < 0$ : en $x = -2$, $f'$ passe de $+$ à $-$, donc **maximum local** $f(-2) = -8 + 24 + 5 = 21$ (tangente horizontale $y = 21$).  
- Sur $]2 ; +\infty[$, $f' > 0$ : en $x = 2$, $f'$ passe de $-$ à $+$, donc **minimum local** $f(2) = 8 - 24 + 5 = -11$ (tangente horizontale $y = -11$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f$ dérivable admet un maximum local en $x_0 = 4$ (intérieur à $D_f$), alors nécessairement :  
A. $f(4) = 0$  
B. $f'(4) = 0$  
C. $f'(4) > 0$  
D. $f'(4) < 0$  
*Réponse correcte :* B — En tout extremum local intérieur, la dérivée s'annule.

**Question 2 :** Graphiquement, en un extremum local d'une fonction dérivable, la tangente est :  
A. Verticale  
B. Horizontale  
C. De pente $1$  
D. Inexistante  
*Réponse correcte :* B — $f'(x_0) = 0$ correspond à une tangente parallèle à $(Ox)$.

**Question 3 :** Si $f'$ s'annule en $3$ en passant du signe $-$ au signe $+$, alors $f(3)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Nul  
D. Un point sans tangente  
*Réponse correcte :* B — $f$ décroît avant $3$ puis croît après $3$ : c'est un creux (minimum).

**Question 4 :** Si $f'$ s'annule en $-1$ en passant du signe $+$ au signe $-$, alors $f(-1)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Négatif  
D. Constante  
*Réponse correcte :* A — $f$ croît avant $-1$ puis décroît après $-1$ : c'est un sommet (maximum).

**Question 5 :** La fonction $f(x) = x^{3}$ vérifie $f'(0) = 0$. En $0$, $f$ admet-elle un extremum ?  
A. Oui, un minimum  
B. Oui, un maximum  
C. Non, car $f'(x) = 3x^{2} \ge 0$ ne change pas de signe  
D. Oui, car $f(0) = 0$  
*Réponse correcte :* C — Sans changement de signe de $f'$, il n'y a pas d'extremum.

**Question 6 :** Le coût moyen $C_M(x) = x + \dfrac{100}{x}$ sur $]0 ; +\infty[$ est minimal pour :  
A. $x = 1$  
B. $x = 10$  
C. $x = 100$  
D. $x = 50$  
*Réponse correcte :* B — $C_M'(x) = 1 - \dfrac{100}{x^{2}} = 0 \iff x^{2} = 100 \iff x = 10$ (pour $x > 0$).

**Question 7 :** L'équation de la tangente horizontale à $\mathscr{C}_f$ au point d'abscisse $x_0 = 2$ (où $f(2) = -7$) est :  
A. $x = 2$  
B. $y = -7$  
C. $y = 2x - 7$  
D. $y = 0$  
*Réponse correcte :* B — $y = 0(x - 2) + (-7) = -7$.

**Question 8 :** Pour $f(x) = -2x^{2} + 8x + 3$, le maximum vaut :  
A. $2$  
B. $11$  
C. $3$  
D. $8$  
*Réponse correcte :* B — $f'(x) = -4x + 8 = 0 \Rightarrow x = 2$, et $f(2) = -8 + 16 + 3 = 11$.
