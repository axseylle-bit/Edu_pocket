# SÉQUENCE 35 : ARITHMÉTIQUE (PARTIE F : NOMBRES PREMIERS ENTRE EUX, GAUSS, BÉZOUT)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Appliquer le théorème de Bézout** ($\text{PGCD}(a, b) = 1 \Leftrightarrow \exists (u, v) \in \mathbb{Z}^{2},\; au + bv = 1$) et le **théorème de Gauss**.
2. **Résoudre toute équation diophantienne linéaire** $ax + by = c$ dans $\mathbb{Z}^{2}$ à l'aide de l'algorithme d'Euclide étendu et du théorème de Gauss.

---

## I. Activité préparatoire
1. À l'aide de l'algorithme d'Euclide sur $17$ et $12$, trouver deux entiers relatifs $u, v$ tels que $17u + 12v = 1$.
2. En déduire une solution particulière de $17x + 12y = 5$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Théorème de Bézout et Théorème de Gauss
- **Nombres premiers entre eux :** $a$ et $b$ sont premiers entre eux si $\text{PGCD}(a, b) = 1$.
- **Théorème de Bézout :** $\text{PGCD}(a, b) = 1 \Longleftrightarrow \exists (u, v) \in \mathbb{Z}^{2},\; au + bv = 1$.
  *(Corollaire : l'équation $ax + by = c$ admet des solutions dans $\mathbb{Z}^{2}$ ssi $\text{PGCD}(a, b)$ divise $c$.)*
- **Théorème de Gauss :** Si $a$ divise $bc$ et si $\text{PGCD}(a, b) = 1$, alors **$a$ divise $c$**.
- **Corollaire :** Si $a \mid c$, $b \mid c$ et $\text{PGCD}(a, b) = 1$, alors **$ab \mid c$**.

### B. Résolution de $ax + by = c$ dans $\mathbb{Z}^{2}$
1. Simplifier par $d = \text{PGCD}(a, b)$ (si $d \nmid c$, $S = \varnothing$). On se ramène à $a'x + b'y = c'$ avec $\text{PGCD}(a', b') = 1$.
2. Trouver une solution particulière $(x_0 ; y_0)$ (par Euclide étendu ou essai évident).
3. Écrire $a'(x - x_0) = b'(y_0 - y)$ et appliquer le **théorème de Gauss** : $x = x_0 + k b'$, $y = y_0 - k a'$ ($k \in \mathbb{Z}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Équation diophantienne $11x - 7y = 5$
Résoudre dans $\mathbb{Z}^{2}$ l'équation $(E) : 11x - 7y = 5$.

**Corrigé :**
1. $\text{PGCD}(11, 7) = 1$, donc $(E)$ admet des solutions.
2. Cherchons une solution particulière : $11(2) - 7(3) = 22 - 21 = 1$. En multipliant par $5$ : $11(10) - 7(15) = 5$, donc $(x_0 ; y_0) = (10 ; 15)$ (ou $(3 ; 4)$ car $11(3) - 7(4) = 33 - 28 = 5$). Prenons $(3 ; 4)$.
3. $11x - 7y = 11(3) - 7(4) \Longleftrightarrow 11(x - 3) = 7(y - 4)$.
   - *Analyse :* $7 \mid 11(x - 3)$ et $\text{PGCD}(7, 11) = 1$, donc par le **théorème de Gauss**, $7 \mid (x - 3)$, soit $x - 3 = 7k \Leftrightarrow x = 3 + 7k$ ($k \in \mathbb{Z}$). En remplaçant : $11(7k) = 7(y - 4) \Rightarrow y = 4 + 11k$.
   - *Synthèse :* $11(3 + 7k) - 7(4 + 11k) = 33 - 28 = 5$.
   Donc $S = \{(3 + 7k ; 4 + 11k) \mid k \in \mathbb{Z}\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation $6x + 9y = 10$ admet dans $\mathbb{Z}^{2}$ :  
A. Une unique solution  
B. Une infinité de solutions  
C. Aucune solution  
D. Deux solutions  
*Réponse correcte :* C — *Explication :* $\text{PGCD}(6, 9) = 3$ ne divise pas $10$.

**Question 2 :** Si $5 \mid 3n$ ($n \in \mathbb{Z}$), alors d'après le théorème de Gauss :  
A. $3 \mid n$  
B. $5 \mid n$  
C. $15 \mid n$  
D. $n = 5$  
*Réponse correcte :* B — *Explication :* $\text{PGCD}(5, 3) = 1$ et $5 \mid 3n \Rightarrow 5 \mid n$.
