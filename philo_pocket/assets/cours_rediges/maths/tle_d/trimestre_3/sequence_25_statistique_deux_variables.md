# SÉQUENCE 25 : STATISTIQUE À DEUX VARIABLES (COVARIANCE, CORRÉLATION, MOINDRES CARRÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Calculer les coordonnées du point moyen $G(\overline{x} ; \overline{y})$**, les variances $V(X), V(Y)$, la **covariance $\text{Cov}(X ; Y)$** et le **coefficient de corrélation linéaire $r$**.
2. **Déterminer les droites de régression** de $y$ en $x$ ($y = ax + b$) et de $x$ en $y$ ($x = a'y + b'$) par la **méthode des moindres carrés**.
3. **Effectuer un changement de variable** (exponentiel ou logarithmique) pour se ramener à un ajustement affine.

---

## I. Activité préparatoire
À **Libreville**, on étudie le lien entre le temps de révision hebdomadaire $x_i$ (en heures) et la note obtenue $y_i$ (sur $20$) pour $4$ élèves : $(2 ; 8)$, $(4 ; 11)$, $(6 ; 15)$, $(8 ; 18)$.
1. Calculer $\overline{x}$, $\overline{y}$, $V(X)$ et $\text{Cov}(X ; Y)$.
2. Déterminer la droite de régression de $y$ en $x$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Paramètres d'une série double
Pour une série $(x_i ; y_i)_{1 \le i \le N}$ :
- **Point moyen :** $G(\overline{x} ; \overline{y})$ avec $\overline{x} = \dfrac{1}{N}\sum x_i$ et $\overline{y} = \dfrac{1}{N}\sum y_i$.
- **Variances et Covariance :**
  $$V(X) = \dfrac{1}{N}\sum x_i^{2} - \overline{x}^{2}, \qquad V(Y) = \dfrac{1}{N}\sum y_i^{2} - \overline{y}^{2}, \qquad \text{Cov}(X ; Y) = \dfrac{1}{N}\sum x_i y_i - \overline{x}\,\overline{y}$$
- **Coefficient de corrélation linéaire :**
  $$r = \dfrac{\text{Cov}(X ; Y)}{\sqrt{V(X)\,V(Y)}} \qquad (-1 \le r \le 1)$$
  Plus $|r|$ est proche de $1$ ($|r| \ge 0{,}87$), plus l'ajustement affine est pertinent.

### B. Droites de régression (Moindres carrés)
- **Droite de régression de $y$ en $x$ :** $y = ax + b$ avec $a = \dfrac{\text{Cov}(X ; Y)}{V(X)}$ et $b = \overline{y} - a\,\overline{x}$.
- **Droite de régression de $x$ en $y$ :** $x = a'y + b'$ avec $a' = \dfrac{\text{Cov}(X ; Y)}{V(Y)}$ et $b' = \overline{x} - a'\,\overline{y}$.
  *(Remarque : $a \cdot a' = r^{2}$, et les deux droites se coupent au point moyen $G(\overline{x} ; \overline{y})$.)*

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Ajustement et corrélation
On donne $\overline{x} = 5$, $\overline{y} = 12$, $V(X) = 4$, $V(Y) = 16$ et $\text{Cov}(X ; Y) = 7{,}6$.
1. Calculer le coefficient de corrélation linéaire $r$. L'ajustement affine est-il justifié ?
2. Déterminer la droite de régression de $y$ en $x$, puis estimer $y$ pour $x = 10$.

**Corrigé :**
1. $r = \dfrac{7{,}6}{\sqrt{4 \times 16}} = \dfrac{7{,}6}{8} = 0{,}95$. Comme $|r| = 0{,}95$ est très proche de $1$, l'ajustement affine est fortement justifié.
2. $a = \dfrac{\text{Cov}(X ; Y)}{V(X)} = \dfrac{7{,}6}{4} = 1{,}9$, et $b = 12 - 1{,}9(5) = 2{,}5$.
   Droite de régression : $y = 1{,}9x + 2{,}5$.
   Pour $x = 10$ : $y = 1{,}9(10) + 2{,}5 = 21{,}5$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si les deux droites de régression ont pour pentes $a = 0{,}8$ (de $y$ en $x$) et $a' = 1{,}25$ (de $x$ en $y$), alors $r^{2}$ vaut :  
A. $2{,}05$  
B. $1$  
C. $0{,}64$  
D. $0{,}45$  
*Réponse correcte :* B — *Explication :* $r^{2} = a \cdot a' = 0{,}8 \times 1{,}25 = 1$ (alignement parfait).

**Question 2 :** La droite de régression de $y$ en $x$ passe obligatoirement par :  
A. $(0 ; 0)$  
B. $(x_1 ; y_1)$  
C. $G(\overline{x} ; \overline{y})$  
D. $(1 ; 0)$  
*Réponse correcte :* C — *Explication :* $b = \overline{y} - a\overline{x}$.
