# SÉQUENCE 47 : STATISTIQUES (PARTIE C : AJUSTEMENT LINÉAIRE, MOINDRES CARRÉS ET MAYER)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Déterminer la droite d'ajustement de Mayer** en scindant le nuage de points en deux sous-nuages.
2. **Déterminer la droite de régression par la méthode des moindres carrés** ($y = ax + b$).
3. **Utiliser la droite d'ajustement** pour effectuer des prévisions (interpolations et extrapolations).

---

## I. Activité préparatoire
On observe les ventes d'un produit sur $4$ mois : $(1 ; 12)$, $(2 ; 15)$, $(3 ; 19)$, $(4 ; 22)$.
1. Calculer le point moyen $G_1$ des deux premiers points et le point moyen $G_2$ des deux derniers points.
2. Déterminer l'équation de la droite $(G_1 G_2)$ et prévoir les ventes pour le mois $5$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Méthode de Mayer
1. On range les points par abscisses croissantes et on partage le nuage en **deux sous-nuages** de même effectif (ou différant d'une unité si $N$ est impair).
2. On calcule les points moyens partiels $G_1(\overline{x}_1 ; \overline{y}_1)$ et $G_2(\overline{x}_2 ; \overline{y}_2)$.
3. La **droite de Mayer** est la droite $(G_1 G_2)$ d'équation $y = ax + b$ avec $a = \dfrac{\overline{y}_2 - \overline{y}_1}{\overline{x}_2 - \overline{x}_1}$ et passant par $G(\overline{x} ; \overline{y})$.

### 2. Méthode des moindres carrés
La **droite de régression de $y$ en $x$** par la méthode des moindres carrés minimise la somme des carrés des écarts verticaux $\sum_{i=1}^{N} (y_i - (ax_i + b))^{2}$.  
Son équation est $y = ax + b$ avec :
$$a = \dfrac{\text{Cov}(X, Y)}{V(X)} \quad \text{et} \quad b = \overline{y} - a\overline{x}$$
**Propriété essentielle :** La droite de régression (comme celle de Mayer) **passe toujours par le point moyen $G(\overline{x} ; \overline{y})$**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Pour une série double, on donne $\overline{x} = 5$, $\overline{y} = 14$, $V(X) = 4$ et $\text{Cov}(X, Y) = 6$. Déterminer l'équation de la droite de régression de $y$ en $x$, puis estimer $y$ pour $x = 8$.  
**Corrigé :**  
$a = \dfrac{\text{Cov}(X, Y)}{V(X)} = \dfrac{6}{4} = 1{,}5$.  
$b = \overline{y} - a\overline{x} = 14 - 1{,}5 \times 5 = 14 - 7{,}5 = 6{,}5$.  
L'équation de la droite est $y = 1{,}5x + 6{,}5$.  
Pour $x = 8$ : $\hat{y} = 1{,}5 \times 8 + 6{,}5 = 12 + 6{,}5 = 18{,}5$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La droite de régression de $y$ en $x$ par les moindres carrés passe obligatoirement par :  
A. L'origine $O(0 ; 0)$  
B. Le point moyen $G(\overline{x} ; \overline{y})$  
C. Le premier point du nuage  
D. Le dernier point du nuage  
*Réponse correcte :* B — Car $b = \overline{y} - a\overline{x} \Rightarrow \overline{y} = a\overline{x} + b$.

**Question 2 :** Le coefficient directeur $a$ de la droite de régression de $y$ en $x$ vaut :  
A. $\dfrac{V(X)}{\text{Cov}(X, Y)}$  
B. $\dfrac{\text{Cov}(X, Y)}{V(X)}$  
C. $\dfrac{\text{Cov}(X, Y)}{V(Y)}$  
D. $\text{Cov}(X, Y) \times V(X)$  
*Réponse correcte :* B — $a = \dfrac{\text{Cov}(X, Y)}{V(X)}$.

**Question 3 :** Dans la méthode de Mayer, la droite d'ajustement est déterminée à partir de :  
A. Tous les points pris un à un  
B. Deux points moyens partiels $G_1$ et $G_2$  
C. La médiane et les quartiles  
D. L'écart-type  
*Réponse correcte :* B — On scinde le nuage en deux groupes et on joint leurs points moyens.

**Question 4 :** Si $V(X) = 10$ et $\text{Cov}(X, Y) = -25$, alors la pente $a$ de la droite de régression est :  
A. $-0{,}4$  
B. $-2{,}5$  
C. $2{,}5$  
D. $-15$  
*Réponse correcte :* B — $a = \dfrac{-25}{10} = -2{,}5$.

**Question 5 :** Si la droite d'ajustement a pour équation $y = 2x + 3$ et $\overline{x} = 4$, que vaut $\overline{y}$ ?  
A. $8$  
B. $11$  
C. $5$  
D. $14$  
*Réponse correcte :* B — $G(\overline{x} ; \overline{y})$ appartient à la droite, donc $\overline{y} = 2(4) + 3 = 11$.

**Question 6 :** Que minimise la méthode des moindres carrés pour la droite de régression de $y$ en $x$ ?  
A. La somme des distances simples  
B. La somme des carrés des résidus verticaux $\sum (y_i - ax_i - b)^{2}$  
C. Le produit des abscisses  
D. Le coefficient de corrélation  
*Réponse correcte :* B — C'est l'origine du nom « moindres carrés ».

**Question 7 :** La droite de Mayer passe-t-elle aussi par le point moyen $G(\overline{x} ; \overline{y})$ ?  
A. Oui, lorsque les deux sous-nuages ont même effectif  
B. Jamais  
C. Uniquement si $a = 1$  
D. Uniquement si $r = 1$  
*Réponse correcte :* A — $G$ est le milieu de $[G_1 G_2]$ si les deux moitiés ont même effectif (et dans tous les cas le barycentre de $G_1$ et $G_2$ pondérés par leurs effectifs).

**Question 8 :** Avec la droite $y = 3x - 2$, quelle est la prévision de $y$ pour $x = 10$ ?  
A. $28$  
B. $30$  
C. $32$  
D. $4$  
*Réponse correcte :* A — $3(10) - 2 = 28$.
