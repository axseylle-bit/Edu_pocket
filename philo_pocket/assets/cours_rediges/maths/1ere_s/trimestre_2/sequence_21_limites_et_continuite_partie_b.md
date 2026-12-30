# SÉQUENCE 21 : LIMITES ET CONTINUITÉ (PARTIE B : THÉORÈME DES VALEURS INTERMÉDIAIRES ET PROLONGEMENT)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Appliquer le théorème des valeurs intermédiaires (TVI)** et son corollaire (cas strictement monotone) pour justifier l'existence et l'unicité d'une solution à $f(x) = k$.
2. **Encadrer une solution** par dichotomie ou balayage.
3. **Prolonger par continuité** une fonction en un point où elle admet une limite finie.

---

## I. Activité préparatoire
Soit $f(x) = x^{3} + x - 3$ sur $[1 ; 2]$.
1. Calculer $f(1)$ et $f(2)$.
2. La fonction $f$ est-elle continue et strictement croissante sur $[1 ; 2]$ ?
3. Pourquoi l'équation $f(x) = 0$ admet-elle une unique solution $\alpha \in ]1 ; 2[$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Théorème des valeurs intermédiaires (TVI)
- **Énoncé :** Si $f$ est **continue** sur $[a ; b]$, alors pour tout réel $k$ compris entre $f(a)$ et $f(b)$, il existe **au moins un** réel $c \in [a ; b]$ tel que $f(c) = k$.
- **Corollaire (bijection) :** Si de plus $f$ est **strictement monotone** sur $[a ; b]$, alors ce réel $c$ est **unique**.
- *Cas particulier :* Si $f$ est continue et strictement monotone sur $[a ; b]$ et si $f(a) \times f(b) < 0$ (changement de signe), l'équation $f(x) = 0$ admet une **unique solution** sur $]a ; b[$.

### 2. Encadrement par dichotomie
Pour encadrer $\alpha \in ]a ; b[$ vérifiant $f(\alpha) = 0$ :
On calcule le milieu $m = \dfrac{a + b}{2}$ et le signe de $f(m)$ :
- Si $f(a)$ et $f(m)$ sont de signes contraires, $\alpha \in ]a ; m[$.
- Sinon, $\alpha \in ]m ; b[$.

### 3. Prolongement par continuité
Si $f$ n'est pas définie en $x_0$ mais que $\lim_{x \to x_0} f(x) = L \in \mathbb{R}$ (finie), alors la fonction $g$ définie par $g(x) = f(x)$ pour $x \neq x_0$ et $g(x_0) = L$ est continue en $x_0$ : c'est le **prolongement par continuité** de $f$ en $x_0$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Montrer que $x^{3} + 2x - 5 = 0$ admet une unique solution $\alpha$ sur $[1 ; 2]$, puis encadrer $\alpha$ à $0{,}5$ près.  
**Corrigé :**  
$f(x) = x^{3} + 2x - 5$ est polynomiale donc continue sur $[1 ; 2]$. Pour $1 \le x < y \le 2$, $x^{3} < y^{3}$ et $2x < 2y$, donc $f$ est strictement croissante.  
$f(1) = -2 < 0$ et $f(2) = 7 > 0$. D'après le corollaire du TVI, $f(x) = 0$ admet une unique solution $\alpha \in ]1 ; 2[$.  
Milieu $1{,}5$ : $f(1{,}5) = 3{,}375 + 3 - 5 = 1{,}375 > 0$. Comme $f(1) < 0 < f(1{,}5)$, on a $1 < \alpha < 1{,}5$.

**Exercice 2 :** La fonction $f(x) = \dfrac{x^{2} - 1}{x - 1}$ est-elle prolongeable par continuité en $1$ ?  
**Corrigé :** Pour $x \neq 1$, $f(x) = x + 1 \xrightarrow[x \to 1]{} 2$. La limite est finie, donc $f$ est prolongeable par continuité en $1$ en posant $g(1) = 2$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour appliquer le TVI à $f$ sur $[a ; b]$, la condition indispensable est que $f$ soit :  
A. Positive sur $[a ; b]$  
B. Continue sur $[a ; b]$  
C. Dérivable sur $[a ; b]$  
D. Paire  
*Réponse correcte :* B — La continuité est l'hypothèse fondamentale du TVI.

**Question 2 :** Pour garantir l'unicité de la solution dans le TVI, on ajoute l'hypothèse que $f$ est :  
A. Bornée  
B. Strictement monotone  
C. Périodique  
D. Croissante au sens large  
*Réponse correcte :* B — La stricte monotonie assure l'unicité.

**Question 3 :** Si $f$ est continue sur $[2 ; 5]$ avec $f(2) = -3$ et $f(5) = 4$, alors $f(x) = 0$ admet sur $[2 ; 5]$ :  
A. Aucune solution  
B. Au moins une solution  
C. Exactement deux solutions  
D. Une infinité de solutions  
*Réponse correcte :* B — $0$ est compris entre $-3$ et $4$, donc il existe au moins une solution.

**Question 4 :** L'image d'un intervalle $[a ; b]$ par une fonction continue est :  
A. Toujours $[f(a) ; f(b)]$  
B. Un intervalle fermé borné $[m ; M]$  
C. Un ensemble fini  
D. Toujours $\mathbb{R}$  
*Réponse correcte :* B — L'image d'un segment par une fonction continue est un segment $[m ; M]$.

**Question 5 :** Dans la méthode de dichotomie sur $[1 ; 2]$, le premier test s'effectue en :  
A. $1{,}25$  
B. $1{,}5$  
C. $1{,}75$  
D. $1{,}1$  
*Réponse correcte :* B — On coupe l'intervalle en deux au milieu $\dfrac{1 + 2}{2} = 1{,}5$.

**Question 6 :** Une fonction $f$ est prolongeable par continuité en $x_0$ si :  
A. $\lim_{x \to x_0} f(x) = +\infty$  
B. $\lim_{x \to x_0} f(x)$ est un réel fini $L$  
C. $f(x_0) = 0$  
D. $f$ est impaire  
*Réponse correcte :* B — Il faut une limite finie en $x_0$.

**Question 7 :** Soit $f$ continue et strictement décroissante sur $[0 ; 4]$ avec $f(0) = 5$ et $f(4) = -1$. Combien de solutions a $f(x) = 2$ sur $[0 ; 4]$ ?  
A. $0$  
B. $1$  
C. $2$  
D. On ne peut pas savoir  
*Réponse correcte :* B — $2 \in [-1 ; 5]$ et $f$ est continue et strictement décroissante, donc solution unique.

**Question 8 :** La fonction $f(x) = \dfrac{1}{x}$ en $0$ :  
A. Est prolongeable par continuité en posant $g(0) = 0$  
B. N'est pas prolongeable par continuité en $0$  
C. Est continue en $0$  
D. Vaut $1$ en $0$  
*Réponse correcte :* B — Ses limites en $0^{+}$ et $0^{-}$ sont infinies ($\pm\infty$).
