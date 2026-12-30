# SÉQUENCE 24 : DÉRIVATION (PARTIE D : SENS DE VARIATION ET SIGNE DE LA DÉRIVÉE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Relier le signe de la dérivée $f'(x)$** au sens de variation d'une fonction dérivable sur un intervalle $I$.
2. **Dresser un tableau de variations** complet à partir de l'étude du signe de $f'(x)$.
3. **Caractériser les fonctions constantes** sur un intervalle par la nullité de leur dérivée.

---

## I. Activité préparatoire
On considère la fonction $f(x) = x^{2} - 4x + 5$ définie sur $\mathbb{R}$.
1. Calculer $f'(x)$ et étudier le signe de $f'(x)$ sur $\mathbb{R}$.
2. Tracer la parabole associée : sur quel intervalle $f$ est-elle décroissante ? Croissante ? Comparer avec le signe de $f'(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Théorème fondamental (variations et signe de $f'$)
Soit $f$ une fonction dérivable sur un **intervalle** $I$ :
- Si $\forall x \in I,\; f'(x) \ge 0$, alors $f$ est **croissante** sur $I$. (Si $f'(x) > 0$ sauf éventuellement en des points isolés, $f$ est **strictement croissante** sur $I$.)
- Si $\forall x \in I,\; f'(x) \le 0$, alors $f$ est **décroissante** sur $I$. (Si $f'(x) < 0$ sauf en des points isolés, $f$ est **strictement décroissante** sur $I$.)

### 2. Caractérisation des fonctions constantes
Une fonction dérivable $f$ sur un intervalle $I$ est **constante** sur $I$ si et seulement si :
$$\forall x \in I,\quad f'(x) = 0$$

### 3. Méthode pratique
1. Calculer $f'(x)$ et factoriser (ou mettre au même dénominateur).
2. Résoudre $f'(x) = 0$ et dresser le tableau de signes de $f'(x)$ sur $D_f$.
3. En déduire le tableau de variations de $f$ (flèches $\nearrow$ et $\searrow$ et valeurs aux bornes).

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier les variations de $f(x) = x^{3} - 3x^{2} + 4$ sur $\mathbb{R}$.  
**Corrigé :**  
$f'(x) = 3x^{2} - 6x = 3x(x - 2)$.  
Racines de $f'$ : $x = 0$ et $x = 2$. Comme le coefficient de $x^{2}$ est $3 > 0$ :
- $f'(x) > 0$ sur $]-\infty ; 0[$ et $]2 ; +\infty[$ : $f$ est strictement croissante.
- $f'(x) < 0$ sur $]0 ; 2[$ : $f$ est strictement décroissante.  
Valeurs remarquables : $f(0) = 4$ et $f(2) = 8 - 12 + 4 = 0$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f'(x) > 0$ sur l'intervalle $[2 ; 7]$, alors $f$ est sur $[2 ; 7]$ :  
A. Positive  
B. Strictement croissante  
C. Strictement décroissante  
D. Constante  
*Réponse correcte :* B — Dérivée positive $\implies$ fonction croissante.

**Question 2 :** Si $f'(x) < 0$ sur $]-\infty ; 1[$, alors $f$ est sur $]-\infty ; 1[$ :  
A. Négative  
B. Strictement décroissante  
C. Strictement croissante  
D. Nulle  
*Réponse correcte :* B — Dérivée négative $\implies$ fonction décroissante.

**Question 3 :** Une fonction dérivable sur $[0 ; 5]$ est constante si et seulement si pour tout $x \in [0 ; 5]$ :  
A. $f(x) = 0$  
B. $f'(x) = 0$  
C. $f'(x) = 1$  
D. $f(x) > 0$  
*Réponse correcte :* B — Caractérisation des fonctions constantes.

**Question 4 :** Soit $f(x) = 2x^{2} - 12x + 1$. Sur quel intervalle $f$ est-elle décroissante ?  
A. $]-\infty ; 3]$  
B. $[3 ; +\infty[$  
C. $]-\infty ; 6]$  
D. $\mathbb{R}$  
*Réponse correcte :* A — $f'(x) = 4x - 12 \le 0 \iff x \le 3$.

**Question 5 :** Si $f(x) = \dfrac{1}{x}$ sur $]0 ; +\infty[$, sa dérivée $f'(x) = -\dfrac{1}{x^{2}}$ est :  
A. Positive, donc $f$ croissante  
B. Négative, donc $f$ décroissante  
C. Nulle en $1$  
D. Positive sur $]1 ; +\infty[$  
*Réponse correcte :* B — $-\dfrac{1}{x^{2}} < 0$ pour tout $x \neq 0$.

**Question 6 :** Soit $f$ dérivable avec $f'(x) = (x - 1)(x + 4)$. Sur $[-4 ; 1]$, $f$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Positive  
*Réponse correcte :* B — Entre les racines $-4$ et $1$, le trinôme $x^{2} + 3x - 4$ est négatif.

**Question 7 :** Le signe de $f'(x) = \dfrac{5}{(x - 2)^{2}}$ sur $\mathbb{R} \setminus \{2\}$ est :  
A. Positif sur $]2 ; +\infty[$ et négatif sur $]-\infty ; 2[$  
B. Toujours strictement positif  
C. Toujours négatif  
D. Nul en $2$  
*Réponse correcte :* B — $5 > 0$ et $(x - 2)^{2} > 0$, donc $f$ est croissante sur chacun des deux intervalles.

**Question 8 :** Si $f$ est croissante sur $[1 ; 4]$, alors pour tout $x \in [1 ; 4]$ :  
A. $f(x) \ge 0$  
B. $f'(x) \ge 0$  
C. $f'(x) \le 0$  
D. $f'(x) = 1$  
*Réponse correcte :* B — La dérivée d'une fonction croissante est positive ou nulle.
