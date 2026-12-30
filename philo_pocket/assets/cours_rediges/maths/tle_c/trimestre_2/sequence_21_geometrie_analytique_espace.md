# SÉQUENCE 21 : GÉOMÉTRIE ANALYTIQUE DE L'ESPACE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Utiliser le produit scalaire** pour déterminer l'équation d'un plan, d'une sphère et la **distance d'un point à un plan**.
2. **Manipuler les représentations paramétriques** de droites et de plans.
3. **Étudier les positions relatives** (droite-plan, plan-plan, droite-droite, plan-sphère et cercle d'intersection).

---

## I. Activité préparatoire
On donne la sphère $(S)$ de centre $\Omega(1 ; 2 ; -1)$ et de rayon $R = 5$, et le plan $(P) : 2x + y - 2z + 3 = 0$.
1. Calculer la distance $d = d(\Omega, (P))$.
2. En comparant $d$ à $R$, déterminer la nature de l'intersection $(S) \cap (P)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Plan $(P)$ de vecteur normal $\vec{n}(a ; b ; c) \neq \vec{0}$ :** $ax + by + cz + d = 0$.
- **Distance de $A(x_A ; y_A ; z_A)$ à $(P)$ :** $d(A, (P)) = \dfrac{|ax_A + by_A + cz_A + d|}{\sqrt{a^{2} + b^{2} + c^{2}}}$.
- **Intersection plan-sphère :** Soit $d = d(\Omega, (P))$ et $H$ le projeté orthogonal de $\Omega$ sur $(P)$ :
  - Si $d > R$ : $(P) \cap (S) = \varnothing$.
  - Si $d = R$ : $(P)$ est **tangent** à $(S)$ en $H$.
  - Si $d < R$ : $(P) \cap (S)$ est le **cercle** du plan $(P)$ de centre $H$ et de rayon $r = \sqrt{R^{2} - d^{2}}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Intersection d'un plan et d'une sphère
Soit $(S) : x^{2} + y^{2} + z^{2} - 2x - 4y + 2z - 19 = 0$ et $(P) : 2x + y - 2z + 3 = 0$.
1. Déterminer le centre $\Omega$ et le rayon $R$ de $(S)$.
2. Montrer que $(P) \cap (S)$ est un cercle dont on précisera le centre $H$ et le rayon $r$.

**Corrigé :**
1. $(x - 1)^{2} + (y - 2)^{2} + (z + 1)^{2} = 19 + 1 + 4 + 1 = 25 = 5^{2}$. Donc $\Omega(1 ; 2 ; -1)$ et $R = 5$.
2. $d(\Omega, (P)) = \dfrac{|2(1) + 2 - 2(-1) + 3|}{\sqrt{4 + 1 + 4}} = \dfrac{9}{3} = 3 < R = 5$.
   Donc $(P) \cap (S)$ est un cercle de rayon $r = \sqrt{5^{2} - 3^{2}} = \sqrt{16} = 4$.
   La droite $(\Omega H)$ passant par $\Omega$ dirigée par $\vec{n}(2 ; 1 ; -2)$ a pour représentation $x = 1 + 2t$, $y = 2 + t$, $z = -1 - 2t$.
   $H \in (P) \Rightarrow 2(1 + 2t) + (2 + t) - 2(-1 - 2t) + 3 = 0 \Leftrightarrow 9t + 9 = 0 \Leftrightarrow t = -1$.
   Donc le centre du cercle est $H(-1 ; 1 ; 1)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si la distance du centre d'une sphère de rayon $R = 5$ à un plan $(P)$ vaut $4$, alors $(P) \cap (S)$ est un cercle de rayon :  
A. $1$  
B. $3$  
C. $\sqrt{41}$  
D. $4$  
*Réponse correcte :* B — *Explication :* $r = \sqrt{R^{2} - d^{2}} = \sqrt{25 - 16} = 3$.

**Question 2 :** Deux droites de l'espace dont les vecteurs directeurs ne sont pas colinéaires et qui n'ont aucun point commun sont :  
A. Parallèles  
B. Sécantes  
C. Non coplanaires  
D. Perpendiculaires  
*Réponse correcte :* C — *Explication :* Dans l'espace, deux droites sans point commun sont soit parallèles, soit non coplanaires.
