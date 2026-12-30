# SÉQUENCE 26 : ARITHMÉTIQUE (PARTIE E : PGCD ET PPCM, ALGORITHME D'EUCLIDE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer le PGCD de deux ou plusieurs entiers** par l'algorithme d'Euclide ou par décomposition en facteurs premiers.
2. **Calculer le PPCM** de deux ou plusieurs entiers et utiliser la relation **$\text{PGCD}(a, b) \times \text{PPCM}(a, b) = |ab|$**.
3. **Appliquer les propriétés** : $d = \text{PGCD}(a, b) \Leftrightarrow a = da', b = db'$ avec $\text{PGCD}(a', b') = 1$, et $\text{PGCD}(ka, kb) = |k|\,\text{PGCD}(a, b)$.

---

## I. Activité préparatoire
1. Calculer $\text{PGCD}(252 ; 198)$ par l'algorithme d'Euclide.
2. En déduire $\text{PPCM}(252 ; 198)$ à l'aide du produit $252 \times 198$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. PGCD et Algorithme d'Euclide
- Le **PGCD** de $a$ et $b$ (non tous deux nuls), noté $a \land b$ ou $\text{PGCD}(a, b)$, est le plus grand diviseur commun positif à $a$ et $b$.
- **Lemme d'Euclide :** Si $a = bq + r$, alors $\text{PGCD}(a, b) = \text{PGCD}(b, r)$. Le PGCD est le **dernier reste non nul** de l'algorithme d'Euclide.
- **Propriétés :**
  - Les diviseurs communs à $a$ et $b$ sont exactement les diviseurs de $d = \text{PGCD}(a, b)$.
  - $\text{PGCD}(ka, kb) = |k|\,\text{PGCD}(a, b)$.
  - $\text{PGCD}(a, b, c) = \text{PGCD}(\text{PGCD}(a, b), c)$.

### B. PPCM et relation fondamentale
- Le **PPCM** de $a$ et $b$ (non nuls), noté $a \lor b$ ou $\text{PPCM}(a, b)$, est le plus petit multiple commun strictement positif à $a$ et $b$.
- Les multiples communs à $a$ et $b$ sont exactement les multiples de $m = \text{PPCM}(a, b)$.
- **Relation fondamentale :** Pour tous $a, b \in \mathbb{Z}^{*}$ :
  $$\text{PGCD}(a, b) \times \text{PPCM}(a, b) = |ab|$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Système avec PGCD et PPCM
Déterminer tous les couples d'entiers naturels $(a ; b)$ ($a \le b$) tels que $\text{PGCD}(a, b) = 6$ et $\text{PPCM}(a, b) = 180$.

**Corrigé :**
On pose $a = 6a'$ et $b = 6b'$ avec $a', b' \in \mathbb{N}^{*}$, $\text{PGCD}(a', b') = 1$ et $a' \le b'$.
Comme $\text{PGCD}(a, b) \times \text{PPCM}(a, b) = ab$, on a $6 \times 180 = 36 a' b' \Leftrightarrow a' b' = 30$.
Les paires $(a', b')$ de produit $30$ avec $a' \le b'$ et $\text{PGCD}(a', b') = 1$ sont :
- $(1 ; 30) \Rightarrow (6 ; 180)$ ;
- $(2 ; 15) \Rightarrow (12 ; 90)$ ;
- $(3 ; 10) \Rightarrow (18 ; 60)$ ;
- $(5 ; 6) \Rightarrow (30 ; 36)$.
*(Tous vérifient $\text{PGCD}(a', b') = 1$.)*

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\text{PGCD}(a, b) = 5$ et $a \times b = 300$ ($a, b > 0$), alors $\text{PPCM}(a, b)$ vaut :  
A. $60$  
B. $1\,500$  
C. $50$  
D. $15$  
*Réponse correcte :* A — *Explication :* $\dfrac{300}{5} = 60$.

**Question 2 :** Que vaut $\text{PGCD}(15n + 4 ; 5n + 1)$ pour tout $n \in \mathbb{N}$ ?  
A. $5$  
B. $4$  
C. $1$  
D. $n$  
*Réponse correcte :* C — *Explication :* $15n + 4 = 3(5n + 1) + 1$, donc $\text{PGCD}(15n + 4, 5n + 1) = \text{PGCD}(5n + 1, 1) = 1$.
