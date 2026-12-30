# SÉQUENCE 28 : NOMBRES (PARTIE C : TD SUR LA DIVISIBILITÉ DANS $\mathbb{N}$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Utiliser la division euclidienne** ($a = bq + r$ avec $0 \le r < b$) et les **propriétés de la divisibilité** dans $\mathbb{N}$.
2. **Déterminer les diviseurs communs et le PGCD** de deux entiers par décomposition en facteurs premiers ou algorithme d'Euclide.
3. **Résoudre des exercices de divisibilité** et de recherche de chiffres manquants dans une écriture décimale.

---

## I. Activité préparatoire
On souhaite répartir $84$ cahiers et $126$ stylos en lots identiques contenant chacun le même nombre de cahiers et le même nombre de stylos, sans reste.
1. Quel est le nombre maximal de lots identiques que l'on peut constituer ?
2. Quelle sera alors la composition de chaque lot ?

---

## II. Rappels essentiels sur la divisibilité dans $\mathbb{N}$

- **Divisibilité :** $b$ divise $a$ ($b \mid a$) s'il existe $k \in \mathbb{N}$ tel que $a = bk$.
- **Propriétés :**
  - Si $d \mid a$ et $d \mid b$, alors $d \mid (a + b)$, $d \mid (a - b)$ et pour tous entiers $u, v$, $d \mid (au + bv)$.
  - Si $a \mid b$ et $b \mid c$, alors $a \mid c$.
- **Division euclidienne :** Pour $a \in \mathbb{N}$ et $b \in \mathbb{N}^{*}$, il existe un unique couple $(q ; r) \in \mathbb{N}^{2}$ tel que $a = bq + r$ avec $0 \le r < b$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Recherche de chiffres manquants
Déterminer tous les couples de chiffres $(x ; y)$ pour que le nombre $N = \overline{3x5y}$ soit divisible à la fois par $5$ et par $9$.

**Corrigé :**
- $N$ est divisible par $5$ donc son chiffre des unités $y$ vaut $0$ ou $5$.
- **Cas 1 ($y = 0$) :** La somme des chiffres vaut $3 + x + 5 + 0 = 8 + x$. Pour qu'elle soit divisible par $9$ (avec $0 \le x \le 9$), il faut $8 + x = 9 \Rightarrow x = 1$. On obtient **$3\,150$**.
- **Cas 2 ($y = 5$) :** La somme des chiffres vaut $3 + x + 5 + 5 = 13 + x$. Pour qu'elle soit divisible par $9$, il faut $13 + x = 18 \Rightarrow x = 5$. On obtient **$3\,555$**.
Les couples solutions sont $(1 ; 0)$ et $(5 ; 5)$.

### Exercice 2 : Divisibilité d'une expression
Déterminer les entiers naturels $n$ tels que $n + 2$ divise $2n + 9$.

**Corrigé :**
On écrit $2n + 9 = 2(n + 2) + 5$.
Comme $(n + 2)$ divise $2(n + 2)$, $(n + 2)$ divise $(2n + 9)$ si et seulement si $(n + 2)$ divise $5$.
Les diviseurs positifs de $5$ sont $1$ et $5$ :
- $n + 2 = 1 \Rightarrow n = -1 \notin \mathbb{N}$ (exclu) ;
- $n + 2 = 5 \Rightarrow n = 3 \in \mathbb{N}$.
L'unique solution est $n = 3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel est le reste de la division euclidienne de $147$ par $12$ ?  
A. $2$  
B. $3$  
C. $5$  
D. $12$  
*Réponse correcte :* B — *Explication :* $147 = 12 \times 12 + 3$ (avec $0 \le 3 < 12$).

**Question 2 :** Le nombre $4\,212$ est divisible par :  
A. $5$  
B. $9$ et $4$  
C. $10$  
D. $9$ mais pas $4$  
*Réponse correcte :* B — *Explication :* $4 + 2 + 1 + 2 = 9$ (divisible par $9$) et $12$ est divisible par $4$.
