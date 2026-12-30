# SÉQUENCE 11 : SUITES NUMÉRIQUES (PARTIE A : GÉNÉRALITÉS, ARITHMÉTIQUES ET GÉOMÉTRIQUES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Définir une suite numérique** de façon explicite ($u_n = f(n)$) ou par récurrence ($u_{n+1} = g(u_n)$).
2. **Étudier le sens de variation** d'une suite (signe de $u_{n+1} - u_n$ ou comparaison de $\dfrac{u_{n+1}}{u_n}$ à $1$).
3. **Maîtriser les suites arithmétiques et géométriques** : terme général et somme des termes consécutifs.

---

## I. Activité préparatoire
Un opérateur téléphonique à Libreville propose un forfait mensuel de $10\,000\text{ FCFA}$ qui augmente chaque année de $500\text{ FCFA}$ (modèle A) ou de $5\,\%$ (modèle B).
1. Calculer le tarif les trois premières années pour chacun des deux modèles.
2. Exprimer le tarif de l'année $n$ en fonction de celui de l'année $n - 1$ dans chaque cas.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Modes de génération et monotonie
Une suite numérique $(u_n)_{n \in \mathbb{N}}$ est une fonction définie sur $\mathbb{N}$ (ou à partir d'un rang $n_0$) à valeurs dans $\mathbb{R}$.
- **Suite croissante :** $\forall n \ge n_0,\; u_{n+1} - u_n \ge 0$.
- **Suite décroissante :** $\forall n \ge n_0,\; u_{n+1} - u_n \le 0$.
- Si $u_n > 0$ pour tout $n$, $(u_n)$ est croissante si et seulement si $\dfrac{u_{n+1}}{u_n} \ge 1$.

### 2. Suites arithmétiques
- **Définition :** $\forall n \in \mathbb{N},\; u_{n+1} = u_n + r$ ($r$ est la **raison**).
- **Terme général :** $u_n = u_0 + nr$ et plus généralement $u_n = u_p + (n - p)r$.
- **Somme des termes :**
  $$S = \text{nombre de termes} \times \dfrac{\text{premier terme} + \text{dernier terme}}{2}$$
  En particulier, $1 + 2 + \dots + n = \dfrac{n(n + 1)}{2}$.

### 3. Suites géométriques
- **Définition :** $\forall n \in \mathbb{N},\; u_{n+1} = q \cdot u_n$ ($q$ est la **raison**).
- **Terme général :** $u_n = u_0 \cdot q^{n}$ et plus généralement $u_n = u_p \cdot q^{n - p}$.
- **Somme des termes (pour $q \neq 1$) :**
  $$S = \text{premier terme} \times \dfrac{1 - q^{\text{nombre de termes}}}{1 - q}$$
  En particulier, $1 + q + q^{2} + \dots + q^{n} = \dfrac{1 - q^{n+1}}{1 - q}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $(u_n)$ la suite arithmétique telle que $u_3 = 11$ et $u_7 = 23$. Déterminer sa raison $r$, son premier terme $u_0$, puis calculer $S = u_0 + u_1 + \dots + u_{10}$.  
**Corrigé :**  
$u_7 - u_3 = (7 - 3)r \Rightarrow 23 - 11 = 4r \Rightarrow r = 3$.  
$u_0 = u_3 - 3r = 11 - 9 = 2$.  
$u_{10} = 2 + 10 \times 3 = 32$.  
Il y a $11$ termes de $u_0$ à $u_{10}$ : $S = 11 \times \dfrac{2 + 32}{2} = 11 \times 17 = 187$.

**Exercice 2 :** Soit $(v_n)$ géométrique de premier terme $v_0 = 5$ et de raison $q = 2$. Calculer $v_6$ et $T = v_0 + v_1 + \dots + v_6$.  
**Corrigé :**  
$v_6 = 5 \times 2^{6} = 5 \times 64 = 320$.  
$T = 5 \times \dfrac{1 - 2^{7}}{1 - 2} = 5 \times (128 - 1) = 635$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Soit $u_n = 3n - 4$. La suite $(u_n)$ est :  
A. Géométrique de raison $3$  
B. Arithmétique de raison $3$  
C. Arithmétique de raison $-4$  
D. Ni arithmétique ni géométrique  
*Réponse correcte :* B — $u_{n+1} - u_n = 3(n + 1) - 4 - (3n - 4) = 3$.

**Question 2 :** Si $(u_n)$ est arithmétique avec $u_2 = 5$ et $r = -2$, alors $u_5$ vaut :  
A. $-1$  
B. $1$  
C. $-5$  
D. $11$  
*Réponse correcte :* A — $u_5 = u_2 + 3r = 5 + 3(-2) = -1$.

**Question 3 :** Si $(v_n)$ est géométrique de raison $q = \dfrac{1}{2}$ et $v_0 = 16$, alors $v_4$ vaut :  
A. $2$  
B. $1$  
C. $4$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — $v_4 = 16 \times \left(\dfrac{1}{2}\right)^{4} = \dfrac{16}{16} = 1$.

**Question 4 :** La somme $1 + 2 + 3 + \dots + 20$ vaut :  
A. $200$  
B. $210$  
C. $220$  
D. $190$  
*Réponse correcte :* B — $\dfrac{20 \times 21}{2} = 210$.

**Question 5 :** Pour étudier la monotonie de $u_n = n^{2} - 4n$, on calcule :  
A. $u_{n+1} - u_n = 2n - 3$  
B. $u_{n+1} - u_n = 2n + 1$  
C. $u_{n+1} - u_n = -4$  
D. $u_{n+1} + u_n$  
*Réponse correcte :* A — $(n+1)^{2} - 4(n+1) - (n^{2} - 4n) = 2n - 3$.

**Question 6 :** La somme $1 + 3 + 3^{2} + 3^{3} + 3^{4}$ vaut :  
A. $120$  
B. $121$  
C. $81$  
D. $242$  
*Réponse correcte :* B — $\dfrac{1 - 3^{5}}{1 - 3} = \dfrac{243 - 1}{2} = 121$.

**Question 7 :** Une suite géométrique à termes positifs de raison $q \in ]0 ; 1[$ est :  
A. Croissante  
B. Constante  
C. Décroissante  
D. Alternée  
*Réponse correcte :* C — Comme $0 < q < 1$ et $u_n > 0$, $u_{n+1} = q u_n < u_n$.

**Question 8 :** Soit $u_0 = 2$ et $u_{n+1} = 2u_n + 1$. Que vaut $u_3$ ?  
A. $7$  
B. $11$  
C. $15$  
D. $23$  
*Réponse correcte :* D — $u_1 = 5$, $u_2 = 11$, $u_3 = 23$.
