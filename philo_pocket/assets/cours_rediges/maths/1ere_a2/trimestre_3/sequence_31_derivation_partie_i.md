# SÉQUENCE 31 : DÉRIVATION (PARTIE I : FONCTION VALEUR ABSOLUE ET DÉRIVABILITÉ EN 0)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Tracer et étudier la fonction valeur absolue** $f(x) = |x|$ sur $\mathbb{R}$.
2. **Démontrer la continuité en $0$** et la **non-dérivabilité en $0$** de $x \mapsto |x|$ (dérivées à droite et à gauche).
3. **Interpréter graphiquement** la notion de point anguleux.

---

## I. Activité préparatoire
Soit $f(x) = |x|$ définie sur $\mathbb{R}$.
1. Écrire $f(x)$ sans valeur absolue pour $x \ge 0$, puis pour $x < 0$.
2. Calculer $\dfrac{|h| - 0}{h}$ pour $h > 0$, puis pour $h < 0$. Pourquoi la limite en $0$ n'existe-t-elle pas ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et courbe de $f(x) = |x|$
$$f(x) = |x| = \begin{cases} x & \text{si } x \ge 0 \\ -x & \text{si } x < 0 \end{cases}$$
- $f$ est paire, décroissante sur $]-\infty ; 0]$ et croissante sur $[0 ; +\infty[$.
- Sa courbe est constituée de deux demi-droites d'origine $O(0 ; 0)$ : $y = -x$ ($x \le 0$) et $y = x$ ($x \ge 0$).

### 2. Dérivabilité en $0$
- **En $0$ :** $f$ est **continue** en $0$ ($\lim_{x \to 0} |x| = 0 = f(0)$).
- **Taux d'accroissement en $0$ :**
  - À droite ($h > 0$) : $\dfrac{f(h) - f(0)}{h} = \dfrac{h}{h} = 1 \implies f_d'(0) = 1$.
  - À gauche ($h < 0$) : $\dfrac{f(h) - f(0)}{h} = \dfrac{-h}{h} = -1 \implies f_g'(0) = -1$.
- Comme $f_d'(0) \neq f_g'(0)$, **$x \mapsto |x|$ n'est pas dérivable en $0$** : la courbe admet un **point anguleux** en $O(0 ; 0)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier la dérivabilité en $x_0 = -1$ de $g(x) = |x + 1|$.  
**Corrigé :**  
- Pour $h > 0$ : $-1 + h > -1$, donc $g(-1 + h) = h$ et $\dfrac{g(-1 + h) - g(-1)}{h} = \dfrac{h}{h} = 1 \to 1$.  
- Pour $h < 0$ : $-1 + h < -1$, donc $g(-1 + h) = -h$ et $\dfrac{g(-1 + h) - g(-1)}{h} = \dfrac{-h}{h} = -1 \to -1$.  
Les nombres dérivés à droite ($1$) et à gauche ($-1$) diffèrent : $g$ est continue mais **non dérivable en $-1$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $x < 0$, $|x|$ vaut :  
A. $x$  
B. $-x$  
C. $0$  
D. $1$  
*Réponse correcte :* B — L'opposé d'un nombre négatif est positif.

**Question 2 :** En $0$, la fonction $f(x) = |x|$ est :  
A. Dérivable et continue  
B. Continue mais non dérivable  
C. Dérivable mais non continue  
D. Ni continue ni dérivable  
*Réponse correcte :* B — Elle est continue en $0$ mais a un point anguleux.

**Question 3 :** Le nombre dérivé à droite de $|x|$ en $0$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. $+\infty$  
*Réponse correcte :* B — Sur $]0 ; +\infty[$, $|x| = x$ de pente $1$.

**Question 4 :** Le nombre dérivé à gauche de $|x|$ en $0$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. $-\infty$  
*Réponse correcte :* C — Sur $]-\infty ; 0[$, $|x| = -x$ de pente $-1$.

**Question 5 :** Graphiquement, la courbe de $f(x) = |x|$ en $(0 ; 0)$ présente :  
A. Une tangente horizontale  
B. Une asymptote verticale  
C. Un point anguleux  
D. Un saut  
*Réponse correcte :* C — Deux demi-tangentes de pentes $-1$ et $+1$.

**Question 6 :** La fonction $f(x) = |x|$ est dérivable sur :  
A. $\mathbb{R}$  
B. $\mathbb{R}^{*}$  
C. $[0 ; +\infty[$  
D. $]-\infty ; 0]$  
*Réponse correcte :* B — Partout sauf en $0$.

**Question 7 :** En quel point la fonction $h(x) = |2x - 8|$ n'est-elle pas dérivable ?  
A. $x = 0$  
B. $x = 4$  
C. $x = 8$  
D. $x = 2$  
*Réponse correcte :* B — $2x - 8 = 0 \iff x = 4$.

**Question 8 :** La fonction $f(x) = |x|$ est décroissante sur :  
A. $[0 ; +\infty[$  
B. $]-\infty ; 0]$  
C. $\mathbb{R}$  
D. $[-1 ; 1]$  
*Réponse correcte :* B — Sur $]-\infty ; 0]$, $f(x) = -x$ qui est affine décroissante.
