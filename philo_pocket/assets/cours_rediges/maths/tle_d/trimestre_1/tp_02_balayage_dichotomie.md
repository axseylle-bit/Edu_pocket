# TP 2 : MÉTHODES DE BALAYAGE ET DE DICHOTOMIE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Encadrer la solution $\alpha$ de $f(x) = 0$** par la **méthode de balayage** à une précision $10^{-p}$ donnée.
2. **Mettre en œuvre l'algorithme de dichotomie** sur $[a ; b]$ et estimer le nombre d'itérations nécessaires pour atteindre une précision $\varepsilon$.

---

## I. Activité préparatoire
On sait que $f(x) = x^{3} - x - 1 = 0$ admet une unique solution $\alpha \in [1 ; 2]$ car $f(1) = -1 < 0$ et $f(2) = 5 > 0$.
1. Calculer $f(1{,}5)$ (milieu de $[1 ; 2]$). Dans quel demi-intervalle ($[1 ; 1{,}5]$ ou $[1{,}5 ; 2]$) se trouve $\alpha$ ?
2. Répéter l'opération une fois pour obtenir un encadrement d'amplitude $0{,}25$.

---

## II. Savoir-faire essentiels

### A. Méthode de balayage
Pour encadrer $\alpha \in [a ; b]$ à $10^{-1}$ près, on calcule $f(a), f(a + 0{,}1), f(a + 0{,}2), \dots$ jusqu'à repérer un changement de signe : si $f(x_k) \cdot f(x_{k+1}) < 0$, alors $x_k < \alpha < x_{k+1}$. On recommence ensuite au pas de $0{,}01$ sur $[x_k ; x_{k+1}]$ si nécessaire.

### B. Méthode de dichotomie
Sur un intervalle $[a_0 ; b_0]$ où $f$ est continue, strictement monotone et $f(a_0)f(b_0) < 0$ :
1. Calculer le milieu $m = \dfrac{a + b}{2}$ et $f(m)$.
2. Si $f(a)f(m) < 0$, remplacer $b$ par $m$ ; sinon remplacer $a$ par $m$.
3. À l'étape $n$, l'amplitude de l'intervalle est $\dfrac{b_0 - a_0}{2^n}$. On s'arrête dès que $\dfrac{b_0 - a_0}{2^n} \le \varepsilon$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Dichotomie et balayage
Soit $f(x) = x^{3} + x - 3$ sur $[1 ; 2]$.
1. Justifier que $f(x) = 0$ admet une unique solution $\alpha \in ]1 ; 2[$.
2. Donner un encadrement de $\alpha$ d'amplitude $0{,}25$ par dichotomie.
3. Donner un encadrement de $\alpha$ à $10^{-1}$ près par balayage.

**Corrigé :**
1. $f'(x) = 3x^{2} + 1 > 0$ : $f$ est continue et strictement croissante sur $[1 ; 2]$. $f(1) = -1 < 0$ et $f(2) = 7 > 0$. Par bijection, $\alpha \in ]1 ; 2[$ est unique.
2. Dichotomie :
   - Milieu $1{,}5$ : $f(1{,}5) = 3{,}375 + 1{,}5 - 3 = 1{,}875 > 0 \Rightarrow \alpha \in ]1 ; 1{,}5[$.
   - Milieu $1{,}25$ : $f(1{,}25) = 1{,}953 + 1{,}25 - 3 = 0{,}203 > 0 \Rightarrow \alpha \in ]1 ; 1{,}25[$ (amplitude $0{,}25$).
3. Balayage à $0{,}1$ sur $[1 ; 1{,}25]$ :
   - $f(1{,}2) = 1{,}728 + 1{,}2 - 3 = -0{,}072 < 0$ ;
   - $f(1{,}3) = 2{,}197 + 1{,}3 - 3 = +0{,}497 > 0$.
   D'où $1{,}2 < \alpha < 1{,}3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Après $4$ étapes de dichotomie à partir de l'intervalle $[1 ; 3]$ (longueur $2$), la longueur de l'intervalle final est :  
A. $\dfrac{2}{4} = 0{,}5$  
B. $\dfrac{2}{16} = 0{,}125$  
C. $\dfrac{2}{8} = 0{,}25$  
D. $0{,}01$  
*Réponse correcte :* B — *Explication :* $\dfrac{3 - 1}{2^{4}} = \dfrac{2}{16} = 0{,}125$.

**Question 2 :** Si $f(1{,}4) = -0{,}05$ et $f(1{,}5) = 0{,}12$ pour une fonction strictement croissante, alors $\alpha \in$ :  
A. $]1{,}4 ; 1{,}5[$  
B. $]1{,}3 ; 1{,}4[$  
C. $]1{,}5 ; 1{,}6[$  
D. $]-0{,}05 ; 0{,}12[$  
*Réponse correcte :* A — *Explication :* Changement de signe entre $1{,}4$ et $1{,}5$.
