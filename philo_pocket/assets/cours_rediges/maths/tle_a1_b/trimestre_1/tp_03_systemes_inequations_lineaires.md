# TP 3 : SYSTÈMES D'INÉQUATIONS LINÉAIRES

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 (Semaine 5 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Représenter graphiquement dans un repère le demi-plan solution** d'une inéquation linéaire à deux inconnues $ax + by + c \ge 0$ (ou $\le 0$).
2. **Déterminer graphiquement le polygone des contraintes** (ensemble des solutions) d'un système d'inéquations linéaires dans $\mathbb{R}^{2}$.
3. **Identifier les coordonnées des sommets** du polygone des contraintes en vue de la programmation linéaire.

---

## I. Activité préparatoire
Dans un repère orthonormé $(O, I, J)$, on trace la droite $(D)$ d'équation $x + 2y = 6$.
1. Vérifier que le point $O(0 ; 0)$ n'appartient pas à $(D)$ et tester le signe de $x + 2y - 6$ en $O(0 ; 0)$.
2. En déduire quel demi-plan correspond à l'inéquation $x + 2y \le 6$.

---

## II. Méthode de résolution graphique dans $\mathbb{R}^{2}$

Soit une inéquation du type $ax + by + c \le 0$ (ou $\ge 0$, $< 0$, $> 0$).
1. **Tracer la droite frontière $(D)$** d'équation $ax + by + c = 0$ en choisissant deux points simples (souvent les intersections avec les axes : $x = 0$ et $y = 0$).
   - Trait **plein** si l'inégalité est large ($\le$ ou $\ge$).
   - Trait **pointillé** si l'inégalité est stricte ($<$ ou $>$).
2. **Tester un point test** n'appartenant pas à $(D)$ (le plus souvent $O(0 ; 0)$ si $(D)$ ne passe pas par l'origine).
   - Si ses coordonnées vérifient l'inéquation, le demi-plan solution est celui qui contient ce point.
   - Sinon, c'est l'autre demi-plan.
3. **Pour un système d'inéquations :** On hachure la partie qui **ne convient pas** pour chaque contrainte ; la région laissée **blanche** (non hachurée) représente l'ensemble des solutions (appelé **domaine des contraintes**).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Système de contraintes de production
Résoudre graphiquement le système d'inéquations dans $\mathbb{R}^{2}$ :
$$\begin{cases} x \ge 0 \\ y \ge 0 \\ x + y \le 5 \\ 2x + y \le 8 \end{cases}$$

**Corrigé :**
1. Les contraintes $x \ge 0$ et $y \ge 0$ limitent l'étude au premier quadrant (on hachure $x < 0$ et $y < 0$).
2. On trace $(D_1) : x + y = 5$ passant par $(0 ; 5)$ et $(5 ; 0)$. En $O(0 ; 0)$, $0 + 0 \le 5$ est vrai : on conserve le demi-plan contenant $O$ et on hachure l'autre.
3. On trace $(D_2) : 2x + y = 8$ passant par $(0 ; 8)$ et $(4 ; 0)$. En $O(0 ; 0)$, $0 \le 8$ est vrai : on conserve le demi-plan contenant $O$.
4. Le domaine solution non hachuré est un **quadrilatère convexe** $OABC$ dont les sommets sont :
   - $O(0 ; 0)$ ;
   - $A(4 ; 0)$ (intersection de $y = 0$ et $2x + y = 8$) ;
   - $B(3 ; 2)$ (intersection de $x + y = 5$ et $2x + y = 8$) ;
   - $C(0 ; 5)$ (intersection de $x = 0$ et $x + y = 5$).

### Exercice 2 : Vérification d'appartenance
Dans le système de l'Exercice 1, les points $M(2 ; 2)$ et $N(3 ; 3)$ appartiennent-ils au domaine solution ?

**Corrigé :**
- Pour $M(2 ; 2)$ : $2 \ge 0$, $2 \ge 0$, $2 + 2 = 4 \le 5$ et $2(2) + 2 = 6 \le 8$. Toutes les inéquations sont vérifiées : $M$ appartient au domaine.
- Pour $N(3 ; 3)$ : $3 + 3 = 6 > 5$. La troisième contrainte n'est pas vérifiée : $N$ n'appartient pas au domaine.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour l'inéquation $3x - 2y \ge 6$, le point $O(0 ; 0)$ appartient-il au demi-plan solution ?  
A. Oui  
B. Non  
C. Il est sur la droite frontière  
D. On ne peut pas savoir  
*Réponse correcte :* B — *Explication :* En $O(0 ; 0)$, $3(0) - 2(0) = 0$, qui n'est pas $\ge 6$.

**Question 2 :** L'intersection des droites $x + y = 7$ et $x - y = 1$ a pour coordonnées :  
A. $(3 ; 4)$  
B. $(4 ; 3)$  
C. $(5 ; 2)$  
D. $(2 ; 5)$  
*Réponse correcte :* B — *Explication :* En additionnant, $2x = 8 \Rightarrow x = 4$, puis $y = 3$.
