# SÉQUENCE 40 : ENSEMBLE DES NOMBRES RÉELS (PARTIE B : APPROXIMATIONS, MAJORANTS, MINORANTS)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir les valeurs approchées** (par défaut, par excès, arrondi, troncature) d'un réel à $10^{-n}$ près.
2. **Définir la partie entière** $E(x)$ (ou $\lfloor x \rfloor$) d'un réel $x$.
3. **Identifier un majorant, un minorant, un maximum et un minimum** d'une partie non vide de $\mathbb{R}$.

---

## I. Activité préparatoire
On donne $\pi \approx 3{,}14159$.
1. Donner un encadrement de $\pi$ à $10^{-2}$ près.
2. Quel est le plus grand entier relatif inférieur ou égal à $\pi$ ? Et le plus grand entier relatif inférieur ou égal à $-2{,}3$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Partie entière et approximations décimales
- **Partie entière ($E(x)$) :** Pour tout réel $x \in \mathbb{R}$, $E(x)$ est l'unique entier relatif $n \in \mathbb{Z}$ tel que :
  $$E(x) \le x < E(x) + 1$$
  *Attention aux négatifs :* $E(-2{,}3) = -3$ (car $-3 \le -2{,}3 < -2$).
- **Approximation décimale à $10^{-n}$ près :** $a$ est une valeur approchée de $x$ à $10^{-n}$ près si $|x - a| \le 10^{-n}$.

### B. Majorants, minorants et bornes d'un ensemble $A \subset \mathbb{R}$
- $M \in \mathbb{R}$ est un **majorant** de $A$ si $\forall x \in A,\; x \le M$. Si $M \in A$, $M$ est le **maximum** de $A$.
- $m \in \mathbb{R}$ est un **minorant** de $A$ si $\forall x \in A,\; x \ge m$. Si $m \in A$, $m$ est le **minimum** de $A$.
- Si $A$ est à la fois majoré et minoré, $A$ est **borné**.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Partie entière et majorants/minorants
1. Calculer $E(4{,}8)$, $E(-0{,}7)$ et $E(5)$.
2. Soit $A = ]-2 ; 5]$. Donner deux minorants et deux majorants de $A$. $A$ admet-il un minimum ? Un maximum ?

---

## Corrigés détaillés

### Exercice 1
1. $E(4{,}8) = 4$ ; $E(-0{,}7) = -1$ ; $E(5) = 5$.
2. Minorants de $A$ : $-2$ et $-10$ (tout réel $\le -2$). Majorants de $A$ : $5$ et $8$ (tout réel $\ge 5$).  
   $A$ n'a **pas de minimum** (car $-2 \notin A$), mais son **maximum est $5$** (car $5 \in A$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut la partie entière $E(-3{,}2)$ ?  
A. $-3$  
B. $-4$  
C. $3$  
D. $-2$  
*Réponse correcte :* B — $-4 \le -3{,}2 < -3$.

**Question 2 :** L'intervalle $[1 ; 4[$ possède :  
A. Un minimum et un maximum  
B. Un minimum ($1$) et aucun maximum  
C. Un maximum ($4$) et aucun minimum  
D. Ni minimum ni maximum  
*Réponse correcte :* B — $1 \in [1 ; 4[$ est le minimum, $4 \notin [1 ; 4[$ donc pas de maximum.

**Question 3 :** Si $x$ vérifie $|x - 2{,}5| \le 0{,}1$, alors $2{,}5$ est une valeur approchée de $x$ à :  
A. $0{,}1$ près  
B. $0{,}01$ près  
C. $1$ près  
D. $2{,}5$ près  
*Réponse correcte :* A — Définition $|x - a| \le 10^{-1}$.

**Question 4 :** Tout ensemble majoré et minoré est dit :  
A. Infini  
B. Borné  
C. Ouvert  
D. Fermé  
*Réponse correcte :* B — Définition d'une partie bornée de $\mathbb{R}$.

**Question 5 :** Si $M$ est un majorant de $A$ et $M \in A$, alors $M$ est :  
A. Le minimum de $A$  
B. Le maximum de $A$  
C. La partie entière  
D. Unique mais hors de $A$  
*Réponse correcte :* B — Plus grand élément de $A$.

**Question 6 :** Pour tout $x \in \mathbb{R}$, on a toujours :  
A. $E(x) > x$  
B. $E(x) \le x < E(x) + 1$  
C. $E(x) = x$  
D. $E(-x) = -E(x)$  
*Réponse correcte :* B — Encadrement fondamental de la partie entière.

**Question 7 :** L'ensemble $\mathbb{N}$ est :  
A. Majoré et minoré  
B. Minoré par $0$, non majoré  
C. Majoré par $0$  
D. Non minoré  
*Réponse correcte :* B — Minimum $0$, pas de majorant.

**Question 8 :** L'arrondi au centième de $2{,}347$ est :  
A. $2{,}34$  
B. $2{,}35$  
C. $2{,}3$  
D. $2{,}4$  
*Réponse correcte :* B — Le chiffre des millièmes ($7 \ge 5$) entraîne l'arrondi supérieur.
