# SÉQUENCE 11 : STATISTIQUES (PARTIE B : STATISTIQUE À DEUX VARIABLES ET MÉTHODE DE MAYER)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Représenter un nuage de points** $(x_i ; y_i)$ dans un repère orthogonal et calculer les coordonnées du **point moyen $G(\overline{x} ; \overline{y})$**.
2. **Déterminer l'équation de la droite d'ajustement de Mayer** $(G_1 G_2)$ après partition du nuage en deux sous-nuages.
3. **Utiliser la droite d'ajustement** pour estimer une valeur future (prévision).

---

## I. Activité préparatoire
Le nombre de clients (en centaines) d'une boutique à **Oyem** au cours des $4$ premiers trimestres est : $(1 ; 4)$, $(2 ; 7)$, $(3 ; 9)$, $(4 ; 12)$.
1. Placer ces $4$ points dans un repère et calculer le point moyen $G(\overline{x} ; \overline{y})$.
2. Calculer les points moyens $G_1$ des deux premiers trimestres et $G_2$ des deux derniers.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Nuage de points et point moyen
Soit une série statistique double $(x_i ; y_i)$ pour $1 \le i \le N$.
- L'ensemble des points $M_i(x_i ; y_i)$ forme le **nuage de points**.
- Le **point moyen** est $G(\overline{x} ; \overline{y})$ avec :
  $$\overline{x} = \dfrac{1}{N}\sum_{i=1}^{N} x_i \qquad \text{et} \qquad \overline{y} = \dfrac{1}{N}\sum_{i=1}^{N} y_i$$

### B. Ajustement linéaire par la méthode de Mayer
Lorsque le nuage a une forme allongée, on peut l'ajuster par une droite selon la méthode de Mayer :
1. Ranger les points par ordre croissant des abscisses $x_i$ et partager le nuage en **deux groupes** de même effectif (ou différant de $1$ si $N$ est impair).
2. Calculer le point moyen $G_1(\overline{x}_1 ; \overline{y}_1)$ du premier groupe et $G_2(\overline{x}_2 ; \overline{y}_2)$ du second groupe.
3. Tracer la droite $(G_1 G_2)$ et déterminer son équation $y = ax + b$ :
   $$a = \dfrac{\overline{y}_2 - \overline{y}_1}{\overline{x}_2 - \overline{x}_1} \qquad \text{et} \qquad b = \overline{y}_1 - a\,\overline{x}_1$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Droite de Mayer et prévision
On relève les ventes $y_i$ (en millions de FCFA) selon le rang de l'année $x_i$ :

| $x_i$ | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| $y_i$ | $12$ | $15$ | $18$ | $22$ | $25$ | $28$ |

1. Déterminer les coordonnées de $G_1$ et $G_2$.
2. En déduire l'équation de la droite de Mayer $(G_1 G_2)$ et estimer les ventes à l'année $x = 8$.

**Corrigé :**
1. Premier groupe ($x \in \{1, 2, 3\}$) : $\overline{x}_1 = 2$, $\overline{y}_1 = \dfrac{12 + 15 + 18}{3} = 15$, donc $G_1(2 ; 15)$.
   Second groupe ($x \in \{4, 5, 6\}$) : $\overline{x}_2 = 5$, $\overline{y}_2 = \dfrac{22 + 25 + 28}{3} = 25$, donc $G_2(5 ; 25)$.
2. $a = \dfrac{25 - 15}{5 - 2} = \dfrac{10}{3}$ et $b = 15 - \dfrac{10}{3}(2) = \dfrac{25}{3}$.
   Équation : $y = \dfrac{10}{3}x + \dfrac{25}{3}$.
   Pour $x = 8$ : $y = \dfrac{10}{3}(8) + \dfrac{25}{3} = \dfrac{105}{3} = 35$ millions de FCFA.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $6$ points ordonnés, la méthode de Mayer consiste à partager le nuage en :  
A. $3$ groupes de $2$ points  
B. $2$ groupes de $3$ points  
C. $6$ groupes de $1$ point  
D. $2$ groupes de $4$ et $2$ points  
*Réponse correcte :* B — *Explication :* On scinde le nuage en deux sous-nuages d'effectifs égaux ($3$ et $3$).

**Question 2 :** Si $G_1(2 ; 10)$ et $G_2(6 ; 18)$, le coefficient directeur de la droite de Mayer vaut :  
A. $2$  
B. $4$  
C. $0{,}5$  
D. $8$  
*Réponse correcte :* A — *Explication :* $a = \dfrac{18 - 10}{6 - 2} = \dfrac{8}{4} = 2$.
