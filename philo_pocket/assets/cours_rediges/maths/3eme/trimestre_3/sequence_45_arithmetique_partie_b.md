# SÉQUENCE 45 : ARITHMÉTIQUE (PARTIE B : PGCD, PPCM ET ALGORITHME D'EUCLIDE)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 3ème Trimestre  
**Palier 6 :** Cônes, Arithmétique, Statistiques, Systèmes/Applications affines, Homothéties et Rotations (Semaines 6 à 10)  
**Semaine de l'année :** Semaine 7 (Semaine 27 de l'année)  
**Quota horaire :** 6 heures hebdomadaires (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Calculer le PGCD** de deux entiers par la **décomposition en facteurs premiers** ou par l'**algorithme d'Euclide**.
2. **Calculer le PPCM** de deux entiers et utiliser la relation $\text{PGCD}(a ; b) \times \text{PPCM}(a ; b) = a \times b$.
3. **Reconnaître deux entiers premiers entre eux** ($\text{PGCD}(a ; b) = 1$) et résoudre des problèmes de partage maximal (BEPC).

### Tableau d'organisation didactique (4 phases IPN)
| Phase didactique | Durée | Activités principales |
| :--- | :--- | :--- |
| **1. Découverte** | 50 min | Constitution du plus grand nombre de paquets identiques avec $120$ mangues et $84$ oranges. |
| **2. Apprentissage** | 50 min | Algorithme d'Euclide, PGCD et PPCM par facteurs premiers, entiers premiers entre eux. |
| **3. Entraînement** | 50 min | Calculs de PGCD/PPCM, simplification de fractions, problèmes de synchronisation (PPCM). |
| **4. Évaluation** | 50 min | Exercices types BEPC et Mini-Quiz PhiloPocket (8 questions). |

---

## II. Cours structuré et Savoirs fondamentaux

### 1. PGCD (Plus Grand Commun Diviseur)
- **Algorithme d'Euclide :** On effectue des divisions euclidiennes successives ; le PGCD est le **dernier reste non nul**.
- **Par facteurs premiers :** On prend les facteurs premiers **communs** affectés de leur **plus petit exposant**.
- **Nombres premiers entre eux :** $a$ et $b$ sont premiers entre eux si $\text{PGCD}(a ; b) = 1$ (la fraction $\dfrac{a}{b}$ est alors irréductible).

### 2. PPCM (Plus Petit Commun Multiple)
- **Par facteurs premiers :** On prend **tous** les facteurs premiers présents dans $a$ ou $b$, affectés de leur **plus grand exposant**.
- **Relation fondamentale :** $\text{PGCD}(a ; b) \times \text{PPCM}(a ; b) = a \times b$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\text{PGCD}(252 ; 180)$ par l'algorithme d'Euclide, puis en déduire $\text{PPCM}(252 ; 180)$.  
**Corrigé :**  
$252 = 180 \times 1 + 72$  
$180 = 72 \times 2 + 36$  
$72 = 36 \times 2 + 0$.  
Le dernier reste non nul est $36$, donc $\text{PGCD}(252 ; 180) = 36$.  
$\text{PPCM}(252 ; 180) = \dfrac{252 \times 180}{36} = 252 \times 5 = 1\,260$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\text{PGCD}(48 ; 36)$ ?  
A. $6$  
B. $12$  
C. $18$  
D. $24$  
*Réponse correcte :* B — $48 = 36 \times 1 + 12$ et $36 = 12 \times 3 + 0$.

**Question 2 :** Deux entiers sont dits premiers entre eux lorsque :  
A. Ce sont deux nombres premiers  
B. Leur PGCD est égal à $1$  
C. Leur PPCM est égal à $1$  
D. Leur différence vaut $1$  
*Réponse correcte :* B — $\text{PGCD}(a ; b) = 1$.

**Question 3 :** Les nombres $15$ et $28$ sont-ils premiers entre eux ?  
A. Oui, car $\text{PGCD}(15 ; 28) = 1$  
B. Non, car $15$ et $28$ ne sont pas premiers  
C. Non, ils sont divisibles par $3$  
D. Non, ils sont divisibles par $2$  
*Réponse correcte :* A — $15 = 3 \times 5$ et $28 = 2^{2} \times 7$ : aucun facteur premier commun.

**Question 4 :** Dans l'algorithme d'Euclide, le PGCD est :  
A. Le premier quotient  
B. Le dernier reste non nul  
C. Le dernier quotient  
D. $0$  
*Réponse correcte :* B — Définition de l'algorithme d'Euclide.

**Question 5 :** Que vaut $\text{PPCM}(12 ; 18)$ ?  
A. $6$  
B. $36$  
C. $72$  
D. $216$  
*Réponse correcte :* B — $\text{PGCD}(12 ; 18) = 6$, donc $\text{PPCM} = \dfrac{12 \times 18}{6} = 36$.

**Question 6 :** Deux bus partent ensemble à $8\text{ h}$. L'un passe toutes les $12\text{ min}$ et l'autre toutes les $15\text{ min}$. Pour savoir quand ils repartiront ensemble, on calcule :  
A. Le PGCD de $12$ et $15$  
B. Le PPCM de $12$ et $15$  
C. La somme $12 + 15$  
D. La différence $15 - 12$  
*Réponse correcte :* B — $\text{PPCM}(12 ; 15) = 60\text{ min}$ (ils repartent ensemble à $9\text{ h}$).

**Question 7 :** Pour constituer le plus grand nombre de lots identiques sans reste avec $90$ stylos et $60$ cahiers, on calcule :  
A. Le PPCM de $90$ et $60$  
B. Le PGCD de $90$ et $60$  
C. La moyenne de $90$ et $60$  
D. Le produit $90 \times 60$  
*Réponse correcte :* B — $\text{PGCD}(90 ; 60) = 30$ lots.

**Question 8 :** Si $\text{PGCD}(a ; b) = 5$ et $a \times b = 150$, alors $\text{PPCM}(a ; b)$ vaut :  
A. $750$  
B. $30$  
C. $145$  
D. $50$  
*Réponse correcte :* B — $\dfrac{150}{5} = 30$.
