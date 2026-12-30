# SÉQUENCE 16 : ARITHMÉTIQUE (PARTIE A : DIVISION EUCLIDIENNE, PGCD, NOMBRES PREMIERS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Effectuer la division euclidienne** dans $\mathbb{N}$ ($a = bq + r$ avec $0 \le r < b$) et utiliser la notion de divisibilité.
2. **Calculer le PGCD** de deux entiers par l'algorithme d'Euclide et caractériser deux entiers **premiers entre eux**.
3. **Tester si un entier est premier** et décomposer un entier en produit de facteurs premiers.

---

## I. Activité préparatoire
Un commerçant à **Franceville** souhaite répartir $252$ cahiers et $180$ stylos en paquets identiques sans aucun reste.
1. Quel est le nombre maximal de paquets identiques qu'il peut constituer ?
2. Quelle sera la composition de chaque paquet ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Division euclidienne et divisibilité dans $\mathbb{N}$
- **Théorème :** Pour tout entier naturel $a \in \mathbb{N}$ et tout entier naturel non nul $b \in \mathbb{N}^{*}$, il existe un **unique** couple d'entiers $(q ; r)$ tel que :
  $$a = bq + r \qquad \text{avec } 0 \le r < b$$
  $q$ est le **quotient** et $r$ est le **reste**.
- **Divisibilité :** $b$ divise $a$ (noté $b \mid a$) si et seulement si le reste de la division euclidienne de $a$ par $b$ est $r = 0$, soit $a = bq$.

### B. PGCD et algorithme d'Euclide
- Le **PGCD** de deux entiers non nuls $a$ et $b$, noté $\text{PGCD}(a, b)$, est le plus grand diviseur commun à $a$ et $b$.
- **Algorithme d'Euclide :** Si $a = bq + r$ ($0 < r < b$), alors $\text{PGCD}(a, b) = \text{PGCD}(b, r)$. Le PGCD est le **dernier reste non nul** dans les divisions successives.
- **Nombres premiers entre eux :** $a$ et $b$ sont **premiers entre eux** si $\text{PGCD}(a, b) = 1$.

### C. Nombres premiers et décomposition
- Un entier naturel $p \ge 2$ est **premier** s'il admet exactement deux diviseurs positifs : $1$ et $p$.
- **Test de primalité :** Un entier $n \ge 2$ qui n'est divisible par aucun nombre premier $p$ tel que $p \le \sqrt{n}$ est premier.
- **Théorème fondamental de l'arithmétique :** Tout entier $n \ge 2$ se décompose de façon **unique** (à l'ordre des facteurs près) en produit de facteurs premiers.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Algorithme d'Euclide et fraction irréductible
1. Calculer $\text{PGCD}(840, 396)$ par l'algorithme d'Euclide.
2. En déduire la forme irréductible de $\dfrac{396}{840}$.

### Exercice 2 : Test de primalité et décomposition
1. Le nombre $211$ est-il premier ? Justifier en listant les nombres premiers à tester.
2. Décomposer $540$ en produit de facteurs premiers et déterminer le nombre de ses diviseurs positifs.

---

## Corrigés détaillés

### Exercice 1
1. $840 = 396 \times 2 + 48$ ; $396 = 48 \times 8 + 12$ ; $48 = 12 \times 4 + 0$.  
   Le dernier reste non nul est $12$, donc $\text{PGCD}(840, 396) = 12$.
2. $\dfrac{396}{840} = \dfrac{396 \div 12}{840 \div 12} = \dfrac{33}{70}$.

### Exercice 2
1. $\sqrt{211} \approx 14{,}5$. Les nombres premiers $\le 14$ sont $2, 3, 5, 7, 11, 13$. Aucun ne divise $211$ ($211 = 7 \times 30 + 1$, $211 = 11 \times 19 + 2$, $211 = 13 \times 16 + 3$). Donc $211$ est **premier**.
2. $540 = 2^{2} \times 3^{3} \times 5^{1}$. Le nombre de diviseurs positifs est $(2 + 1)(3 + 1)(1 + 1) = 3 \times 4 \times 2 = 24$ diviseurs.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans la division euclidienne de $137$ par $15$, le reste vaut :  
A. $9$  
B. $2$  
C. $17$  
D. $12$  
*Réponse correcte :* B — $137 = 15 \times 9 + 2$ avec $0 \le 2 < 15$.

**Question 2 :** Quel est le seul nombre premier pair ?  
A. $0$  
B. $1$  
C. $2$  
D. $4$  
*Réponse correcte :* C — $1$ n'est pas premier (un seul diviseur) ; $2$ a deux diviseurs ($1$ et $2$).

**Question 3 :** Deux entiers $a$ et $b$ sont premiers entre eux lorsque :  
A. $a$ et $b$ sont premiers  
B. $\text{PGCD}(a, b) = 1$  
C. $a$ divise $b$  
D. $a + b$ est premier  
*Réponse correcte :* B — Définition de la coprimalité.

**Question 4 :** Que vaut $\text{PGCD}(45, 75)$ ?  
A. $5$  
B. $15$  
C. $3$  
D. $225$  
*Réponse correcte :* B — $75 = 45 \times 1 + 30$, $45 = 30 \times 1 + 15$, $30 = 15 \times 2 + 0$.

**Question 5 :** Pour tester si $197$ est premier, on teste les diviseurs premiers jusqu'à :  
A. $197$  
B. $98$  
C. $13$ (car $\sqrt{197} \approx 14{,}03$)  
D. $7$  
*Réponse correcte :* C — On teste jusqu'à $\lfloor \sqrt{197} \rfloor = 14$, soit $p \le 13$.

**Question 6 :** La décomposition en facteurs premiers de $72$ est :  
A. $8 \times 9$  
B. $2^{3} \times 3^{2}$  
C. $2^{2} \times 3^{3}$  
D. $2^{4} \times 3$  
*Réponse correcte :* B — $8 \times 9 = 2^{3} \times 3^{2}$.

**Question 7 :** Combien de diviseurs positifs possède $p^{2} \times q$ (avec $p, q$ premiers distincts) ?  
A. $3$  
B. $4$  
C. $6$  
D. $5$  
*Réponse correcte :* C — $(2 + 1)(1 + 1) = 6$.

**Question 8 :** Dans $a = bq + r$, si $r = 12$ et $b = 10$, l'écriture :  
A. Est une division euclidienne valide  
B. N'est pas une division euclidienne car $r \ge b$  
C. Donne $q$ comme reste  
D. Signifie que $10$ divise $a$  
*Réponse correcte :* B — Le reste doit vérifier $0 \le r < b$.
