# SÉQUENCE 32 : ARITHMÉTIQUE (PARTIE B : BASES 2 ET 8, PPCM)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer le PPCM** de deux entiers non nuls et utiliser la relation $\text{PGCD}(a, b) \times \text{PPCM}(a, b) = ab$.
2. **Convertir un entier naturel** de la base $10$ vers les bases $2$ (binaire) et $8$ (octale) par divisions successives, et réciproquement.

---

## I. Activité préparatoire
En informatique, les données sont codées en base $2$ (avec uniquement $0$ et $1$).
Comment décomposer $13$ en somme de puissances de $2$ ($8, 4, 2, 1$) ? En déduire son écriture binaire $\overline{1101}^{2}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. PPCM et lien avec le PGCD
- Le **PPCM** (Plus Petit Commun Multiple) de deux entiers naturels non nuls $a$ et $b$, noté $\text{PPCM}(a, b)$, est le plus petit multiple commun strictement positif de $a$ et $b$.
- **Relation fondamentale :** Pour tous $a, b \in \mathbb{N}^{*}$ :
  $$\text{PGCD}(a, b) \times \text{PPCM}(a, b) = a \times b$$
  En particulier, si $a$ et $b$ sont premiers entre eux, alors $\text{PPCM}(a, b) = a \times b$.

### B. Numération en base $b$ ($b = 2$, $b = 8$, $b = 10$)
- **Passage de la base $b$ à la base $10$ :** $\overline{a_k a_{k-1} \dots a_1 a_0}^{b} = a_k b^{k} + a_{k-1} b^{k-1} + \dots + a_1 b + a_0$ (avec $0 \le a_i < b$).
  - *Exemple (octal) :* $\overline{25}^{8} = 2 \times 8^{1} + 5 \times 8^{0} = 21$ en base $10$.
- **Passage de la base $10$ à la base $b$ :** On effectue des **divisions euclidiennes successives par $b$** jusqu'à obtenir un quotient nul, puis on lit les **restes de bas en haut**.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : PGCD et PPCM
1. Calculer $\text{PGCD}(36, 48)$ et en déduire $\text{PPCM}(36, 48)$.
2. Deux bus quittent la gare routière de Libreville à $7\text{ h }00$. Le premier revient toutes les $36\text{ min}$ et le second toutes les $48\text{ min}$. À quelle heure repartiront-ils ensemble pour la première fois ?

### Exercice 2 : Conversions en bases 2 et 8
1. Convertir $45$ (base $10$) en base $2$ et en base $8$.
2. Convertir $\overline{101101}^{2}$ et $\overline{137}^{8}$ en base $10$.

---

## Corrigés détaillés

### Exercice 1
1. $\text{PGCD}(36, 48) = 12$. $\text{PPCM}(36, 48) = \dfrac{36 \times 48}{12} = 144$.
2. Ils repartent ensemble au bout de $144\text{ min} = 2\text{ h }24\text{ min}$, soit à **$9\text{ h }24\text{ min}$**.

### Exercice 2
1. Divisions par $2$ : $45 = 22(2)+1$, $22=11(2)+0$, $11=5(2)+1$, $5=2(2)+1$, $2=1(2)+0$, $1=0(2)+1 \Rightarrow \overline{101101}^{2}$.  
   Divisions par $8$ : $45 = 5 \times 8 + 5$, $5 = 0 \times 8 + 5 \Rightarrow \overline{55}^{8}$.
2. $\overline{101101}^{2} = 32 + 8 + 4 + 1 = 45$ ; $\overline{137}^{8} = 1 \times 64 + 3 \times 8 + 7 = 95$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\text{PGCD}(a, b) = 6$ et $ab = 216$, alors $\text{PPCM}(a, b)$ vaut :  
A. $1\,296$  
B. $36$  
C. $210$  
D. $12$  
*Réponse correcte :* B — $\dfrac{216}{6} = 36$.

**Question 2 :** L'écriture binaire (base $2$) de $11$ est :  
A. $1010$  
B. $1011$  
C. $1101$  
D. $1001$  
*Réponse correcte :* B — $8 + 2 + 1 = 11$.

**Question 3 :** En base $10$, le nombre octal $\overline{34}^{8}$ vaut :  
A. $34$  
B. $28$  
C. $19$  
D. $27$  
*Réponse correcte :* B — $3 \times 8 + 4 = 28$.

**Question 4 :** Les chiffres utilisables en base $8$ sont :  
A. $1$ à $8$  
B. $0$ à $7$  
C. $0$ à $8$  
D. $0$ et $1$  
*Réponse correcte :* B — En base $b$, les chiffres vont de $0$ à $b - 1$.

**Question 5 :** Que vaut $\text{PPCM}(7, 9)$ ?  
A. $1$  
B. $63$  
C. $16$  
D. $7$  
*Réponse correcte :* B — $\text{PGCD}(7, 9) = 1 \Rightarrow \text{PPCM} = 7 \times 9 = 63$.

**Question 6 :** En base $10$, $\overline{10000}^{2}$ vaut :  
A. $8$  
B. $16$  
C. $32$  
D. $10$  
*Réponse correcte :* B — $2^{4} = 16$.

**Question 7 :** Pour convertir un entier de la base $10$ vers la base $2$, on lit les restes des divisions par $2$ :  
A. De haut en bas  
B. De bas en haut (du dernier reste au premier)  
C. En les additionnant  
D. En les multipliant  
*Réponse correcte :* B — Le dernier reste est le bit de poids fort.

**Question 8 :** L'écriture en base $8$ de $64$ est :  
A. $80$  
B. $100$  
C. $77$  
D. $10$  
*Réponse correcte :* B — $64 = 1 \times 8^{2} + 0 \times 8 + 0 = \overline{100}^{8}$.
