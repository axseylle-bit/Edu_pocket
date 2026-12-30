# SÉQUENCE 6 : DÉRIVATION ET APPLICATIONS (SENS DE VARIATION, EXTRÉMUM)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 (Semaine 8 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Relier le signe de la dérivée $f'$** au sens de variation de $f$ sur un intervalle.
2. **Dresser le tableau de variation complet** d'une fonction polynôme ou rationnelle.
3. **Déterminer les extrémums locaux (maximum, minimum)** d'une fonction dérivable et résoudre des problèmes d'optimisation.

---

## I. Activité préparatoire
Soit la fonction $f(x) = x^{3} - 3x + 1$ définie sur $\mathbb{R}$.
1. Calculer $f'(x)$ et factoriser $f'(x)$.
2. Résoudre $f'(x) = 0$ et étudier le signe de $f'(x)$ sur $\mathbb{R}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Théorème fondamental (Signe de $f'$ et variations de $f$)
Soit $f$ une fonction dérivable sur un intervalle $I$ :
- Si $f'(x) \ge 0$ pour tout $x \in I$ (et ne s'annule qu'en un nombre fini de points), alors $f$ est **croissante** (respectivement strictement croissante) sur $I$.
- Si $f'(x) \le 0$ pour tout $x \in I$ (et ne s'annule qu'en un nombre fini de points), alors $f$ est **décroissante** (respectivement strictement décroissante) sur $I$.
- Si $f'(x) = 0$ pour tout $x \in I$, alors $f$ est **constante** sur $I$.

### B. Extrémums locaux d'une fonction dérivable
- **Condition nécessaire :** Si $f$ admet un extrémum local en un réel $x_0$ intérieur à $I$, alors $f'(x_0) = 0$.
- **Condition suffisante :** Si $f'$ s'annule en $x_0$ **en changeant de signe**, alors $f$ admet un extrémum local en $x_0$ :
  - Si $f'$ passe du signe $+$ au signe $-$, $f(x_0)$ est un **maximum local**.
  - Si $f'$ passe du signe $-$ au signe $+$, $f(x_0)$ est un **minimum local**.
- *Attention :* Si $f'(x_0) = 0$ sans changement de signe (ex. $f(x) = x^{3}$ en $0$), il n'y a pas d'extrémum.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Tableau de variation d'un polynôme de degré 3
Étudier les variations de $f(x) = 2x^{3} - 3x^{2} - 12x + 5$ sur $\mathbb{R}$ et préciser ses extrémums locaux.

**Corrigé :**
1. $f$ est dérivable sur $\mathbb{R}$ et $f'(x) = 6x^{2} - 6x - 12 = 6(x^{2} - x - 2) = 6(x + 1)(x - 2)$.
2. $f'(x) = 0 \Leftrightarrow x = -1$ ou $x = 2$.
3. $f'(x)$ est du signe de $a = 6 > 0$ à l'extérieur de $[-1 ; 2]$ :
   - Sur $]-\infty ; -1]$, $f'(x) \ge 0$ : $f$ est croissante.
   - Sur $[-1 ; 2]$, $f'(x) \le 0$ : $f$ est décroissante.
   - Sur $[2 ; +\infty[$, $f'(x) \ge 0$ : $f$ est croissante.
4. Extrémums :
   - En $x = -1$, $f'$ passe de $+$ à $-$ : **maximum local** $f(-1) = -2 - 3 + 12 + 5 = 12$.
   - En $x = 2$, $f'$ passe de $-$ à $+$ : **minimum local** $f(2) = 16 - 12 - 24 + 5 = -15$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f'(x) = (x - 3)^{2}$ pour tout $x \in \mathbb{R}$, alors $f$ est :  
A. Décroissante puis croissante  
B. Croissante sur tout $\mathbb{R}$  
C. Constante en $3$  
D. Admet un minimum en $3$  
*Réponse correcte :* B — *Explication :* $(x - 3)^{2} \ge 0$ pour tout $x \in \mathbb{R}$ (et ne s'annule qu'en $3$), donc $f$ est strictement croissante sur $\mathbb{R}$.

**Question 2 :** $f'$ s'annule en $x = 4$ en passant du signe $-$ au signe $+$. Alors $f(4)$ est :  
A. Un maximum local  
B. Un minimum local  
C. Nul  
D. Indéterminé  
*Réponse correcte :* B — *Explication :* $f$ décroît avant $4$ et croît après $4$, c'est donc un minimum local.
