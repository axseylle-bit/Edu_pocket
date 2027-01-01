# SÉQUENCE 17 (PARTIE A) : STATISTIQUES (PARTIE B : MÉTHODE DE MAYER ET MOINDRES CARRÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Déterminer l'équation de la droite d'ajustement par la méthode de Mayer** (en scindant le nuage en deux sous-nuages $G_1$ et $G_2$).
2. **Déterminer l'équation de la droite de régression de $y$ en $x$ par la méthode des moindres carrés** ($y = ax + b$).
3. **Effectuer des prévisions** (interpolations ou extrapolations) à l'aide de la droite d'ajustement affine.

---

## I. Activité préparatoire
Le nombre d'abonnés internet (en milliers) dans une ville du Gabon est donné sur $4$ années : $(1 ; 12)$, $(2 ; 15)$, $(3 ; 19)$, $(4 ; 22)$.
1. Calculer les points moyens $G_1$ des $2$ premières années et $G_2$ des $2$ dernières années.
2. Déterminer l'équation de la droite $(G_1 G_2)$ et prévoir le nombre d'abonnés à l'année $5$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Ajustement affine par la méthode de Mayer
1. On ordonne les points du nuage par abscisses croissantes et on partage le nuage en **deux sous-nuages** d'effectifs égaux (ou différant de $1$ si $N$ est impair).
2. On calcule les points moyens $G_1(\overline{x}_1 ; \overline{y}_1)$ du premier sous-nuage et $G_2(\overline{x}_2 ; \overline{y}_2)$ du second sous-nuage.
3. La **droite de Mayer** est la droite $(G_1 G_2)$ d'équation $y = ax + b$ avec :
   $$a = \dfrac{\overline{y}_2 - \overline{y}_1}{\overline{x}_2 - \overline{x}_1} \qquad \text{et} \qquad b = \overline{y}_1 - a\,\overline{x}_1$$
   *(Remarque : la droite de Mayer passe également par le point moyen global $G(\overline{x} ; \overline{y})$ lorsque les deux sous-nuages ont le même effectif.)*

### B. Méthode des moindres carrés (Droite de régression de $y$ en $x$)
La droite d'ajustement de $y$ en $x$ par la méthode des moindres carrés est l'unique droite $(D) : y = ax + b$ passant par $G(\overline{x} ; \overline{y})$ et minimisant la somme des carrés des écarts verticaux $\sum (y_i - (ax_i + b))^{2}$. Ses coefficients sont :
$$a = \dfrac{\text{Cov}(X ; Y)}{V(X)} \qquad \text{et} \qquad b = \overline{y} - a\,\overline{x}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Méthode de Mayer et moindres carrés
On donne une série de $6$ observations :

| $x_i$ | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| $y_i$ | $10$ | $12$ | $14$ | $17$ | $19$ | $24$ |

1. Déterminer la droite d'ajustement par la méthode de Mayer.
2. Sachant que $\overline{x} = 3{,}5$, $\overline{y} = 16$, $V(X) = \dfrac{35}{12}$ et $\text{Cov}(X ; Y) = \dfrac{91}{12}$, déterminer la droite des moindres carrés.

**Corrigé :**
1. $G_1$ (pour $x \in \{1, 2, 3\}$) : $\overline{x}_1 = 2$, $\overline{y}_1 = \dfrac{10 + 12 + 14}{3} = 12$, donc $G_1(2 ; 12)$.
   $G_2$ (pour $x \in \{4, 5, 6\}$) : $\overline{x}_2 = 5$, $\overline{y}_2 = \dfrac{17 + 19 + 24}{3} = 20$, donc $G_2(5 ; 20)$.
   Coefficient directeur : $a = \dfrac{20 - 12}{5 - 2} = \dfrac{8}{3} \approx 2{,}67$, et $b = 12 - \dfrac{8}{3}(2) = \dfrac{20}{3} \approx 6{,}67$.
   Droite de Mayer : $y = \dfrac{8}{3}x + \dfrac{20}{3}$.
2. Moindres carrés : $a = \dfrac{\dfrac{91}{12}}{\dfrac{35}{12}} = \dfrac{91}{35} = 2{,}6$, et $b = 16 - 2{,}6(3{,}5) = 16 - 9{,}1 = 6{,}9$.
   Droite de régression : $y = 2{,}6x + 6{,}9$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La droite de régression des moindres carrés $y = ax + b$ passe toujours par :  
A. L'origine $O(0 ; 0)$  
B. Le premier point $(x_1 ; y_1)$  
C. Le point moyen $G(\overline{x} ; \overline{y})$  
D. Le point $(1 ; 1)$  
*Réponse correcte :* C — *Explication :* $b = \overline{y} - a\overline{x} \Leftrightarrow \overline{y} = a\overline{x} + b$.

**Question 2 :** Si $\text{Cov}(X ; Y) = 12$ et $V(X) = 4$, le coefficient directeur de la droite de régression de $y$ en $x$ vaut :  
A. $48$  
B. $3$  
C. $\dfrac{1}{3}$  
D. $8$  
*Réponse correcte :* B — *Explication :* $a = \dfrac{\text{Cov}(X ; Y)}{V(X)} = \dfrac{12}{4} = 3$.
