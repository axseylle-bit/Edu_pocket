# SÉQUENCE 16 : LES SUITES NUMÉRIQUES (CONVERGENCE, COMPARAISON, SUITES EXTRAITES, CROISSANCES COMPARÉES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Étudier la convergence d'une suite** via les opérations, les **théorèmes de comparaison / gendarmes**, et le **théorème de convergence monotone**.
2. **Déterminer la limite de l'image d'une suite par une fonction** ($v_n = f(u_n)$ et point fixe $f(\ell) = \ell$).
3. **Utiliser les suites extraites** ($u_{2n}, u_{2n+1}$) et les **croissances comparées** ($\lim \dfrac{q^n}{n^\alpha}$ pour $q > 1$).

---

## I. Activité préparatoire
Soit $u_0 = 1$ et $u_{n+1} = \dfrac{1}{2}u_n + 3$. On suppose savoir que $(u_n)$ converge vers un réel $\ell$.
1. En passant à la limite dans $u_{n+1} = f(u_n)$ avec $f(x) = \dfrac{1}{2}x + 3$ continue, quelle équation vérifie $\ell$ ?
2. En déduire la valeur exacte de $\ell$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Convergence, comparaison et théorème du point fixe
- **Théorèmes de comparaison :**
  - Si $u_n \le v_n \le w_n$ (à partir d'un certain rang) et $\lim u_n = \lim w_n = \ell$, alors $\lim v_n = \ell$ (gendarmes).
  - Si $u_n \ge v_n$ et $\lim v_n = +\infty$, alors $\lim u_n = +\infty$.
- **Convergence monotone :** Toute suite croissante et majorée (ou décroissante et minorée) converge.
- **Image par une fonction continue :** Si $\lim u_n = \ell$ et $f$ est continue en $\ell$, alors $\lim f(u_n) = f(\ell)$. En particulier, si $u_{n+1} = f(u_n)$ et $(u_n)$ converge vers $\ell$ dans l'intervalle de continuité de $f$, alors **$f(\ell) = \ell$**.

### B. Suites extraites et croissances comparées
- **Suites extraites :** Si $(u_n)$ converge vers $\ell$, toute suite extraite converge vers $\ell$. Réciproquement, si $(u_{2n})$ et $(u_{2n+1})$ convergent vers la **même** limite $\ell$, alors $(u_n)$ converge vers $\ell$. (Si elles ont des limites distinctes, ex. $(-1)^n$, alors $(u_n)$ diverge.)
- **Croissances comparées :** Pour $q > 1$ et $\alpha > 0$ : $\lim\limits_{n \to +\infty} \dfrac{q^n}{n^\alpha} = +\infty$ et $\lim\limits_{n \to +\infty} \dfrac{\ln(n)}{n^\alpha} = 0$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Convergence monotone et point fixe
Soit $(u_n)$ définie par $u_0 = 3$ et $u_{n+1} = \sqrt{u_n + 6}$. On admet que $(u_n)$ est décroissante et minorée par $3$? Vérifions : $u_1 = \sqrt{9} = 3$! Prenons $u_0 = 5$ : $u_1 = \sqrt{11} \approx 3{,}32 < 5$, et pour $x \ge 3$, $f(x) = \sqrt{x + 6} \ge 3$.
1. Justifier que $(u_n)$ converge vers un réel $\ell \ge 3$.
2. Déterminer la valeur exacte de $\ell$.

**Corrigé :**
1. $(u_n)$ est décroissante et minorée par $3$, donc d'après le théorème de convergence monotone, elle converge vers une limite $\ell \ge 3$.
2. La fonction $f(x) = \sqrt{x + 6}$ est continue sur $[3 ; +\infty[$, donc $\ell$ vérifie $f(\ell) = \ell$ :
   $$\sqrt{\ell + 6} = \ell \Longleftrightarrow \ell + 6 = \ell^{2} \quad (\text{car } \ell \ge 3 > 0) \Longleftrightarrow \ell^{2} - \ell - 6 = 0$$
   $\Delta = 1 + 24 = 25 \Rightarrow \ell_1 = -2$ (rejeté car $\ell \ge 3$) et $\ell_2 = 3$. Donc $\lim\limits_{n \to +\infty} u_n = 3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{n \to +\infty} \dfrac{2^{n}}{n^{3}}$ ?  
A. $0$  
B. $1$  
C. $+\infty$  
D. $2$  
*Réponse correcte :* C — *Explication :* Par croissance comparée, la suite géométrique $2^n$ ($q = 2 > 1$) l'emporte sur $n^{3}$.

**Question 2 :** La suite $u_n = (-1)^n + \dfrac{1}{n}$ ($n \ge 1$) :  
A. Converge vers $0$  
B. Converge vers $1$  
C. Diverge  
D. Converge vers $-1$  
*Réponse correcte :* C — *Explication :* $u_{2n} \to 1$ et $u_{2n+1} \to -1 \neq 1$, donc la suite diverge.
