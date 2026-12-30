# SÉQUENCE 13 : STATISTIQUES (PARTIE A : NUAGE DE POINTS, COVARIANCE)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Représenter une série statistique double** $(x_i ; y_i)$ par un **nuage de points** dans un repère orthogonal.
2. **Calculer les coordonnées du point moyen** $G(\overline{x} ; \overline{y})$.
3. **Calculer la variance** $V(X)$, $V(Y)$ et la **covariance** $\text{Cov}(X ; Y)$ d'une série double, ainsi que le **coefficient de corrélation linéaire $r$**.

---

## I. Activité préparatoire
À **Libreville**, on relève les dépenses publicitaires $x_i$ (en centaines de milliers de FCFA) et le chiffre d'affaires $y_i$ (en millions de FCFA) d'une entreprise sur $4$ mois : $(1 ; 4)$, $(2 ; 6)$, $(3 ; 9)$, $(4 ; 13)$.
1. Calculer les moyennes $\overline{x}$ et $\overline{y}$ et placer le point moyen $G(\overline{x} ; \overline{y})$.
2. Les deux grandeurs évoluent-elles dans le même sens ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Série statistique double et point moyen
Soit une série à deux variables $(x_i ; y_i)$ pour $1 \le i \le N$.
- L'ensemble des points $M_i(x_i ; y_i)$ dans un repère orthogonal forme le **nuage de points**.
- Le **point moyen** du nuage est le point $G(\overline{x} ; \overline{y})$ où :
  $$\overline{x} = \dfrac{1}{N} \sum_{i=1}^{N} x_i \qquad \text{et} \qquad \overline{y} = \dfrac{1}{N} \sum_{i=1}^{N} y_i$$

### B. Variance, covariance et corrélation linéaire
- **Variances :**
  $$V(X) = \dfrac{1}{N} \sum_{i=1}^{N} x_i^{2} - \overline{x}^{2}, \qquad V(Y) = \dfrac{1}{N} \sum_{i=1}^{N} y_i^{2} - \overline{y}^{2}$$
- **Covariance :**
  $$\text{Cov}(X ; Y) = \dfrac{1}{N} \sum_{i=1}^{N} (x_i - \overline{x})(y_i - \overline{y}) = \dfrac{1}{N} \sum_{i=1}^{N} x_i y_i - \overline{x}\,\overline{y}$$
- **Coefficient de corrélation linéaire :**
  $$r = \dfrac{\text{Cov}(X ; Y)}{\sigma_X \, \sigma_Y} \qquad \text{avec } \sigma_X = \sqrt{V(X)},\; \sigma_Y = \sqrt{V(Y)} \quad (-1 \le r \le 1)$$
  Si $|r|$ est proche de $1$ (en pratique $|r| \ge 0{,}87$), il existe une **forte corrélation linéaire** entre $X$ et $Y$, justifiant un ajustement affine.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs de paramètres doubles
On donne la série suivante ($N = 4$) :

| $x_i$ | $1$ | $2$ | $3$ | $4$ |
| :--- | :--- | :--- | :--- | :--- |
| $y_i$ | $3$ | $5$ | $7$ | $9$ |

Calculer $\overline{x}$, $\overline{y}$, $V(X)$ et $\text{Cov}(X ; Y)$.

**Corrigé :**
- $\overline{x} = \dfrac{1 + 2 + 3 + 4}{4} = 2{,}5$ et $\overline{y} = \dfrac{3 + 5 + 7 + 9}{4} = 6$. Donc $G(2{,}5 ; 6)$.
- $\dfrac{1}{4}\sum x_i^{2} = \dfrac{1 + 4 + 9 + 16}{4} = 7{,}5$, d'où $V(X) = 7{,}5 - 2{,}5^{2} = 7{,}5 - 6{,}25 = 1{,}25$.
- $\dfrac{1}{4}\sum x_i y_i = \dfrac{3 + 10 + 21 + 36}{4} = \dfrac{70}{4} = 17{,}5$, d'où $\text{Cov}(X ; Y) = 17{,}5 - 2{,}5 \times 6 = 17{,}5 - 15 = 2{,}5$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le point moyen $G(\overline{x} ; \overline{y})$ pour les points $(2 ; 5)$, $(4 ; 9)$ et $(6 ; 10)$ a pour coordonnées :  
A. $(4 ; 8)$  
B. $(3 ; 8)$  
C. $(4 ; 9)$  
D. $(12 ; 24)$  
*Réponse correcte :* A — *Explication :* $\overline{x} = \dfrac{12}{3} = 4$ et $\overline{y} = \dfrac{24}{3} = 8$.

**Question 2 :** Un coefficient de corrélation linéaire $r = 0{,}97$ indique :  
A. Aucune relation entre $X$ et $Y$  
B. Une forte corrélation linéaire positive  
C. Une forte corrélation linéaire négative  
D. Une erreur de calcul  
*Réponse correcte :* B — *Explication :* $r > 0$ et proche de $1$.
