# SÉQUENCE 14 : DÉRIVATION (PARTIE B : LECTURE GRAPHIQUE ET FONCTION DÉRIVÉE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Lire graphiquement le nombre dérivé $f'(a)$** comme coefficient directeur de la tangente tracée au point $A(a ; f(a))$.
2. **Déterminer l'équation réduite d'une tangente** à partir de deux points ou de $f(a)$ et $f'(a)$.
3. **Définir la fonction dérivée $f'$** sur un intervalle $I$.

---

## I. Activité préparatoire
Sur le graphique de la courbe $\mathscr{C}_f$, la tangente au point $A(1 ; 3)$ passe par le point $B(3 ; 7)$, et la tangente au point $C(4 ; 5)$ est horizontale.
1. Calculer le coefficient directeur de la droite $(AB)$. En déduire $f'(1)$.
2. Que vaut $f'(4)$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Lecture graphique du nombre dérivé
Si une tangente $(T)$ à la courbe $\mathscr{C}_f$ au point $A(a ; f(a))$ est tracée :
- **Méthode des deux points :** On repère un deuxième point $B(x_B ; y_B)$ appartenant à $(T)$. Le nombre dérivé $f'(a)$ est le **coefficient directeur** de $(T)$ :
  $$f'(a) = \dfrac{y_B - f(a)}{x_B - a}$$
- **Cas particulier :** Si $(T)$ est horizontale, $f'(a) = 0$.
- **Signe de $f'(a)$ :** Si la tangente « monte » de gauche à droite, $f'(a) > 0$ ; si elle « descend », $f'(a) < 0$.

### 2. Équation de la tangente et fonction dérivée
- L'équation de la tangente en $a$ est $y = f'(a)(x - a) + f(a)$.
- Si $f$ est dérivable en tout réel $x$ d'un intervalle $I$, la fonction $x \mapsto f'(x)$ est appelée **fonction dérivée de $f$** sur $I$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** La courbe $\mathscr{C}_f$ passe par $A(-1 ; 2)$ et sa tangente $(T)$ en $A$ passe par $B(1 ; -4)$. Déterminer $f(-1)$, $f'(-1)$ et l'équation de $(T)$.  
**Corrigé :**  
$f(-1) = 2$ (ordonnée de $A$).  
$f'(-1) = \dfrac{-4 - 2}{1 - (-1)} = \dfrac{-6}{2} = -3$.  
Équation de $(T)$ : $y = -3(x - (-1)) + 2 = -3(x + 1) + 2 = -3x - 1$.

**Exercice 2 :** Soit $f(x) = x^{2} + 2x$. En calculant $\lim_{h \to 0} \dfrac{f(x + h) - f(x)}{h}$, déterminer l'expression de la fonction dérivée $f'(x)$ pour tout $x \in \mathbb{R}$.  
**Corrigé :**  
$f(x + h) - f(x) = (x + h)^{2} + 2(x + h) - (x^{2} + 2x) = 2xh + h^{2} + 2h = h(2x + h + 2)$.  
En divisant par $h$ puis en faisant tendre $h \to 0$, on obtient $f'(x) = 2x + 2$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Graphiquement, si la tangente en $A(2 ; 5)$ passe par $B(4 ; 11)$, alors $f'(2)$ vaut :  
A. $2$  
B. $3$  
C. $5$  
D. $6$  
*Réponse correcte :* B — $\dfrac{11 - 5}{4 - 2} = \dfrac{6}{2} = 3$.

**Question 2 :** Si la tangente à $\mathscr{C}_f$ au point d'abscisse $3$ est parallèle à l'axe $(Ox)$, alors :  
A. $f(3) = 0$  
B. $f'(3) = 0$  
C. $f'(3) = 3$  
D. $f$ n'est pas dérivable en $3$  
*Réponse correcte :* B — Une droite horizontale a un coefficient directeur nul.

**Question 3 :** Si la tangente en $a$ a pour équation $y = -4x + 7$, alors $f'(a)$ vaut :  
A. $7$  
B. $-4$  
C. $4$  
D. $-7$  
*Réponse correcte :* B — Le coefficient directeur de $y = mx + p$ est $m = -4$.

**Question 4 :** Avec la tangente $y = -4x + 7$ au point d'abscisse $a = 1$, que vaut $f(1)$ ?  
A. $-4$  
B. $7$  
C. $3$  
D. $11$  
*Réponse correcte :* C — Le point de tangence appartient à la tangente : $f(1) = -4(1) + 7 = 3$.

**Question 5 :** Si $f'(x) = 3x - 1$ pour tout $x \in \mathbb{R}$, que vaut $f'(2)$ ?  
A. $2$  
B. $5$  
C. $6$  
D. $-1$  
*Réponse correcte :* B — $3(2) - 1 = 5$.

**Question 6 :** Si la tangente en $x_0$ « descend » de gauche à droite, alors :  
A. $f(x_0) < 0$  
B. $f'(x_0) < 0$  
C. $f'(x_0) > 0$  
D. $f'(x_0) = 0$  
*Réponse correcte :* B — Une pente négative correspond à une droite décroissante.

**Question 7 :** Deux tangentes parallèles ont :  
A. Le même point de contact  
B. Le même nombre dérivé (même pente)  
C. Des ordonnées opposées  
D. Un produit des pentes égal à $-1$  
*Réponse correcte :* B — Deux droites parallèles ont le même coefficient directeur.

**Question 8 :** La fonction dérivée de $f(x) = 5x + 4$ sur $\mathbb{R}$ est :  
A. $f'(x) = 4$  
B. $f'(x) = 5$  
C. $f'(x) = 5x$  
D. $f'(x) = 0$  
*Réponse correcte :* B — La pente de la droite $y = 5x + 4$ est $5$ en tout point.
