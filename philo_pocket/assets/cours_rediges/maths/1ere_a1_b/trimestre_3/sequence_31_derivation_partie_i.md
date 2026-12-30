# SÉQUENCE 31 : DÉRIVATION (PARTIE I : FONCTION VALEUR ABSOLUE ET DÉRIVABILITÉ EN 0)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Écrire la fonction valeur absolue** $f(x) = |x|$ par morceaux et tracer sa courbe représentative.
2. **Étudier la continuité et la dérivabilité en $0$** de la fonction $x \mapsto |x|$ (dérivée à gauche, dérivée à droite, point anguleux).
3. **Étendre l'étude** aux fonctions du type $g(x) = |ax + b|$ ou $|x - x_0|$.

---

## I. Activité préparatoire
Soit $f(x) = |x|$ définie sur $\mathbb{R}$.
1. Exprimer $f(x)$ sans barres de valeur absolue pour $x \ge 0$, puis pour $x < 0$.
2. Calculer le taux d'accroissement $\dfrac{f(0 + h) - f(0)}{h}$ pour $h > 0$, puis pour $h < 0$. Obtient-on la même limite quand $h \to 0$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et courbe de la fonction valeur absolue
La fonction valeur absolue est définie sur $\mathbb{R}$ par :
$$f(x) = |x| = \begin{cases} x & \text{si } x \ge 0 \\ -x & \text{si } x < 0 \end{cases}$$
- Elle est **paire** ($|-x| = |x|$), positive ($|x| \ge 0$), décroissante sur $]-\infty ; 0]$ et croissante sur $[0 ; +\infty[$.
- Sa courbe représentative est la réunion de deux demi-droites d'origine $O(0 ; 0)$ : $y = -x$ pour $x \le 0$ et $y = x$ pour $x \ge 0$ (forme de « V »).

### 2. Continuité et non-dérivabilité en $0$
- **Continuité en $0$ :** $\lim_{x \to 0^{+}} |x| = \lim_{x \to 0^{-}} |x| = 0 = |0|$. Donc $x \mapsto |x|$ est **continue en $0$** (et sur $\mathbb{R}$).
- **Dérivabilité en $0$ :**
  - Taux d'accroissement à droite ($h > 0$) : $\dfrac{|h| - 0}{h} = \dfrac{h}{h} = 1 \xrightarrow[h \to 0^{+}]{} 1$ (nombre dérivé à droite $f_d'(0) = 1$).
  - Taux d'accroissement à gauche ($h < 0$) : $\dfrac{|h| - 0}{h} = \dfrac{-h}{h} = -1 \xrightarrow[h \to 0^{-}]{} -1$ (nombre dérivé à gauche $f_g'(0) = -1$).
- Comme $f_d'(0) \neq f_g'(0)$, le taux d'accroissement n'a pas de limite unique en $0$ : **la fonction valeur absolue n'est pas dérivable en $0$**.
- Graphiquement, $\mathscr{C}_f$ présente un **point anguleux** en $O(0 ; 0)$ (deux demi-tangentes de pentes $-1$ et $+1$).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier la dérivabilité en $x_0 = 2$ de la fonction $g(x) = |x - 2|$.  
**Corrigé :**  
- Pour $h > 0$, $2 + h > 2$, donc $g(2 + h) = h$ et $\dfrac{g(2 + h) - g(2)}{h} = \dfrac{h}{h} = 1 \to 1$.  
- Pour $h < 0$, $2 + h < 2$, donc $g(2 + h) = -h$ et $\dfrac{g(2 + h) - g(2)}{h} = \dfrac{-h}{h} = -1 \to -1$.  
Les limites à droite ($1$) et à gauche ($-1$) sont différentes : $g$ est continue en $2$, mais **non dérivable en $2$** (point anguleux en $(2 ; 0)$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $x < 0$, $|x|$ est égal à :  
A. $x$  
B. $-x$  
C. $0$  
D. $x^{2}$  
*Réponse correcte :* B — Si $x < 0$, son opposé $-x$ est positif.

**Question 2 :** La fonction $f(x) = |x|$ en $0$ est :  
A. Dérivable et continue  
B. Continue mais non dérivable  
C. Dérivable mais non continue  
D. Ni continue ni dérivable  
*Réponse correcte :* B — Elle est continue en $0$ mais possède un point anguleux (dérivées à gauche et à droite distinctes).

**Question 3 :** Que vaut le nombre dérivé à droite de $f(x) = |x|$ en $0$ ?  
A. $0$  
B. $-1$  
C. $1$  
D. $+\infty$  
*Réponse correcte :* C — Sur $]0 ; +\infty[$, $f(x) = x$ de pente $1$.

**Question 4 :** Que vaut le nombre dérivé à gauche de $f(x) = |x|$ en $0$ ?  
A. $0$  
B. $-1$  
C. $1$  
D. $-\infty$  
*Réponse correcte :* B — Sur $]-\infty ; 0[$, $f(x) = -x$ de pente $-1$.

**Question 5 :** Graphiquement, la non-dérivabilité de $|x|$ en $0$ se traduit par :  
A. Une asymptote verticale  
B. Une tangente horizontale  
C. Un point anguleux (deux demi-tangentes distinctes)  
D. Un trou dans la courbe  
*Réponse correcte :* C — Les pentes $-1$ et $+1$ forment un angle en $(0 ; 0)$.

**Question 6 :** La fonction $f(x) = |x|$ est dérivable sur :  
A. $\mathbb{R}$  
B. $\mathbb{R}^{*}$ (c'est-à-dire $]-\infty ; 0[ \cup ]0 ; +\infty[$)  
C. $[0 ; +\infty[$  
D. $]-\infty ; 0]$  
*Réponse correcte :* B — Elle est dérivable partout sauf en $0$.c

**Question 7 :** En quel point la fonction $g(x) = |3x - 6|$ n'est-elle pas dérivable ?  
A. $x = 0$  
B. $x = 2$  
C. $x = 6$  
D. $x = 3$  
*Réponse correcte :* B — $3x - 6 = 0 \iff x = 2$.

**Question 8 :** La fonction $f(x) = |x|$ est :  
A. Impaire  
B. Paire  
C. Périodique  
D. Strictement croissante sur $\mathbb{R}$  
*Réponse correcte :* B — $|-x| = |x|$ pour tout réel $x$.
