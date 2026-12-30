# SÉQUENCE 26 : NOMBRES (PARTIE B : SYSTÈMES DE NUMÉRATION ET DIVISIBILITÉ EN BASE 10)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Écrire un entier naturel en base $10$** (développement polynomial selon les puissances de $10$) et en base $b$ ($b = 2$ ou $b = 8$).
2. **Convertir un nombre d'une base $b$ vers la base $10$** et réciproquement par divisions successives.
3. **Justifier et appliquer les critères de divisibilité** dans le système décimal (par $2$, $3$, $4$, $5$, $9$, $10$, $11$).

---

## I. Activité préparatoire
On écrit le nombre $2\,475 = 2 \times 10^{3} + 4 \times 10^{2} + 7 \times 10^{1} + 5 \times 10^{0}$.
1. Quel est le chiffre des centaines ? Quel est le nombre de centaines ?
2. Vérifier que $2 + 4 + 7 + 5 = 18$ est un multiple de $9$, et que $2\,475$ est divisible par $9$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Systèmes de numération (Base $10$ et base $b$)
- Tout entier naturel $N$ écrit $\overline{a_k a_{k-1} \dots a_1 a_0}^{b}$ en **base $b$** (avec $0 \le a_i < b$ et $a_k \neq 0$) vaut en base $10$ :
  $$N = a_k b^{k} + a_{k-1} b^{k-1} + \dots + a_1 b + a_0$$
- **Conversion de la base $10$ vers la base $b$ :** On effectue des **divisions euclidiennes successives par $b$** jusqu'à obtenir un quotient nul, puis on lit les restes du dernier au premier.

### B. Critères de divisibilité dans le système décimal
Soit $N$ un entier naturel écrit en base $10$ :
- **Par $2$ (ou $5$) :** le chiffre des unités est pair (ou $0$ ou $5$).
- **Par $4$ (ou $25$) :** le nombre formé par les deux derniers chiffres est divisible par $4$ (ou $25$).
- **Par $3$ (ou $9$) :** la somme de ses chiffres est divisible par $3$ (ou $9$).
- **Par $11$ :** la somme alternée des chiffres (chiffres de rang pair moins chiffres de rang impair) est divisible par $11$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Conversions de bases
1. Convertir en base $10$ le nombre binaire $\overline{10110}^{2}$ et le nombre octal $\overline{35}^{8}$.
2. Convertir $29$ (base $10$) en base $2$.

**Corrigé :**
1. $\overline{10110}^{2} = 1 \times 2^{4} + 0 \times 2^{3} + 1 \times 2^{2} + 1 \times 2^{1} + 0 \times 2^{0} = 16 + 0 + 4 + 2 + 0 = 22$.
   $\overline{35}^{8} = 3 \times 8 + 5 = 29$.
2. Divisions successives de $29$ par $2$ :
   - $29 = 2 \times 14 + \mathbf{1}$
   - $14 = 2 \times 7 + \mathbf{0}$
   - $7 = 2 \times 3 + \mathbf{1}$
   - $3 = 2 \times 1 + \mathbf{1}$
   - $1 = 2 \times 0 + \mathbf{1}$
   En lisant les restes à l'envers : $29 = \overline{11101}^{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écriture en base $10$ du nombre binaire $\overline{1101}^{2}$ est :  
A. $11$  
B. $13$  
C. $14$  
D. $9$  
*Réponse correcte :* B — *Explication :* $1 \times 8 + 1 \times 4 + 0 \times 2 + 1 \times 1 = 13$.

**Question 2 :** Pour quel chiffre $a$ le nombre $\overline{45a2}$ est-il divisible par $9$ ?  
A. $a = 5$  
B. $a = 7$  
C. $a = 3$  
D. $a = 9$  
*Réponse correcte :* B — *Explication :* $4 + 5 + a + 2 = 11 + a$ doit être multiple de $9$, donc $11 + 7 = 18$.
