# TP 1 : LIGNES DE NIVEAU ET SURFACES DE NIVEAU

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer les lignes de niveau (plan) et surfaces de niveau (espace)** de $M \mapsto \sum \alpha_i MA_i^{2}$, $M \mapsto \overrightarrow{MA} \cdot \overrightarrow{MB}$ et $M \mapsto \dfrac{MA}{MB}$.
2. **Déterminer l'ensemble des points $M$** tels que $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \theta\;[\pi]$ ou $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \theta\;[2\pi]$ (arcs capables).

---

## I. Activité préparatoire
Soient $A$ et $B$ deux points distincts du plan tels que $AB = 4$.
1. Quel est l'ensemble des points $M$ tels que $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \dfrac{\pi}{2}\;[\pi]$ ?
2. Quel est l'ensemble des points $M$ tels que $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \dfrac{\pi}{2}\;[2\pi]$ ?

---

## II. Savoir-faire essentiels

- **$\sum \alpha_i MA_i^{2} = k$ :** utiliser la formule de Leibniz avec $G = \text{bar}\{(A_i, \alpha_i)\}$ si $\sum \alpha_i \neq 0$ (cercle/sphère), ou un produit scalaire si $\sum \alpha_i = 0$ (droite/plan).
- **$\dfrac{MA}{MB} = k$ ($k > 0, k \neq 1$) :** $MA^{2} - k^{2}MB^{2} = 0$, cercle ou sphère de diamètre $[G_1 G_2]$ avec $G_1 = \text{bar}\{(A, 1), (B, k)\}$ et $G_2 = \text{bar}\{(A, 1), (B, -k)\}$.
- **Angles orientés dans le plan :**
  - $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \alpha\;[\pi]$ ($\alpha \not\equiv 0\;[\pi]$) : **cercle** passant par $A$ et $B$ privé de $A$ et $B$.
  - $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv \alpha\;[2\pi]$ ($\alpha \not\equiv 0\;[\pi]$) : **arc capable** (l'un des deux arcs ouverts d'extrémités $A$ et $B$ du cercle précédent).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Quotient de distances dans l'espace
Dans l'espace, soient $A$ et $B$ tels que $AB = 6$. Déterminer l'ensemble $(S)$ des points $M$ tels que $\dfrac{MA}{MB} = 2$.

**Corrigé :**
$MA = 2MB \Leftrightarrow MA^{2} - 4MB^{2} = 0$.
On pose $G_1 = \text{bar}\{(A, 1), (B, 2)\}$ et $G_2 = \text{bar}\{(A, 1), (B, -2)\}$.
Comme $MA^{2} - 4MB^{2} = (\overrightarrow{MA} - 2\overrightarrow{MB}) \cdot (\overrightarrow{MA} + 2\overrightarrow{MB}) = (-\overrightarrow{MG_2}) \cdot (3\overrightarrow{MG_1}) = -3\,\overrightarrow{MG_1} \cdot \overrightarrow{MG_2}$,
l'équation devient $\overrightarrow{MG_1} \cdot \overrightarrow{MG_2} = 0$ : $(S)$ est la **sphère de diamètre $[G_1 G_2]$**.
Sur la droite $(AB)$, $x_A = 0, x_B = 6 \Rightarrow x_{G_1} = \dfrac{0 + 12}{3} = 4$ et $x_{G_2} = \dfrac{0 - 12}{-1} = 12$, donc le diamètre vaut $G_1 G_2 = 8$ (rayon $R = 4$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans le plan, l'ensemble des points $M$ tels que $(\overrightarrow{MA}, \overrightarrow{MB}) \equiv 0\;[2\pi]$ est :  
A. La droite $(AB)$ privée de $A$ et $B$  
B. La droite $(AB)$ privée du segment $[AB]$  
C. Le segment $]AB[$  
D. Le cercle de diamètre $[AB]$  
*Réponse correcte :* B — *Explication :* $\overrightarrow{MA}$ et $\overrightarrow{MB}$ sont de même sens, donc $M$ est sur $(AB)$ à l'extérieur de $[AB]$.

**Question 2 :** Si $MA^{2} + MB^{2} = 20$ avec $AB = 6$ ($I$ milieu de $[AB]$), alors $MI^{2}$ vaut :  
A. $1$  
B. $2$  
C. $10$  
D. $4$  
*Réponse correcte :* A — *Explication :* $2MI^{2} + \dfrac{36}{2} = 20 \Rightarrow 2MI^{2} = 2 \Rightarrow MI^{2} = 1$.
