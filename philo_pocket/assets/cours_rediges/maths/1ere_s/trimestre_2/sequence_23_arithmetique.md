# SÉQUENCE 23 : ARITHMÉTIQUE (MULTIPLES, DIVISEURS, PGCD, ALGORITHME D'EUCLIDE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Maîtriser la divisibilité** dans $\mathbb{Z}$ et la division euclidienne.
2. **Calculer le PGCD** de deux entiers à l'aide de l'algorithme d'Euclide et reconnaître deux entiers premiers entre eux.
3. **Utiliser le théorème de Bézout et le théorème de Gauss** dans des problèmes simples de divisibilité.

---

## I. Activité préparatoire
Un commerçant dispose de $168$ mangues et $120$ ananas. Il souhaite constituer le plus grand nombre possible de paniers identiques en utilisant tous les fruits.
1. Quel nombre maximal de paniers peut-il réaliser ?
2. Quelle sera la composition de chaque panier ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Divisibilité et division euclidienne
- Soient $a, b \in \mathbb{Z}$ ($b \neq 0$). On dit que $b$ **divise** $a$ (noté $b \mid a$) s'il existe $k \in \mathbb{Z}$ tel que $a = bk$.
- **Division euclidienne :** Pour tout $a \in \mathbb{Z}$ et $b \in \mathbb{N}^{*}$, il existe un unique couple $(q ; r) \in \mathbb{Z} \times \mathbb{N}$ tel que :
  $$a = bq + r \quad \text{avec } 0 \le r < b$$

### 2. PGCD et algorithme d'Euclide
- Le **PGCD** (Plus Grand Commun Diviseur) de deux entiers non nuls $a$ et $b$ est noté $\text{PGCD}(a ; b)$.
- **Algorithme d'Euclide :** Si $a = bq + r$ avec $0 < r < b$, alors $\text{PGCD}(a ; b) = \text{PGCD}(b ; r)$. Le PGCD est le **dernier reste non nul** des divisions euclidiennes successives.
- **Entiers premiers entre eux :** $a$ et $b$ sont premiers entre eux si $\text{PGCD}(a ; b) = 1$.

### 3. Théorèmes fondamentaux
- **Théorème de Bézout :** $a$ et $b$ sont premiers entre eux si et seulement si il existe $u, v \in \mathbb{Z}$ tels que $au + bv = 1$.
- **Théorème de Gauss :** Si $a \mid bc$ et $\text{PGCD}(a ; b) = 1$, alors $a \mid c$.
- **PPCM :** $\text{PGCD}(a ; b) \times \text{PPCM}(a ; b) = |ab|$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\text{PGCD}(462 ; 195)$ par l'algorithme d'Euclide.  
**Corrigé :**  
$462 = 195 \times 2 + 72$  
$195 = 72 \times 2 + 51$  
$72 = 51 \times 1 + 21$  
$51 = 21 \times 2 + 9$  
$21 = 9 \times 2 + 3$  
$9 = 3 \times 3 + 0$.  
Le dernier reste non nul est $3$, donc $\text{PGCD}(462 ; 195) = 3$.

**Exercice 2 :** Résoudre dans $\mathbb{Z}$ l'équation $7x = 5y$.  
**Corrigé :** $7 \mid 5y$. Or $\text{PGCD}(7 ; 5) = 1$. D'après le théorème de Gauss, $7 \mid y$, donc il existe $k \in \mathbb{Z}$ tel que $y = 7k$, et par suite $x = 5k$. Les solutions sont les couples $(5k ; 7k)$ avec $k \in \mathbb{Z}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans la division euclidienne de $75$ par $8$, le quotient et le reste sont :  
A. $q = 8, r = 11$  
B. $q = 9, r = 3$  
C. $q = 9, r = -3$  
D. $q = 10, r = 5$  
*Réponse correcte :* B — $75 = 8 \times 9 + 3$ avec $0 \le 3 < 8$.

**Question 2 :** Que vaut $\text{PGCD}(84 ; 36)$ ?  
A. $6$  
B. $12$  
C. $18$  
D. $4$  
*Réponse correcte :* B — $84 = 36 \times 2 + 12$ et $36 = 12 \times 3 + 0$.

**Question 3 :** Deux entiers $a$ et $b$ sont premiers entre eux si :  
A. Ce sont deux nombres premiers  
B. Leur PGCD vaut $1$  
C. Leur PPCM vaut $1$  
D. Leur différence vaut $1$  
*Réponse correcte :* B — Définition : $\text{PGCD}(a ; b) = 1$.

**Question 4 :** Si $d = \text{PGCD}(15 ; 25)$, que vaut $\text{PPCM}(15 ; 25)$ ?  
A. $75$  
B. $375$  
C. $150$  
D. $50$  
*Réponse correcte :* A — $\dfrac{15 \times 25}{5} = 75$.

**Question 5 :** Lequel de ces couples est formé de deux entiers premiers entre eux ?  
A. $(14 ; 21)$  
B. $(15 ; 28)$  
C. $(12 ; 18)$  
D. $(22 ; 33)$  
*Réponse correcte :* B — $15 = 3 \times 5$ et $28 = 2^{2} \times 7$, aucun diviseur commun autre que $1$.

**Question 6 :** D'après le théorème de Gauss, si $3 \mid 4n$, alors :  
A. $3 \mid 4$  
B. $3 \mid n$  
C. $4 \mid n$  
D. $n = 3$  
*Réponse correcte :* B — $\text{PGCD}(3 ; 4) = 1$, donc $3 \mid n$.

**Question 7 :** Si $3a + 5b = 1$ avec $a, b \in \mathbb{Z}$, alors :  
A. $\text{PGCD}(a ; b) = 1$  
B. $\text{PGCD}(3 ; 5) = 1$  
C. $a = 2$ et $b = -1$ obligatoirement  
D. $a$ et $b$ sont pairs  
*Réponse correcte :* A — D'après Bézout, comme $3a + 5b = 1$, $a$ et $b$ sont premiers entre eux (et $3$ et $5$ aussi).

**Question 8 :** Combien de diviseurs positifs possède l'entier $12$ ?  
A. $4$  
B. $5$  
C. $6$  
D. $8$  
*Réponse correcte :* C — $1, 2, 3, 4, 6, 12$ ($6$ diviseurs).
