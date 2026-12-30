# SÉQUENCE 37 : SECOND DEGRÉ (PARTIE E : ÉQUATIONS ET INÉQUATIONS IRRATIONNELLES ET PARAMÉTRIQUES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 3 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Résoudre des équations irrationnelles** du type $\sqrt{A(x)} = B(x)$ en respectant les conditions d'existence et de positivité.
2. **Résoudre des inéquations irrationnelles** du type $\sqrt{A(x)} \le B(x)$ ou $\sqrt{A(x)} \ge B(x)$.
3. **Discuter le nombre et le signe des racines** d'une équation paramétrique du second degré.

---

## I. Activité préparatoire
On souhaite résoudre dans $\mathbb{R}$ l'équation $\sqrt{x + 6} = x$.
1. Quelle condition doit vérifier $x + 6$ ? Quelle condition doit vérifier le second membre $x$ ?
2. Élever au carré et résoudre $x + 6 = x^{2}$. Les deux solutions trouvées conviennent-elles ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Équations irrationnelles
$$\sqrt{A(x)} = B(x) \iff \begin{cases} B(x) \ge 0 \\ A(x) = [B(x)]^{2} \end{cases}$$
*(L'égalité $A(x) = [B(x)]^{2}$ garantit automatiquement $A(x) \ge 0$.)*

### 2. Inéquations irrationnelles
- **Type $\sqrt{A(x)} \le B(x)$ :**
  $$\sqrt{A(x)} \le B(x) \iff \begin{cases} A(x) \ge 0 \\ B(x) \ge 0 \\ A(x) \le [B(x)]^{2} \end{cases}$$
- **Type $\sqrt{A(x)} \ge B(x)$ :** On distingue deux cas (réunion des solutions) :
  - **Cas 1 :** $A(x) \ge 0$ et $B(x) < 0$ (alors $\sqrt{A(x)} \ge 0 > B(x)$ est toujours vraie).
  - **Cas 2 :** $B(x) \ge 0$ et $A(x) \ge [B(x)]^{2}$.

### 3. Équations paramétriques du second degré
Pour discuter $a(m)x^{2} + b(m)x + c(m) = 0$ selon les valeurs du paramètre $m \in \mathbb{R}$ :
1. Étudier d'abord le cas où $a(m) = 0$ (équation du 1er degré).
2. Pour $a(m) \neq 0$, calculer $\Delta(m)$, étudier son signe, et utiliser éventuellement la somme $S = -\dfrac{b}{a}$ et le produit $P = \dfrac{c}{a}$ pour le signe des racines.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $\mathbb{R}$ : $\sqrt{2x + 3} = x$.  
**Corrigé :** Le système équivalent est : $\begin{cases} x \ge 0 \\ 2x + 3 = x^{2} \end{cases}$.  
$x^{2} - 2x - 3 = 0$ a pour discriminant $\Delta = 4 + 12 = 16$, donc $x_1 = -1$ et $x_2 = 3$.  
Seule $x_2 = 3 \ge 0$ convient. Donc $S = \{3\}$.

**Exercice 2 :** Résoudre dans $\mathbb{R}$ : $\sqrt{x + 2} \le x$.  
**Corrigé :** Conditions : $x + 2 \ge 0 \Rightarrow x \ge -2$ et $x \ge 0$, donc $x \ge 0$.  
$x + 2 \le x^{2} \Leftrightarrow x^{2} - x - 2 \ge 0 \Leftrightarrow (x - 2)(x + 1) \ge 0$, soit $x \in ]-\infty ; -1] \cup [2 ; +\infty[$.  
En intersectant avec $x \ge 0$, on obtient $S = [2 ; +\infty[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation $\sqrt{x - 1} = -2$ a pour ensemble de solutions :  
A. $\{5\}$  
B. $\{3\}$  
C. $\emptyset$  
D. $\{-3\}$  
*Réponse correcte :* C — Une racine carrée réelle est toujours $\ge 0$, jamais égale à $-2$.

**Question 2 :** $\sqrt{A(x)} = B(x)$ est équivalente à :  
A. $A(x) = [B(x)]^{2}$  
B. $A(x) \ge 0$ et $A(x) = [B(x)]^{2}$  
C. $B(x) \ge 0$ et $A(x) = [B(x)]^{2}$  
D. $B(x) > 0$ uniquement  
*Réponse correcte :* C — Il faut imposer $B(x) \ge 0$ avant d'élever au carré.

**Question 3 :** L'ensemble des solutions de $\sqrt{x^{2} + 1} \ge -3$ est :  
A. $\emptyset$  
B. $\mathbb{R}$  
C. $[0 ; +\infty[$  
D. $[3 ; +\infty[$  
*Réponse correcte :* B — Pour tout $x \in \mathbb{R}$, $x^{2} + 1 > 0$, donc $\sqrt{x^{2} + 1} > 0 > -3$.

**Question 4 :** L'équation $\sqrt{x + 2} = x$ a pour solution :  
A. $\{-1 ; 2\}$  
B. $\{2\}$  
C. $\{-1\}$  
D. $\emptyset$  
*Réponse correcte :* B — $x^{2} - x - 2 = 0$ donne $-1$ et $2$, mais $x \ge 0$ élimine $-1$.

**Question 5 :** Pour résoudre $mx^{2} + 2x - 1 = 0$ selon $m \in \mathbb{R}$, quel cas particulier traiter d'abord ?  
A. $m = 1$  
B. $m = 0$  
C. $m = -1$  
D. $m = 2$  
*Réponse correcte :* B — Lorsque $m = 0$, l'équation n'est plus du second degré.

**Question 6 :** L'inéquation $\sqrt{x - 3} < 2$ a pour solution :  
A. $]-\infty ; 7[$  
B. $[3 ; 7[$  
C. $]3 ; 7[$  
D. $[0 ; 7[$  
*Réponse correcte :* B — $x - 3 \ge 0 \Rightarrow x \ge 3$, et $x - 3 < 4 \Rightarrow x < 7$.

**Question 7 :** Si $x^{2} - 4x + m = 0$ admet deux racines distinctes, alors :  
A. $m < 4$  
B. $m > 4$  
C. $m = 4$  
D. $m \le 4$  
*Réponse correcte :* A — $\Delta = 16 - 4m > 0 \Leftrightarrow m < 4$.

**Question 8 :** Si une équation du second degré $ax^{2} + bx + c = 0$ vérifie $ac < 0$, alors elle admet :  
A. Aucune racine réelle  
B. Deux racines de même signe  
C. Deux racines de signes contraires  
D. Une racine double  
*Réponse correcte :* C — $\Delta = b^{2} - 4ac > 0$ et le produit $P = \dfrac{c}{a} < 0$.
