# SÉQUENCE 5 : SUITES NUMÉRIQUES (PARTIE A : SUITES ARITHMÉTIQUES ET GÉOMÉTRIQUES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Reconnaître une suite arithmétique** ($u_{n+1} = u_n + r$) et une **suite géométrique** ($v_{n+1} = q \cdot v_n$).
2. **Exprimer le terme général** $u_n$ ou $v_n$ en fonction de $n$ à partir du premier terme.
3. **Calculer la somme de termes consécutifs** d'une suite arithmétique ou géométrique.

---

## I. Activité préparatoire
Une bibliothèque scolaire à **Mouila** possède $500$ livres en 2026 ($u_0 = 500$) et achète $40$ livres neufs chaque année.
1. Calculer le nombre de livres $u_1$, $u_2$ et $u_3$ les trois années suivantes.
2. Quelle est la nature de la suite $(u_n)$ ? Exprimer $u_n$ en fonction de $n$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Suites arithmétiques
Une suite $(u_n)$ est **arithmétique** de raison $r \in \mathbb{R}$ si pour tout $n$, $u_{n+1} = u_n + r$.
- **Terme général :** $u_n = u_0 + n r$, ou plus généralement $u_n = u_p + (n - p) r$.
- **Somme de termes consécutifs :**
  $$S = \text{Nombre de termes} \times \dfrac{\text{Premier terme} + \text{Dernier terme}}{2}$$
  *(Nombre de termes de $u_p$ à $u_n$ : $n - p + 1$.)*

### B. Suites géométriques
Une suite $(v_n)$ est **géométrique** de raison $q \in \mathbb{R}$ si pour tout $n$, $v_{n+1} = q \cdot v_n$.
- **Terme général :** $v_n = v_0 \cdot q^n$, ou plus généralement $v_n = v_p \cdot q^{n - p}$.
- **Somme de termes consécutifs ($q \neq 1$) :**
  $$S = \text{Premier terme} \times \dfrac{1 - q^{\text{Nombre de termes}}}{1 - q}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Suite arithmétique et somme
Soit $(u_n)$ une suite arithmétique telle que $u_0 = 4$ et $r = 3$.
1. Calculer $u_{10}$.
2. Calculer la somme $S = u_0 + u_1 + \dots + u_{10}$.

**Corrigé :**
1. $u_{10} = u_0 + 10r = 4 + 10 \times 3 = 34$.
2. Il y a $10 - 0 + 1 = 11$ termes :
   $$S = 11 \times \dfrac{u_0 + u_{10}}{2} = 11 \times \dfrac{4 + 34}{2} = 11 \times 19 = 209$$

### Exercice 2 : Suite géométrique et somme
Soit $(v_n)$ géométrique de premier terme $v_0 = 2$ et de raison $q = 3$. Calculer $v_4$ et $S = v_0 + v_1 + v_2 + v_3 + v_4$.

**Corrigé :**
$v_4 = 2 \times 3^{4} = 2 \times 81 = 162$.
Il y a $5$ termes :
$$S = 2 \times \dfrac{1 - 3^{5}}{1 - 3} = 2 \times \dfrac{1 - 243}{-2} = 242$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $(u_n)$ est arithmétique avec $u_1 = 5$ et $r = -2$, alors $u_6$ vaut :  
A. $-5$  
B. $-7$  
C. $15$  
D. $-3$  
*Réponse correcte :* A — *Explication :* $u_6 = u_1 + 5r = 5 + 5(-2) = -5$.

**Question 2 :** Si $(v_n)$ est géométrique avec $v_0 = 10$ et $q = 0{,}5$, alors $v_3$ vaut :  
A. $2{,}5$  
B. $1{,}25$  
C. $5$  
D. $11{,}5$  
*Réponse correcte :* B — *Explication :* $v_3 = 10 \times 0{,}5^{3} = 10 \times 0{,}125 = 1{,}25$.
