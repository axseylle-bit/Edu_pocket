# TP 10 : SYSTÈMES LINÉAIRES À 3 INCONNUES ET PLANS DE L'ESPACE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Résoudre un système linéaire de $3$ équations à $3$ inconnues** par la méthode du pivot de Gauss.
2. **Interpréter géométriquement les solutions** d'un système de $3$ équations de plans dans l'espace (point unique, droite d'intersection, ensemble vide).

---

## I. Activité préparatoire
On donne deux plans $(P_1) : x + y + z = 3$ et $(P_2) : x - y + 2z = 2$.
1. En posant $z = t \in \mathbb{R}$, exprimer $x$ et $y$ en fonction de $t$.
2. Quelle est l'intersection de $(P_1)$ et $(P_2)$ ?

---

## II. Interprétation géométrique dans l'espace

Résoudre le système $\begin{cases} a_1 x + b_1 y + c_1 z = d_1 & (P_1) \\ a_2 x + b_2 y + c_2 z = d_2 & (P_2) \\ a_3 x + b_3 y + c_3 z = d_3 & (P_3) \end{cases}$ revient à déterminer l'intersection $(P_1) \cap (P_2) \cap (P_3)$ :
1. **Solution unique $(x_0 ; y_0 ; z_0)$ :** les trois plans sont sécants en un **unique point** $I(x_0 ; y_0 ; z_0)$ (les trois vecteurs normaux ne sont pas coplanaires).
2. **Infinité de solutions à un paramètre $t$ :** les trois plans se coupent suivant une **droite** $(D)$ (dont on obtient la représentation paramétrique).
3. **Aucune solution ($S = \varnothing$) :** au moins deux plans sont parallèles et disjoints, ou les plans forment un prisme (droites d'intersection parallèles).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Intersection de trois plans
Déterminer l'intersection des trois plans :
$$(P_1) : x + y - z = 2, \qquad (P_2) : 2x - y + z = 1, \qquad (P_3) : x + 2y + 3z = 9$$

**Corrigé :**
On résout par le pivot de Gauss :
- $L_1 + L_2 \Rightarrow 3x = 3 \Rightarrow x = 1$.
- En remplaçant $x = 1$ dans $(P_1)$ et $(P_3)$ :
  $\begin{cases} 1 + y - z = 2 \Leftrightarrow y - z = 1 \\ 1 + 2y + 3z = 9 \Leftrightarrow 2y + 3z = 8 \end{cases}$
- On élimine $y$ : $(2y + 3z) - 2(y - z) = 8 - 2 \Rightarrow 5z = 6 \Rightarrow z = \dfrac{6}{5}$.
- Puis $y = 1 + \dfrac{6}{5} = \dfrac{11}{5}$.
Les trois plans se coupent en l'**unique point** $I\left(1 ; \dfrac{11}{5} ; \dfrac{6}{5}\right)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Deux plans non parallèles de l'espace se coupent suivant :  
A. Un point unique  
B. Une droite  
C. Un plan  
D. L'ensemble vide  
*Réponse correcte :* B — *Explication :* L'intersection de deux plans sécants est une droite.

**Question 2 :** Si le système de trois plans donne une ligne $0 = 4$ après élimination, alors $(P_1) \cap (P_2) \cap (P_3)$ est :  
A. Un point  
B. Une droite  
C. Vide ($\varnothing$)  
D. Tout l'espace  
*Réponse correcte :* C — *Explication :* Le système est incompatible, il n'y a aucun point commun aux trois plans.
