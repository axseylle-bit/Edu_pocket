# SÉQUENCE 3 : PROGRAMMATION LINÉAIRE

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 (Semaine 5 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Traduire un problème d'optimisation économique** (maximiser un profit ou minimiser un coût) en un système de contraintes et une **fonction objectif** $Z = ax + by$.
2. **Déterminer l'optimum (maximum ou minimum)** d'une fonction objectif linéaire sur un polygone des contraintes par la méthode des sommets ou des droites parallèles.

---

## I. Activité préparatoire
Une menuiserie de **Ntoum** fabrique $x$ tables et $y$ chaises par semaine. Le profit est de $15\,000\text{ FCFA}$ par table et $6\,000\text{ FCFA}$ par chaise.
1. Exprimer le profit hebdomadaire total $P(x ; y)$ en fonction de $x$ et $y$.
2. Si les contraintes de bois et de main-d'œuvre limitent la production aux sommets $(0 ; 0)$, $(10 ; 0)$, $(6 ; 8)$ et $(0 ; 12)$, quel couple $(x ; y)$ maximise le profit ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Structure d'un problème de programmation linéaire
Un programme linéaire comporte deux éléments :
1. **Les contraintes :** un système d'inéquations linéaires traduisant les limites de ressources (budget, temps, matières premières, $x \ge 0$, $y \ge 0$). Elles définissent un **polygone des contraintes** convexe dans le plan.
2. **La fonction objectif (ou fonction économique) :** une expression linéaire $Z = \alpha x + \beta y$ à **maximiser** (chiffre d'affaires, bénéfice) ou à **minimiser** (coût de production, temps).

### B. Théorème fondamental de la programmation linéaire
Si le polygone des contraintes est borné et non vide, alors la fonction objectif $Z = \alpha x + \beta y$ atteint son maximum et son minimum en **au moins un sommet** du polygone des contraintes.

**Deux méthodes de résolution :**
1. **Méthode algébrique (calcul aux sommets) :** On calcule les coordonnées de tous les sommets du polygone, puis on évalue $Z$ en chaque sommet et on retient la plus grande (ou plus petite) valeur.
2. **Méthode graphique (droites parallèles / isocoût ou isoprofit) :** On trace la droite $\Delta_0 : \alpha x + \beta y = 0$ passant par $O$, puis on la déplace parallèlement à elle-même jusqu'au dernier sommet touché dans le polygone des contraintes.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Maximisation d'un bénéfice
Un atelier de couture à **Libreville** confectionne $x$ tenues traditionnelles et $y$ chemises par semaine, avec $x, y \in \mathbb{N}$. Les contraintes sont :
$$\begin{cases} x \ge 0,\; y \ge 0 \\ x + y \le 12 \\ x + 2y \le 16 \end{cases}$$
Le bénéfice est de $5\,000\text{ FCFA}$ par tenue et $8\,000\text{ FCFA}$ par chemise, soit $B(x ; y) = 5\,000x + 8\,000y$.
Déterminer la production hebdomadaire qui maximise le bénéfice.

**Corrigé :**
1. On trace les droites $(D_1) : x + y = 12$ et $(D_2) : x + 2y = 16$.
2. Les sommets du polygone des contraintes sont :
   - $O(0 ; 0)$ ;
   - $A(12 ; 0)$ ;
   - $C(0 ; 8)$ ;
   - $B$ intersection de $x + y = 12$ et $x + 2y = 16$ : par soustraction $y = 4$, d'où $x = 8$, soit $B(8 ; 4)$.
3. Calcul du bénéfice en chaque sommet :
   - $B(0 ; 0) = 0\text{ FCFA}$ ;
   - $B(12 ; 0) = 60\,000\text{ FCFA}$ ;
   - $B(0 ; 8) = 64\,000\text{ FCFA}$ ;
   - $B(8 ; 4) = 5\,000(8) + 8\,000(4) = 40\,000 + 32\,000 = 72\,000\text{ FCFA}$.
4. **Conclusion :** Le bénéfice maximal est de **$72\,000\text{ FCFA}$**, atteint pour **$8$ tenues et $4$ chemises**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'optimum d'une fonction objectif linéaire sur un polygone des contraintes borné est toujours atteint :  
A. Au centre du polygone  
B. En l'origine $(0 ; 0)$  
C. En au moins un sommet du polygone  
D. Hors du polygone  
*Réponse correcte :* C — *Explication :* C'est le théorème fondamental de la programmation linéaire.

**Question 2 :** Si $Z = 3x + 4y$ et que les sommets du polygone sont $(0 ; 0)$, $(6 ; 0)$, $(4 ; 3)$ et $(0 ; 5)$, le maximum de $Z$ vaut :  
A. $18$  
B. $20$  
C. $24$  
D. $28$  
*Réponse correcte :* C — *Explication :* En $(4 ; 3)$, $Z = 3(4) + 4(3) = 24$, supérieur à $0$, $18$ et $20$.
