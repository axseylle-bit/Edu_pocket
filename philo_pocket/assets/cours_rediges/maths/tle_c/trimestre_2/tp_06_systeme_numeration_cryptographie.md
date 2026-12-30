# TP 6 : SYSTÈMES DE NUMÉRATION ET CRYPTOGRAPHIE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Écrire et convertir un entier dans toute base $b \ge 2$** (binaire $b=2$, octale $b=8$, hexadécimale $b=16$) et effectuer des opérations arithmétiques en base $b$.
2. **Modéliser et décrypter un chiffrement affine** $y \equiv ax + b\;[26]$ (ou **RSA simplifié** avec le petit théorème de Fermat) à l'aide des congruences et de l'inverse modulaire.

---

## I. Activité préparatoire
On code les $26$ lettres de l'alphabet de $0$ ($A$) à $25$ ($Z$) par la fonction affine $y \equiv 3x + 5\;[26]$.
1. Coder la lettre $C$ ($x = 2$).
2. Vérifier que $3 \times 9 = 27 \equiv 1\;[26]$ et en déduire la formule de décodage $x \equiv \dots\;[26]$.

---

## II. Savoir-faire essentiels

- **Base $b \ge 2$ :** $N = \overline{a_k \dots a_1 a_0}^{b} = \sum_{i=0}^{k} a_i b^i$ ($0 \le a_i < b$, $a_k \neq 0$).
- **Critères de divisibilité en base $b$ :**
  - Par $b - 1$ : somme des chiffres $\sum a_i$ divisible par $b - 1$ (car $b \equiv 1\;[b - 1]$).
  - Par $b + 1$ : somme alternée $\sum (-1)^i a_i$ divisible par $b + 1$ (car $b \equiv -1\;[b + 1]$).
- **Chiffrement affine modulo $26$ :** $y \equiv ax + b\;[26]$ est bijectif ssi $\text{PGCD}(a, 26) = 1$. On déchiffre en multipliant par l'inverse $a'$ de $a$ modulo $26$ ($aa' \equiv 1\;[26]$) : $x \equiv a'(y - b)\;[26]$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Base $16$ et chiffrement affine
1. Convertir en base $10$ le nombre hexadécimal $\overline{2A F}^{16}$ (où $A = 10$, $F = 15$), puis écrire $105$ en base $2$.
2. On chiffre par $y \equiv 5x + 2\;[26]$. Déterminer la fonction de déchiffrement et décoder la lettre $R$ ($y = 17$).

**Corrigé :**
1. $\overline{2AF}^{16} = 2 \times 16^{2} + 10 \times 16 + 15 = 512 + 160 + 15 = 687$.
   $105 = 64 + 32 + 8 + 1 = 2^{6} + 2^{5} + 2^{3} + 2^{0} = \overline{1101001}^{2}$.
2. $\text{PGCD}(5, 26) = 1$. Inverse de $5$ modulo $26$ : $5 \times 21 = 105 = 4 \times 26 + 1 \equiv 1\;[26]$ (donc $a' = 21$, ou $-5$).
   Ainsi $x \equiv 21(y - 2) \equiv 21y - 42 \equiv 21y + 10\;[26]$.
   Pour $R$ ($y = 17$) : $x \equiv 21(17) + 10 = 367 = 14 \times 26 + 3 \equiv 3\;[26]$, qui correspond à la lettre **$D$**.
   *(Vérification : $5(3) + 2 = 17$.)*

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour que le chiffrement affine $y \equiv ax + b\;[26]$ soit décryptable de façon unique, il faut que :  
A. $a$ soit pair  
B. $\text{PGCD}(a, 26) = 1$  
C. $b = 0$  
D. $a > 26$  
*Réponse correcte :* B — *Explication :* $a$ doit être inversible modulo $26$.

**Question 2 :** L'écriture en base $10$ de $\overline{10101}^{2}$ est :  
A. $19$  
B. $21$  
C. $25$  
D. $15$  
*Réponse correcte :* B — *Explication :* $16 + 4 + 1 = 21$.
