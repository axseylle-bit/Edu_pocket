# TP 14 : CALCUL APPROCHÉ D'INTÉGRALES (MÉTHODES DES RECTANGLES ET DES TRAPÈZES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Encadrer ou approcher une intégrale $\displaystyle\int_{a}^{b} f(x)\,dx$** par la **méthode des rectangles** (gauche et droite, avec erreur pour une fonction monotone).
2. **Appliquer la méthode des trapèzes** pour obtenir une approximation plus précise.

---

## I. Activité préparatoire
On partage $[0 ; 1]$ en $n = 4$ sous-intervalles de largeur $h = \dfrac{1}{4}$ pour approcher $I = \displaystyle\int_{0}^{1} x^{2}\,dx = \dfrac{1}{3}$.
Calculer la somme des aires des rectangles à gauche $R_4^{-}$ et des rectangles à droite $R_4^{+}$, puis leur moyenne (qui donne la méthode des trapèzes $T_4$).

---

## II. Formules d'approximation numérique

On découpe $[a ; b]$ en $n$ intervalles égaux de pas $h = \dfrac{b - a}{n}$, avec $x_k = a + k h$ ($0 \le k \le n$) :
- **Rectangles à gauche :** $R_n^{-} = h \sum_{k=0}^{n-1} f(x_k)$.
- **Rectangles à droite :** $R_n^{+} = h \sum_{k=1}^{n} f(x_k)$.
  *(Si $f$ est monotone sur $[a ; b]$, l'intégrale $I$ est encadrée entre $R_n^{-}$ et $R_n^{+}$, avec une erreur $|I - R_n^{\pm}| \le \dfrac{b - a}{n}|f(b) - f(a)|$.)*
- **Méthode des trapèzes :** Moyenne des deux :
  $$T_n = \dfrac{R_n^{-} + R_n^{+}}{2} = h\left(\dfrac{f(a) + f(b)}{2} + \sum_{k=1}^{n-1} f(x_k)\right)$$

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Encadrement de $\ln(2) = \displaystyle\int_{1}^{2} \dfrac{dt}{t}$
On découpe $[1 ; 2]$ en $n = 4$ intervalles égaux ($h = 0{,}25$ ; points $1 ; 1{,}25 ; 1{,}5 ; 1{,}75 ; 2$).
1. Calculer $R_4^{+}$ et $R_4^{-}$ pour $f(t) = \dfrac{1}{t}$ (décroissante sur $[1 ; 2]$) et en déduire un encadrement de $\ln(2)$.
2. Calculer l'approximation $T_4$ par la méthode des trapèzes (à $10^{-3}$ près).

**Corrigé :**
1. Comme $f$ est décroissante, $R_4^{+} \le \ln(2) \le R_4^{-}$ :
   - $R_4^{+} = \dfrac{1}{4}\left(\dfrac{1}{1{,}25} + \dfrac{1}{1{,}5} + \dfrac{1}{1{,}75} + \dfrac{1}{2}\right) = \dfrac{1}{4}(0{,}8 + 0{,}667 + 0{,}571 + 0{,}5) \approx 0{,}635$.
   - $R_4^{-} = \dfrac{1}{4}\left(1 + 0{,}8 + 0{,}667 + 0{,}571\right) \approx 0{,}760$.
   D'où $0{,}635 \le \ln(2) \le 0{,}760$.
2. $T_4 = \dfrac{0{,}635 + 0{,}760}{2} \approx 0{,}697$ (valeur exacte $\ln 2 \approx 0{,}693$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour une fonction $f$ **croissante** sur $[a ; b]$, la méthode des rectangles à gauche $R_n^{-}$ fournit :  
A. Une valeur approchée par excès ($R_n^{-} \ge I$)  
B. Une valeur approchée par défaut ($R_n^{-} \le I$)  
C. La valeur exacte toujours  
D. $0$  
*Réponse correcte :* B — *Explication :* Sur chaque $[x_k ; x_{k+1}]$, $f(x_k) \le f(x)$ donc le rectangle est sous la courbe.

**Question 2 :** L'approximation des trapèzes $T_n$ est égale à :  
A. $R_n^{+} - R_n^{-}$  
B. $\dfrac{R_n^{-} + R_n^{+}}{2}$  
C. $R_n^{-} \times R_n^{+}$  
D. $\dfrac{R_n^{-}}{n}$  
*Réponse correcte :* B — *Explication :* C'est la demi-somme des sommes de rectangles à gauche et à droite.
