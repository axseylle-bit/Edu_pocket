# SÉQUENCE 34 : DÉNOMBREMENT (PARTIE B : PROPRIÉTÉS DES $C_n^p$ ET BINÔME DE NEWTON)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Démontrer et appliquer les propriétés des combinaisons** (symétrie, formule de Pascal, formule du comité $k \dbinom{n}{k} = n \dbinom{n-1}{k-1}$).
2. **Maîtriser le développement du binôme de Newton** $(a + b)^n$ et l'utiliser pour calculer des sommes de coefficients binomiaux (et des sommes avec dérivées).

---

## I. Activité préparatoire
1. Développer $(1 + x)^n$ par la formule du binôme de Newton.
2. En dérivant par rapport à $x$, puis en posant $x = 1$, calculer $\sum_{k=1}^{n} k \dbinom{n}{k}$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Propriétés de $\dbinom{n}{p}$ :**
  - $\dbinom{n}{0} = \dbinom{n}{n} = 1$ ; $\dbinom{n}{p} = \dbinom{n}{n - p}$.
  - **Pascal :** $\dbinom{n}{p} = \dbinom{n - 1}{p - 1} + \dbinom{n - 1}{p}$ ($1 \le p \le n - 1$).
  - **Absorption :** $p\dbinom{n}{p} = n\dbinom{n - 1}{p - 1}$ ($1 \le p \le n$).
- **Binôme de Newton :**
  $$(a + b)^n = \sum_{k=0}^{n} \dbinom{n}{k} a^{n-k} b^k$$
  - Pour $a = b = 1$ : $\sum_{k=0}^{n} \dbinom{n}{k} = 2^n$.
  - Pour $a = 1, b = -1$ ($n \ge 1$) : $\sum_{k=0}^{n} (-1)^k \dbinom{n}{k} = 0$ (autant de parties à cardinal pair que de parties à cardinal impair, soit $2^{n-1}$ chacune).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Sommes binomiales et dénombrement
1. Calculer $\sum_{k=0}^{n} \dbinom{n}{k} 2^k$.
2. Combien de chemins de longueur $7$ vont de $(0 ; 0)$ à $(4 ; 3)$ dans un quadrillage en ne se déplaçant que d'une unité vers la droite ou vers le haut ?

**Corrigé :**
1. En posant $a = 1$ et $b = 2$ dans le binôme de Newton :
   $$\sum_{k=0}^{n} \dbinom{n}{k} 1^{n-k} 2^k = (1 + 2)^n = 3^n$$
2. Chaque chemin comporte $4 + 3 = 7$ pas, dont exactement $4$ pas vers la droite (et $3$ vers le haut). Choisir un chemin revient à choisir les $4$ emplacements des pas vers la droite parmi $7$ :
   $$\dbinom{7}{4} = \dbinom{7}{3} = \dfrac{7 \times 6 \times 5}{6} = 35\text{ chemins.}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout entier $n \ge 1$, la somme $\sum_{k=0}^{n} (-1)^k \dbinom{n}{k}$ vaut :  
A. $2^n$  
B. $1$  
C. $0$  
D. $-1$  
*Réponse correcte :* C — *Explication :* $(1 - 1)^n = 0^n = 0$.

**Question 2 :** Le coefficient de $x^{2}$ dans le développement de $(2x - 3)^{4}$ est :  
A. $216$  
B. $54$  
C. $-216$  
D. $36$  
*Réponse correcte :* A — *Explication :* $\dbinom{4}{2}(2x)^{2}(-3)^{2} = 6 \times 4x^{2} \times 9 = 216x^{2}$.
