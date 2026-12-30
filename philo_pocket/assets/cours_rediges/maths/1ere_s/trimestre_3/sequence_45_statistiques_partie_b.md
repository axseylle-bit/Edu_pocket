# SÉQUENCE 45 : STATISTIQUES (PARTIE B : SÉRIES DOUBLES, NUAGE DE POINTS ET COVARIANCE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Représenter un nuage de points** associé à une série statistique double $(x_i ; y_i)$.
2. **Calculer les coordonnées du point moyen $G(\overline{x} ; \overline{y})$**.
3. **Calculer la covariance** $\text{Cov}(X, Y)$ et le **coefficient de corrélation linéaire $r$** pour évaluer la qualité d'un lien affine.

---

## I. Activité préparatoire
On relève la taille $x$ (en cm) et la pointure $y$ de $6$ élèves d'une classe :
$(160 ; 39)$, $(165 ; 40)$, $(170 ; 41)$, $(175 ; 42)$, $(180 ; 43)$, $(185 ; 44)$.
1. Placer ces points dans un repère orthogonal : quelle forme générale dessine ce nuage de points ?
2. Calculer les moyennes $\overline{x}$ et $\overline{y}$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Nuage de points et point moyen
À une série statistique double $(x_i ; y_i)_{1 \le i \le N}$ on associe :
- Le **nuage de points** constitué des points $M_i(x_i ; y_i)$ dans un repère orthogonal.
- Le **point moyen $G(\overline{x} ; \overline{y})$** où :
  $$\overline{x} = \dfrac{1}{N}\sum_{i=1}^{N} x_i \quad ; \quad \overline{y} = \dfrac{1}{N}\sum_{i=1}^{N} y_i$$

### 2. Covariance et corrélation linéaire
- **Covariance :**
  $$\text{Cov}(X, Y) = \dfrac{1}{N}\sum_{i=1}^{N} (x_i - \overline{x})(y_i - \overline{y}) = \left(\dfrac{1}{N}\sum_{i=1}^{N} x_i y_i\right) - \overline{x}\overline{y}$$
- **Coefficient de corrélation linéaire $r$ :**
  $$r = \dfrac{\text{Cov}(X, Y)}{\sigma_X \cdot \sigma_Y}$$
- **Propriétés de $r$ :**
  - $-1 \le r \le 1$.
  - Plus $|r|$ est proche de $1$ (en général $|r| \ge 0{,}87$), plus les points sont alignés : la **corrélation linéaire est forte**, ce qui justifie un ajustement affine.
  - Si $r > 0$, $X$ et $Y$ varient dans le même sens ; si $r < 0$, en sens contraires.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Pour la série $(1 ; 2)$, $(2 ; 4)$, $(3 ; 5)$, $(4 ; 9)$ ($N = 4$), calculer $G(\overline{x} ; \overline{y})$ et $\text{Cov}(X, Y)$.  
**Corrigé :**  
$\overline{x} = \dfrac{1 + 2 + 3 + 4}{4} = 2{,}5$ ; $\overline{y} = \dfrac{2 + 4 + 5 + 9}{4} = 5$. Donc $G(2{,}5 ; 5)$.  
$\dfrac{1}{4}\sum x_i y_i = \dfrac{1(2) + 2(4) + 3(5) + 4(9)}{4} = \dfrac{2 + 8 + 15 + 36}{4} = \dfrac{61}{4} = 15{,}25$.  
$\text{Cov}(X, Y) = 15{,}25 - 2{,}5 \times 5 = 15{,}25 - 12{,}5 = 2{,}75$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le point moyen $G$ d'un nuage de points a pour coordonnées :  
A. $(x_{\min} ; y_{\max})$  
B. $(\overline{x} ; \overline{y})$  
C. $(\sigma_X ; \sigma_Y)$  
D. $(0 ; 0)$  
*Réponse correcte :* B — Moyenne des abscisses et moyenne des ordonnées.

**Question 2 :** Le coefficient de corrélation linéaire $r$ est toujours compris entre :  
A. $0$ et $1$  
B. $-1$ et $1$  
C. $-\infty$ et $+\infty$  
D. $-10$ et $10$  
*Réponse correcte :* B — Inégalité de Cauchy-Schwarz : $-1 \le r \le 1$.

**Question 3 :** Si $r = -0{,}96$, on peut dire que :  
A. Il n'y a aucune corrélation  
B. Il y a une forte corrélation linéaire négative ($Y$ décroît quand $X$ croît)  
C. Le calcul est faux car $r$ est toujours positif  
D. Les points forment un cercle  
*Réponse correcte :* B — $|r| = 0{,}96$ est très proche de $1$ et $r < 0$.

**Question 4 :** La formule de calcul rapide de la covariance est :  
A. $\overline{xy} + \overline{x}\overline{y}$  
B. $\overline{xy} - \overline{x}\overline{y}$  
C. $\overline{x} \cdot \overline{y}$  
D. $\sqrt{\overline{x}\overline{y}}$  
*Réponse correcte :* B — $\dfrac{1}{N}\sum x_i y_i - \overline{x}\overline{y}$.

**Question 5 :** Si tous les points du nuage sont exactement alignés sur une droite de pente positive, alors $r$ vaut :  
A. $0$  
B. $1$  
C. $-1$  
D. $0{,}5$  
*Réponse correcte :* B — Alignement parfait croissant $\Rightarrow r = 1$.

**Question 6 :** Que vaut $\text{Cov}(X, X)$ ?  
A. $0$  
B. $\overline{x}$  
C. $V(X)$ (la variance de $X$)  
D. $1$  
*Réponse correcte :* C — $\overline{x^{2}} - \overline{x}^{2} = V(X)$.

**Question 7 :** Si $r \approx 0{,}05$, un ajustement affine du nuage est :  
A. Très pertinent  
B. Non pertinent  
C. Obligatoire  
D. Exact  
*Réponse correcte :* B — Une valeur proche de $0$ indique l'absence de lien linéaire.

**Question 8 :** Dans une série double, si $\overline{x} = 10$, $\overline{y} = 20$ et $\overline{xy} = 215$, alors $\text{Cov}(X, Y)$ vaut :  
A. $15$  
B. $200$  
C. $415$  
D. $-15$  
*Réponse correcte :* A — $215 - 10 \times 20 = 215 - 200 = 15$.
