# SÉQUENCE 5 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE A : DOMAINE, EXTREMUMS ET LIMITES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Déterminer l'ensemble de définition** d'une fonction (quotient, racine carrée).
2. **Lire et identifier les extremums relatifs** (maximum et minimum) d'une fonction.
3. **Connaître les limites des fonctions de référence** en $0$, en $+\infty$ et en $-\infty$.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{1}{x}$ et $g(x) = x^{2}$.
1. Pour quelles valeurs de $x$ ces fonctions sont-elles définies ?
2. Calculer $f(10)$, $f(1\,000)$ et $f(0{,}001)$. Que constate-t-on quand $x$ devient très grand ou très proche de $0$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Ensemble de définition et extremums relatifs
- **Ensemble de définition $D_f$ :** ensemble des réels $x$ pour lesquels $f(x)$ existe (pas de division par $0$, pas de racine carrée d'un nombre strictement négatif).
- **Maximum relatif** en $x_0$ sur un intervalle ouvert $I$ : $\forall x \in I,\; f(x) \le f(x_0)$.
- **Minimum relatif** en $x_0$ sur $I$ : $\forall x \in I,\; f(x) \ge f(x_0)$.

### 2. Limites des fonctions de référence
- **En $+\infty$ :**
  $$\lim_{x \to +\infty} x = +\infty \quad ; \quad \lim_{x \to +\infty} x^{2} = +\infty \quad ; \quad \lim_{x \to +\infty} x^{3} = +\infty \quad ; \quad \lim_{x \to +\infty} \sqrt{x} = +\infty \quad ; \quad \lim_{x \to +\infty} \dfrac{1}{x} = 0$$
- **En $-\infty$ :**
  $$\lim_{x \to -\infty} x = -\infty \quad ; \quad \lim_{x \to -\infty} x^{2} = +\infty \quad ; \quad \lim_{x \to -\infty} x^{3} = -\infty \quad ; \quad \lim_{x \to -\infty} \dfrac{1}{x} = 0$$
- **En $0$ :**
  $$\lim_{x \to 0^{+}} \dfrac{1}{x} = +\infty \quad ; \quad \lim_{x \to 0^{-}} \dfrac{1}{x} = -\infty \quad ; \quad \lim_{x \to 0^{+}} \sqrt{x} = 0$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer l'ensemble de définition de $f(x) = \dfrac{3x + 1}{x - 4}$ et $g(x) = \sqrt{2x - 6}$.  
**Corrigé :**  
- $f(x)$ existe si $x - 4 \neq 0 \Leftrightarrow x \neq 4$, donc $D_f = \mathbb{R} \setminus \{4\}$.  
- $g(x)$ existe si $2x - 6 \ge 0 \Leftrightarrow x \ge 3$, donc $D_g = [3 ; +\infty[$.

**Exercice 2 :** Donner $\lim_{x \to -\infty} x^{3}$, $\lim_{x \to +\infty} \dfrac{1}{x^{2}}$ et $\lim_{x \to 0^{-}} \dfrac{1}{x}$.  
**Corrigé :** Respectivement $-\infty$, $0$ et $-\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble de définition de $f(x) = \dfrac{5}{x + 3}$ est :  
A. $\mathbb{R}$  
B. $\mathbb{R} \setminus \{3\}$  
C. $\mathbb{R} \setminus \{-3\}$  
D. $]-3 ; +\infty[$  
*Réponse correcte :* C — $x + 3 \neq 0 \Leftrightarrow x \neq -3$.

**Question 2 :** L'ensemble de définition de $g(x) = \sqrt{x - 5}$ est :  
A. $[5 ; +\infty[$  
B. $]5 ; +\infty[$  
C. $\mathbb{R} \setminus \{5\}$  
D. $]-\infty ; 5]$  
*Réponse correcte :* A — $x - 5 \ge 0 \Leftrightarrow x \ge 5$.

**Question 3 :** $\lim_{x \to -\infty} x^{2}$ vaut :  
A. $-\infty$  
B. $+\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* B — Un carré est positif et devient arbitrairement grand.

**Question 4 :** $\lim_{x \to +\infty} \dfrac{1}{x}$ vaut :  
A. $+\infty$  
B. $1$  
C. $0$  
D. $-\infty$  
*Réponse correcte :* C — Plus $x$ est grand, plus $\dfrac{1}{x}$ se rapproche de $0$.

**Question 5 :** $\lim_{x \to 0^{+}} \dfrac{1}{x}$ vaut :  
A. $0$  
B. $1$  
C. $+\infty$  
D. $-\infty$  
*Réponse correcte :* C — Pour $x > 0$ très proche de $0$, $\dfrac{1}{x}$ est très grand et positif.

**Question 6 :** $\lim_{x \to -\infty} x^{3}$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $-1$  
*Réponse correcte :* B — Le cube d'un nombre négatif reste négatif.

**Question 7 :** Si $f(x) \le 4$ pour tout $x \in [1 ; 5]$ et $f(3) = 4$, alors $4$ est :  
A. Le minimum de $f$ sur $[1 ; 5]$  
B. Le maximum de $f$ sur $[1 ; 5]$  
C. Une limite de $f$  
D. Une racine de $f$  
*Réponse correcte :* B — Toutes les images sur $[1 ; 5]$ sont inférieures ou égales à $f(3) = 4$.

**Question 8 :** La fonction $x \mapsto \sqrt{x}$ est définie sur :  
A. $\mathbb{R}$  
B. $]0 ; +\infty[$  
C. $[0 ; +\infty[$  
D. $\mathbb{R}^{*}$  
*Réponse correcte :* C — $\sqrt{0} = 0$ existe, donc $0$ est inclus.
