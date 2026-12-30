# SÉQUENCE 14 : STATISTIQUES (PARTIE C : TD SUR LES STATISTIQUES À DEUX VARIABLES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Construire un nuage de points** à l'échelle demandée et placer le point moyen $G(\overline{x} ; \overline{y})$.
2. **Déterminer l'équation de la droite de Mayer** et vérifier qu'elle passe par $G$ (lorsque les sous-nuages ont le même effectif).
3. **Exploiter l'ajustement affine** pour effectuer une prévision ou résoudre un problème économique/démographique.

---

## I. Activité préparatoire
Un commerce de **Port-Gentil** suit son chiffre d'affaires annuel $y$ (en millions de FCFA) sur $4$ ans : $(1 ; 20)$, $(2 ; 24)$, $(3 ; 27)$, $(4 ; 33)$.
1. Calculer $G(\overline{x} ; \overline{y})$.
2. Vérifier si la droite de Mayer $(G_1 G_2)$ passe par $G$.

---

## II. Points de méthode pour les TD de statistiques doubles

1. **Choix des unités graphiques :** respecter rigoureusement l'échelle imposée dans l'énoncé (ex. $1\text{ cm}$ pour $1$ an en abscisse, $1\text{ cm}$ pour $5$ millions en ordonnée).
2. **Cas d'un effectif impair $N = 2k + 1$ :** pour la méthode de Mayer, le point central est soit mis dans l'un des deux sous-nuages ($k+1$ et $k$), soit placé dans les deux, selon l'indication de l'énoncé.
3. **Prévision :** remplacer $x$ par la valeur future dans $y = ax + b$ (ou résoudre $ax + b = y_0$ pour trouver à partir de quelle année un seuil $y_0$ sera atteint).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Production agricole et prévision
La production de cacao (en tonnes) d'une coopérative du **Woleu-Ntem** évolue ainsi de 2021 à 2026 :

| Année | $2021$ | $2022$ | $2023$ | $2024$ | $2025$ | $2026$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Rang $x_i$ | $1$ | $2$ | $3$ | $4$ | $5$ | $6$ |
| Production $y_i$ | $40$ | $44$ | $51$ | $55$ | $60$ | $65$ |

1. Calculer les coordonnées du point moyen $G$.
2. Déterminer les points moyens $G_1$ (rangs $1$ à $3$) et $G_2$ (rangs $4$ à $6$), puis l'équation de $(G_1 G_2)$.
3. Quelle production peut-on prévoir en $2028$ (rang $x = 8$) ?

**Corrigé :**
1. $\overline{x} = \dfrac{1 + 2 + 3 + 4 + 5 + 6}{6} = 3{,}5$ ; $\overline{y} = \dfrac{40 + 44 + 51 + 55 + 60 + 65}{6} = \dfrac{315}{6} = 52{,}5$. Donc $G(3{,}5 ; 52{,}5)$.
2. $G_1$ : $\overline{x}_1 = 2$, $\overline{y}_1 = \dfrac{40 + 44 + 51}{3} = 45 \Rightarrow G_1(2 ; 45)$.
   $G_2$ : $\overline{x}_2 = 5$, $\overline{y}_2 = \dfrac{55 + 60 + 65}{3} = 60 \Rightarrow G_2(5 ; 60)$.
   $a = \dfrac{60 - 45}{5 - 2} = \dfrac{15}{3} = 5$, et $b = 45 - 5(2) = 35$.
   Équation de $(G_1 G_2)$ : $y = 5x + 35$.
   *(Vérification : $5(3{,}5) + 35 = 17{,}5 + 35 = 52{,}5$, la droite passe bien par $G$.)*
3. En $2028$ ($x = 8$) : $y = 5(8) + 35 = 75\text{ tonnes}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Avec l'ajustement $y = 4x + 20$ où $x = 1$ correspond à $2020$, l'estimation pour $2025$ ($x = 6$) est :  
A. $40$  
B. $44$  
C. $24$  
D. $48$  
*Réponse correcte :* B — *Explication :* $y = 4(6) + 20 = 44$.

**Question 2 :** Avec $y = 5x + 35$, à partir de quel rang $x$ la production dépasse-t-elle $80$ ?  
A. $x = 8$  
B. $x = 9$  
C. $x = 10$  
D. $x = 7$  
*Réponse correcte :* C — *Explication :* $5x + 35 > 80 \Leftrightarrow 5x > 45 \Leftrightarrow x > 9$, donc à partir de $x = 10$.
