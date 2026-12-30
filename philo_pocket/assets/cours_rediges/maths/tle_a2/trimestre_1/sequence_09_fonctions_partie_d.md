# SÉQUENCE 9 : FONCTIONS (PARTIE D : DÉRIVATION — CALCULS ET APPLICATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Calculer la fonction dérivée $f'$** des fonctions usuelles, sommes, produits et quotients.
2. **Déterminer l'équation de la tangente** à $\mathcal{C}_f$ au point d'abscisse $a$ : $y = f'(a)(x - a) + f(a)$.
3. **Déduire le sens de variation et les extrémums** d'une fonction à partir du signe de $f'(x)$.

---

## I. Activité préparatoire
Soit $f(x) = x^{2} - 4x + 3$.
1. Calculer $f'(x)$ et résoudre $f'(x) = 0$.
2. Étudier le signe de $f'(x)$ et vérifier que $f$ admet un minimum en $x = 2$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivées usuelles et opérations
- $(k)' = 0$, $(ax + b)' = a$, $(x^n)' = n x^{n-1}$, $\left(\dfrac{1}{x}\right)' = -\dfrac{1}{x^{2}}$, $(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}$.
- **Opérations :** $(u + v)' = u' + v'$, $(ku)' = ku'$, $(uv)' = u'v + uv'$, $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^{2}}$.

### B. Applications : Tangente et Sens de variation
- **Tangente en $a$ :** $y = f'(a)(x - a) + f(a)$.
- **Variations :**
  - Si $f'(x) \ge 0$ sur $I$, alors $f$ est **croissante** sur $I$.
  - Si $f'(x) \le 0$ sur $I$, alors $f$ est **décroissante** sur $I$.
  - Si $f'$ s'annule en $x_0$ en changeant de signe, $f(x_0)$ est un **extrémum local** (maximum ou minimum).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Dérivées, tangente et variations
Soit $f(x) = \dfrac{2x + 1}{x - 1}$ sur $\mathbb{R} \setminus \{1\}$.
1. Calculer $f'(x)$ et en déduire le sens de variation de $f$ sur $]-\infty ; 1[$ et sur $]1 ; +\infty[$.
2. Déterminer l'équation de la tangente à $\mathcal{C}_f$ au point d'abscisse $a = 2$.

**Corrigé :**
1. $f'(x) = \dfrac{2(x - 1) - 1(2x + 1)}{(x - 1)^{2}} = \dfrac{2x - 2 - 2x - 1}{(x - 1)^{2}} = -\dfrac{3}{(x - 1)^{2}}$.
   Comme $(x - 1)^{2} > 0$, on a $f'(x) < 0$ pour tout $x \neq 1$. Donc $f$ est **strictement décroissante** sur $]-\infty ; 1[$ et sur $]1 ; +\infty[$.
2. $f(2) = \dfrac{5}{1} = 5$ et $f'(2) = -\dfrac{3}{(2 - 1)^{2}} = -3$.
   Tangente en $2$ : $y = -3(x - 2) + 5$, soit $y = -3x + 11$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = 3x^{3} - 4x^{2} + 5x - 1$ est :  
A. $9x^{2} - 8x + 5$  
B. $3x^{2} - 4x + 5$  
C. $9x^{2} - 4x + 5$  
D. $6x^{2} - 8x + 5$  
*Réponse correcte :* A — *Explication :* $(3x^{3})' = 9x^{2}$, $(-4x^{2})' = -8x$, $(5x)' = 5$, $(-1)' = 0$.

**Question 2 :** Si $f'(x) > 0$ sur $[1 ; 5]$, alors sur $[1 ; 5]$ la fonction $f$ est :  
A. Positive  
B. Strictement croissante  
C. Strictement décroissante  
D. Constante  
*Réponse correcte :* B — *Explication :* Une dérivée strictement positive implique que $f$ est strictement croissante.
