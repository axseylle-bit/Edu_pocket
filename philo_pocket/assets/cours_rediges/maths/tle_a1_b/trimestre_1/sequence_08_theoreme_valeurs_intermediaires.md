# SÉQUENCE 8 : THÉORÈME DES VALEURS INTERMÉDIAIRES

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 (Semaine 10 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Connaître la notion de continuité** d'une fonction sur un intervalle (toute fonction dérivable est continue).
2. **Appliquer le théorème des valeurs intermédiaires (TVI)** et son **corollaire (cas strictement monotone)** pour justifier l'existence et l'unicité d'une solution $\alpha$ à l'équation $f(x) = k$.
3. **Encadrer la solution $\alpha$** par balayage ou dichotomie à une précision donnée.

---

## I. Activité préparatoire
Soit $f(x) = x^{3} + x - 1$ sur $[0 ; 1]$.
1. Calculer $f(0)$ et $f(1)$.
2. Peut-on tracer la courbe continue de $f$ entre $(0 ; -1)$ et $(1 ; 1)$ sans couper l'axe des abscisses ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Continuité sur un intervalle
Intuitivement, une fonction $f$ est **continue** sur un intervalle $I$ si sa courbe peut être tracée sans lever le crayon.
- Les fonctions polynômes, rationnelles (sur chaque intervalle de leur domaine), racine carrée, sont continues.
- **Propriété :** Toute fonction **dérivable** sur un intervalle $I$ est **continue** sur $I$.

### B. Théorème des valeurs intermédiaires (TVI) et Corollaire
- **TVI :** Soit $f$ une fonction **continue** sur $[a ; b]$. Pour tout réel $k$ compris entre $f(a)$ et $f(b)$, il existe **au moins un** réel $c \in [a ; b]$ tel que $f(c) = k$.
- **Corollaire (Unicité — Cas strictement monotone) :** Si de plus $f$ est **strictement monotone** (strictement croissante ou strictement décroissante) sur $[a ; b]$, alors pour tout $k$ compris entre $f(a)$ et $f(b)$, l'équation $f(x) = k$ admet une **unique solution $\alpha \in [a ; b]$**.
- *Extension aux intervalles ouverts / infinis :* On remplace $f(a)$ et $f(b)$ par les limites de $f$ aux bornes de l'intervalle.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Existence, unicité et encadrement
Soit $f(x) = x^{3} + 2x - 5$ définie sur $\mathbb{R}$.
1. Étudier les variations de $f$ sur $\mathbb{R}$.
2. Montrer que l'équation $f(x) = 0$ admet une unique solution $\alpha$ dans $[1 ; 2]$.
3. Donner un encadrement de $\alpha$ à $10^{-1}$ près.

**Corrigé :**
1. $f$ est dérivable (donc continue) sur $\mathbb{R}$, et $f'(x) = 3x^{2} + 2 > 0$ pour tout $x \in \mathbb{R}$. Donc $f$ est strictement croissante sur $\mathbb{R}$.
2. Sur $[1 ; 2]$, $f$ est continue et strictement croissante. De plus :
   - $f(1) = 1 + 2 - 5 = -2 < 0$ ;
   - $f(2) = 8 + 4 - 5 = 7 > 0$.
   Comme $0 \in [f(1) ; f(2)]$, d'après le corollaire du TVI, l'équation $f(x) = 0$ admet une **unique solution $\alpha \in ]1 ; 2[$**.
3. Calculons par balayage au pas de $0{,}1$ :
   - $f(1{,}3) = 1{,}3^{3} + 2(1{,}3) - 5 = 2{,}197 + 2{,}6 - 5 = -0{,}203 < 0$ ;
   - $f(1{,}4) = 1{,}4^{3} + 2(1{,}4) - 5 = 2{,}744 + 2{,}8 - 5 = +0{,}544 > 0$.
   D'où $1{,}3 < \alpha < 1{,}4$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour garantir l'**unicité** de la solution à $f(x) = 0$ sur $[a ; b]$, il faut que $f$ soit continue, $f(a)$ et $f(b)$ de signes contraires, et $f$ :  
A. Positive  
B. Strictement monotone  
C. Pair  
D. Constante  
*Réponse correcte :* B — *Explication :* La stricte monotonie assure que la courbe ne coupe l'axe des abscisses qu'une seule fois.

**Question 2 :** Si $f(2{,}4) = -0{,}12$ et $f(2{,}5) = 0{,}08$ pour une fonction continue et strictement croissante, alors $\alpha$ vérifie :  
A. $2{,}4 < \alpha < 2{,}5$  
B. $\alpha < 2{,}4$  
C. $\alpha > 2{,}5$  
D. $\alpha = 2{,}45$  
*Réponse correcte :* A — *Explication :* $f(2{,}4) < 0 < f(2{,}5)$ et $f$ est croissante, donc $2{,}4 < \alpha < 2{,}5$.
