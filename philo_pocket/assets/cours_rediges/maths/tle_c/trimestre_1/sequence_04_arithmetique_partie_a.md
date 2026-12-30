# SÉQUENCE 4 : ARITHMÉTIQUE (PARTIE A : $\mathbb{N}$, $\mathbb{Z}$, ARCHIMÈDE, DIVISION EUCLIDIENNE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître les propriétés fondamentales de $\mathbb{N}$ et $\mathbb{Z}$** (bon ordre de $\mathbb{N}$, **propriété d'Archimède**, anneau $\mathbb{Z}$).
2. **Effectuer et exploiter la division euclidienne dans $\mathbb{Z}$** : $\forall (a, b) \in \mathbb{Z} \times \mathbb{Z}^{*}$, $\exists ! (q, r) \in \mathbb{Z}^{2}$ tel que $a = bq + r$ et $0 \le r < |b|$.

---

## I. Activité préparatoire
On donne $a = -37$ et $b = 5$, puis $b' = -5$.
1. Trouver l'entier relatif $q$ tel que $-37 = 5q + r$ avec $0 \le r < 5$.
2. Faire de même pour $-37 = (-5)q' + r'$ avec $0 \le r' < |-5| = 5$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Propriétés de $\mathbb{N}$ et $\mathbb{Z}$
- **Bon ordre dans $\mathbb{N}$ :** Toute partie non vide de $\mathbb{N}$ admet un plus petit élément. Toute partie non vide et majorée de $\mathbb{N}$ admet un plus grand élément.
- **Propriété d'Archimède :** Pour tous $a \in \mathbb{N}$ et $b \in \mathbb{N}^{*}$, il existe un entier $n \in \mathbb{N}$ tel que $nb > a$.
- **Relation d'ordre dans $\mathbb{Z}$ :** $(\mathbb{Z}, +, \times)$ est un anneau commutatif unitaire intègre ($ab = 0 \Rightarrow a = 0$ ou $b = 0$).

### B. Division euclidienne dans $\mathbb{Z}$
**Théorème :** Pour tout entier relatif $a \in \mathbb{Z}$ et tout entier relatif non nul $b \in \mathbb{Z}^{*}$, il existe un **unique couple $(q ; r) \in \mathbb{Z}^{2}$** tel que :
$$a = bq + r \qquad \text{et} \qquad 0 \le r < |b|$$
- $q$ est le **quotient** et $r$ est le **reste** (toujours positif ou nul : $0 \le r < |b|$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Division euclidienne dans $\mathbb{Z}$ et discussion
1. Déterminer le quotient et le reste de la division euclidienne de $-143$ par $12$, puis de $-143$ par $-12$.
2. Soit $n \in \mathbb{N}$. Déterminer, suivant les valeurs de $n$, le reste de la division euclidienne de $3n + 7$ par $n + 1$.

**Corrigé :**
1. $-143 = 12 \times (-12) + 1$ (car $0 \le 1 < 12$) : $q = -12$, $r = 1$.
   $-143 = (-12) \times 12 + 1$ (car $0 \le 1 < |-12| = 12$) : $q = 12$, $r = 1$.
2. On écrit $3n + 7 = 3(n + 1) + 4$.
   La condition $0 \le 4 < n + 1$ équivaut à $n > 3$, soit $n \ge 4$ :
   - Si $n \ge 4$ : le quotient est $3$ et le reste est $4$.
   - Si $n = 0$ : $7 = 1 \times 7 + 0$ ($q = 7, r = 0$).
   - Si $n = 1$ : $10 = 2 \times 5 + 0$ ($q = 5, r = 0$).
   - Si $n = 2$ : $13 = 3 \times 4 + 1$ ($q = 4, r = 1$).
   - Si $n = 3$ : $16 = 4 \times 4 + 0$ ($q = 4, r = 0$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans la division euclidienne de $-25$ par $4$, le couple $(q ; r)$ est :  
A. $(-6 ; -1)$  
B. $(-7 ; 3)$  
C. $(-6 ; 1)$  
D. $(7 ; 3)$  
*Réponse correcte :* B — *Explication :* $4(-7) + 3 = -28 + 3 = -25$ et $0 \le 3 < 4$.

**Question 2 :** Dans $\mathbb{Z}$, si $a = bq + r$ est une division euclidienne, le reste $r$ vérifie toujours :  
A. $0 < r < b$  
B. $0 \le r < |b|$  
C. $-|b| < r < |b|$  
D. $0 \le r \le |b|$  
*Réponse correcte :* B — *Explication :* Le reste est positif ou nul et strictement inférieur à $|b|$.
