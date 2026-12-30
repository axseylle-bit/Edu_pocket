# TP 1 : SUITES NUMÉRIQUES (GÉNÉRALITÉS, ARITHMÉTIQUES, GÉOMÉTRIQUES, RÉCURRENCE)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Calculer les termes et représenter graphiquement** une suite explicite ou récurrente ($u_{n+1} = f(u_n)$ via la droite $y = x$).
2. **Étudier la monotonie et les bornes** (minoration, majoration, suite bornée) d'une suite.
3. **Manipuler la notation $\sum$** et démontrer une propriété par **récurrence**.

---

## I. Activité préparatoire
Soit $(u_n)$ définie par $u_0 = 2$ et $u_{n+1} = \dfrac{1}{3}u_n + 4$.
1. Calculer $u_1$, $u_2$ et $u_3$.
2. Montrer que $v_n = u_n - 6$ est géométrique et en déduire $u_n$ en fonction de $n$.

---

## II. Savoir-faire essentiels

- **Monotonie :** Signe de $u_{n+1} - u_n$, ou comparaison de $\dfrac{u_{n+1}}{u_n}$ à $1$ (si $u_n > 0$).
- **Suites arithmétiques ($u_{n+1} = u_n + r$) :** $u_n = u_p + (n - p)r$ ; $\sum_{k=p}^{n} u_k = (n - p + 1)\dfrac{u_p + u_n}{2}$.
- **Suites géométriques ($v_{n+1} = q v_n$) :** $v_n = v_p q^{n-p}$ ; $\sum_{k=p}^{n} v_k = v_p \dfrac{1 - q^{n-p+1}}{1 - q}$ ($q \neq 1$).
- **Raisonnement par récurrence :** Initialisation ($n_0$), Hérédité ($P(k) \Rightarrow P(k+1)$), Conclusion.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Récurrence et somme $\sum$
Démontrer par récurrence que pour tout entier $n \ge 1$ :
$$\sum_{k=1}^{n} k^{2} = \dfrac{n(n + 1)(2n + 1)}{6}$$

**Corrigé :**
- *Initialisation ($n = 1$) :* $\sum_{k=1}^{1} k^{2} = 1^{2} = 1$, et $\dfrac{1 \times 2 \times 3}{6} = 1$. La propriété est vraie au rang $1$.
- *Hérédité :* Supposons $\sum_{k=1}^{m} k^{2} = \dfrac{m(m + 1)(2m + 1)}{6}$ pour un $m \ge 1$. Alors :
  $$\sum_{k=1}^{m+1} k^{2} = \dfrac{m(m + 1)(2m + 1)}{6} + (m + 1)^{2} = \dfrac{(m + 1)\left[m(2m + 1) + 6(m + 1)\right]}{6}$$
  Or $2m^{2} + 7m + 6 = (m + 2)(2m + 3)$, donc :
  $$\sum_{k=1}^{m+1} k^{2} = \dfrac{(m + 1)(m + 2)(2(m + 1) + 1)}{6}$$
  La propriété est héréditaire.
- *Conclusion :* La formule est vraie pour tout $n \ge 1$.

### Exercice 2 : Suite bornée et monotone
Soit $u_0 = 1$ et $u_{n+1} = \sqrt{u_n + 2}$. Montrer par récurrence que pour tout $n \in \mathbb{N}$, $0 < u_n < 2$ et que $(u_n)$ est croissante.

**Corrigé :**
- *Bornes :* $u_0 = 1 \in ]0 ; 2[$. Si $0 < u_k < 2$, alors $2 < u_k + 2 < 4 \Rightarrow \sqrt{2} < u_{k+1} < 2$, donc $0 < u_{k+1} < 2$.
- *Monotonie :* $u_1 = \sqrt{3} > 1 = u_0$. Si $u_k < u_{k+1}$, alors $u_k + 2 < u_{k+1} + 2 \Rightarrow \sqrt{u_k + 2} < \sqrt{u_{k+1} + 2} \Rightarrow u_{k+1} < u_{k+2}$. Donc $(u_n)$ est strictement croissante.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La somme $\sum_{k=0}^{n} 2^{k}$ vaut :  
A. $2^{n} - 1$  
B. $2^{n+1} - 1$  
C. $2^{n+1}$  
D. $n \cdot 2^{n}$  
*Réponse correcte :* B — *Explication :* $\dfrac{1 - 2^{n+1}}{1 - 2} = 2^{n+1} - 1$.

**Question 2 :** Dans une preuve par récurrence, l'étape d'hérédité consiste à montrer :  
A. $P(0)$ est vraie  
B. $P(k) \Rightarrow P(k + 1)$ pour un $k$ fixé  
C. $P(n)$ est vraie pour $n = 1, 2, 3$  
D. $P(k + 1) \Rightarrow P(k)$  
*Réponse correcte :* B — *Explication :* On suppose $P(k)$ vraie et on en déduit $P(k + 1)$.
