# SÉQUENCE 12 : SYSTÈMES LINÉAIRES (ÉQUATIONS DANS $\mathbb{R}^{3}$ ET INÉQUATIONS DANS $\mathbb{R}^{2}$)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Résoudre un système de $3$ équations linéaires à $3$ inconnues** dans $\mathbb{R}^{3}$ (par substitution ou pivot de Gauss).
2. **Résoudre graphiquement un système de $3$ inéquations linéaires dans $\mathbb{R}^{2}$**.
3. **Modéliser et résoudre des problèmes concrets** (économie, gestion, mélanges) par des systèmes linéaires.

---

## I. Activité préparatoire
Une boulangerie vend trois sortes de gâteaux ($A$, $B$, $C$) :
- $1$ gâteau $A$, $1$ gâteau $B$ et $1$ gâteau $C$ coûtent $2\,500\text{ FCFA}$.
- $2$ gâteaux $A$ et $1$ gâteau $B$ coûtent $2\,200\text{ FCFA}$.
- $1$ gâteau $B$ et $1$ gâteau $C$ coûtent $1\,800\text{ FCFA}$.
Traduire ce problème par un système de $3$ équations à $3$ inconnues et trouver le prix de chaque gâteau.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Systèmes de $3$ équations linéaires dans $\mathbb{R}^{3}$
Pour résoudre un système de $3$ équations à $3$ inconnues $(x ; y ; z)$ :
- **Méthode par substitution :** Exprimer une inconnue en fonction des deux autres dans une équation simple, puis remplacer dans les deux autres équations pour obtenir un système $2 \times 2$.
- **Méthode du pivot de Gauss :** Combiner les lignes ($L_i \leftarrow L_i + \lambda L_j$) pour éliminer $x$ dans $L_2$ et $L_3$, puis éliminer $y$ dans $L_3$ et obtenir un système triangulaire.

### 2. Systèmes d'inéquations linéaires dans $\mathbb{R}^{2}$ (Programmation linéaire)
Chaque inéquation du type $ax + by + c \le 0$ (ou $\ge 0$) partage le plan en deux demi-plans délimités par la droite frontière $(D) : ax + by + c = 0$.
1. Tracer chaque droite frontière dans le repère.
2. Tester un point (souvent l'origine $O(0 ; 0)$ si elle n'est pas sur la droite) pour savoir quel demi-plan hachurer (on hachure souvent la partie **non solution** pour laisser en blanc la région solution).
3. L'ensemble solution est l'**intersection** des demi-plans (polygone convexe des contraintes).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $\mathbb{R}^{3}$ :
$$\begin{cases} x + y + z = 10 & (L_1) \\ 2x - y + z = 7 & (L_2) \\ x + 2y - z = 5 & (L_3) \end{cases}$$
**Corrigé :**  
$L_1 + L_3$ élimine $z$ : $2x + 3y = 15$.  
$L_2 - L_1$ élimine $z$ : $x - 2y = -3 \Rightarrow x = 2y - 3$.  
En remplaçant dans $2x + 3y = 15$ : $2(2y - 3) + 3y = 15 \Rightarrow 7y - 6 = 15 \Rightarrow 7y = 21 \Rightarrow y = 3$.  
Alors $x = 2(3) - 3 = 3$ et $z = 10 - 3 - 3 = 4$.  
Solution : $S = \{(3 ; 3 ; 4)\}$.

**Exercice 2 :** Le point $M(2 ; 1)$ appartient-il à l'ensemble solution de $\begin{cases} x + y \le 4 \\ 2x - y \ge 1 \\ x \ge 0 \end{cases}$ ?  
**Corrigé :** $2 + 1 = 3 \le 4$ (vrai) ; $2(2) - 1 = 3 \ge 1$ (vrai) ; $2 \ge 0$ (vrai). Oui, $M(2 ; 1)$ est solution.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans le système $\begin{cases} x + y + z = 9 \\ y + z = 6 \\ 2z = 8 \end{cases}$, que vaut $x$ ?  
A. $2$  
B. $3$  
C. $4$  
D. $1$  
*Réponse correcte :* B — $z = 4$, $y = 6 - 4 = 2$, $x = 9 - 2 - 4 = 3$.

**Question 2 :** Graphiquement, l'ensemble des points $M(x ; y)$ vérifiant $ax + by + c \ge 0$ est :  
A. Une droite  
B. Un demi-plan  
C. Un cercle  
D. Un segment  
*Réponse correcte :* B — Une inéquation du 1er degré à $2$ inconnues définit un demi-plan.

**Question 3 :** L'ensemble des solutions d'un système de $3$ inéquations linéaires dans $\mathbb{R}^{2}$ est :  
A. La réunion des $3$ demi-plans  
B. L'intersection des $3$ demi-plans  
C. Toujours vide  
D. Un point unique  
*Réponse correcte :* B — Les $3$ contraintes doivent être vérifiées simultanément.

**Question 4 :** Le point $O(0 ; 0)$ vérifie-t-il l'inéquation $3x - 2y + 5 \le 0$ ?  
A. Oui  
B. Non  
C. Seulement si $x = 1$  
D. Impossible à dire  
*Réponse correcte :* B — $3(0) - 2(0) + 5 = 5$, qui n'est pas $\le 0$.

**Question 5 :** Si dans un système $3 \times 3$ on obtient $0 = 4$, le système a :  
A. Une solution unique  
B. Une infinité de solutions  
C. Aucune solution  
D. $(0 ; 0 ; 4)$ comme solution  
*Réponse correcte :* C — Égalité impossible, donc $S = \emptyset$.

**Question 6 :** Dans le système de l'activité préparatoire ($A+B+C = 2\,500$, $2A+B = 2\,200$, $B+C = 1\,800$), que vaut $A$ ?  
A. $500$  
B. $700$  
C. $800$  
D. $1\,000$  
*Réponse correcte :* B — $A = (A + B + C) - (B + C) = 2\,500 - 1\,800 = 700\text{ FCFA}$.

**Question 7 :** La droite frontière associée à $2x + y \le 6$ passe par :  
A. $(0 ; 6)$ et $(3 ; 0)$  
B. $(6 ; 0)$ et $(0 ; 3)$  
C. $(2 ; 1)$ et $(0 ; 0)$  
D. $(1 ; 2)$ et $(3 ; 3)$  
*Réponse correcte :* A — $2(0) + 6 = 6$ et $2(3) + 0 = 6$.

**Question 8 :** Lequel de ces triplets est solution de $\begin{cases} x - y + z = 2 \\ x + y - z = 0 \\ 2x + y + z = 5 \end{cases}$ ?  
A. $(1 ; 1 ; 2)$  
B. $(1 ; 0 ; 1)$  
C. $(2 ; 1 ; 1)$  
D. $(0 ; 1 ; 3)$  
*Réponse correcte :* A — $1 - 1 + 2 = 2$ ; $1 + 1 - 2 = 0$ ; $2(1) + 1 + 2 = 5$.
