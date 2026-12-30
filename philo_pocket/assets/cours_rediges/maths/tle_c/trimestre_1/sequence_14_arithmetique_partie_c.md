# SÉQUENCE 14 : ARITHMÉTIQUE (PARTIE C : CONGRUENCES MODULO $n$)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir la congruence modulo $n$** ($a \equiv b\;[n] \Longleftrightarrow n \mid (a - b)$) et la relier au reste de la division euclidienne.
2. **Appliquer la compatibilité avec l'addition, la multiplication et les puissances** pour déterminer des restes de grandes puissances, des critères de divisibilité et résoudre des équations dans $\mathbb{Z}/n\mathbb{Z}$.

---

## I. Activité préparatoire
1. Calculer les restes de la division euclidienne de $2^{0}, 2^{1}, 2^{2}, 2^{3}, 2^{4}$ par $5$.
2. En déduire le reste de $2^{2026}$ dans la division euclidienne par $5$.

---

## II. Cours structuré et Savoirs fondamentaux

Soit $n \in \mathbb{N}^{*}$ ($n \ge 2$). Deux entiers relatifs $a$ et $b$ sont **congrus modulo $n$** (noté $a \equiv b\;[n]$) si $n$ divise $a - b$ (ou de manière équivalente, s'ils ont le **même reste** dans la division euclidienne par $n$).
- **Propriétés :**
  - Réflexivité ($a \equiv a\;[n]$), symétrie, transitivité.
  - **Compatibilité avec $+$ et $\times$ :** Si $a \equiv b\;[n]$ et $c \equiv d\;[n]$, alors :
    $$a + c \equiv b + d\;[n], \qquad a - c \equiv b - d\;[n], \qquad ac \equiv bd\;[n], \qquad \forall k \in \mathbb{N},\; a^k \equiv b^k\;[n]$$
  - *Attention :* On ne simplifie **pas** toujours une congruence par $c$ ($ac \equiv bc\;[n] \not\Rightarrow a \equiv b\;[n]$ sauf si $\text{PGCD}(c, n) = 1$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Restes de puissances et divisibilité
1. Déterminer le reste de $3^{100}$ modulo $7$.
2. Montrer que pour tout $n \in \mathbb{N}$, $5^{2n} - 1$ est divisible par $24$ (et par $8$).

**Corrigé :**
1. Calculons les premières puissances de $3$ modulo $7$ :
   $3^{1} \equiv 3\;[7]$, $3^{2} = 9 \equiv 2\;[7]$, $3^{3} \equiv 6 \equiv -1\;[7]$, donc $3^{6} \equiv (-1)^{2} = 1\;[7]$.
   Division euclidienne de $100$ par $6$ : $100 = 6 \times 16 + 4$.
   Ainsi $3^{100} = (3^{6})^{16} \times 3^{4} \equiv 1^{16} \times (3^{3} \times 3) \equiv (-1) \times 3 = -3 \equiv 4\;[7]$.
   Le reste est **$4$**.
2. $5^{2n} = (5^{2})^{n} = 25^{n}$. Or $25 \equiv 1\;[24]$, donc $25^{n} \equiv 1^{n} = 1\;[24]$, soit $5^{2n} - 1 \equiv 0\;[24]$. Donc $24 \mid (5^{2n} - 1)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel est le reste de la division euclidienne de $17^{2027}$ par $5$ ?  
A. $1$  
B. $2$  
C. $3$  
D. $4$  
*Réponse correcte :* C — *Explication :* $17 \equiv 2\;[5]$, $2^{4} = 16 \equiv 1\;[5]$, et $2027 = 4 \times 506 + 3$, donc $2^{2027} \equiv 2^{3} = 8 \equiv 3\;[5]$.

**Question 2 :** L'entier $n$ vérifiant $2n \equiv 1\;[5]$ est congru modulo $5$ à :  
A. $1$  
B. $2$  
C. $3$  
D. $4$  
*Réponse correcte :* C — *Explication :* $2 \times 3 = 6 \equiv 1\;[5]$.
