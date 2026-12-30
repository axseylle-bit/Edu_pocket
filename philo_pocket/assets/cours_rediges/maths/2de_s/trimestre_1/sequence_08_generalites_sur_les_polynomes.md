# SÉQUENCE 8 : GÉNÉRALITÉS SUR LES POLYNÔMES (RACINE, SOMME ET PRODUIT, FACTORISATION)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 (Semaine 7 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Reconnaître un polynôme**, déterminer son **degré**, ses coefficients et effectuer la somme et le produit de deux polynômes.
2. **Définir et vérifier une racine** (ou zéro) d'un polynôme $P(x)$.
3. **Factoriser un polynôme** à l'aide d'une racine évidente (méthode d'identification des coefficients ou division euclidienne) et des identités remarquables (y compris $a^{3} - b^{3}$ et $a^{3} + b^{3}$).

---

## I. Activité préparatoire
On considère le polynôme $P(x) = x^{3} - 2x^{2} - 5x + 6$.
1. Calculer $P(1)$. Que constate-t-on ?
2. Développer $(x - 1)(x^{2} - x - 6)$ et comparer avec $P(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition, degré et égalité de deux polynômes
- Un **polynôme** $P$ à coefficients réels est une fonction définie sur $\mathbb{R}$ par une expression de la forme :
  $$P(x) = a_n x^{n} + a_{n-1} x^{n-1} + \dots + a_1 x + a_0$$
  où $a_0, a_1, \dots, a_n \in \mathbb{R}$ sont les **coefficients**.
- Si $a_n \neq 0$, l'entier naturel $n$ est le **degré** de $P$, noté $\deg(P) = n$. Le polynôme nul n'a pas de degré (ou $-\infty$ par convention).
- **Égalité de deux polynômes :** Deux polynômes non nuls sont égaux si et seulement si ils ont le **même degré** et les **mêmes coefficients** des termes de même degré.

### B. Somme et produit de polynômes
Soient $P$ et $Q$ deux polynômes non nuls :
- $\deg(P + Q) \le \max(\deg(P), \deg(Q))$ ;
- $\deg(P \times Q) = \deg(P) + \deg(Q)$.

### C. Racine d'un polynôme et factorisation par $(x - \alpha)$
- **Définition :** Un réel $\alpha$ est une **racine** (ou zéro) d'un polynôme $P$ si $P(\alpha) = 0$.
- **Théorème fondamental de factorisation :** Un réel $\alpha$ est racine d'un polynôme $P$ de degré $n \ge 1$ si et seulement si il existe un polynôme $Q$ de degré $n - 1$ tel que pour tout $x \in \mathbb{R}$ :
  $$P(x) = (x - \alpha) Q(x)$$
- **Identités remarquables cubiques utiles :**
  - $a^{3} - b^{3} = (a - b)(a^{2} + ab + b^{2})$
  - $a^{3} + b^{3} = (a + b)(a^{2} - ab + b^{2})$

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Degré, somme et produit
On donne $P(x) = 2x^{3} - x + 4$ et $Q(x) = -2x^{3} + 3x^{2} + 5$.
1. Quel est le degré de $P$, de $Q$, de $P + Q$ et de $P \times Q$ ?
2. Calculer $P(x) + Q(x)$ et le coefficient de $x^{3}$ dans $P(x) \times Q(x)$.

### Exercice 2 : Factorisation par identification des coefficients
Soit $P(x) = 2x^{3} - 3x^{2} - 8x + 12$.
1. Vérifier que $2$ est une racine de $P$.
2. Déterminer les réels $a$, $b$ et $c$ tels que $P(x) = (x - 2)(ax^{2} + bx + c)$.
3. Factoriser complètement $P(x)$ en remarquant une racine évidente de $ax^{2} + bx + c$ ou en utilisant sa forme canonique.

### Exercice 3 : Identités cubiques
Factoriser $A(x) = x^{3} - 8$ et $B(x) = 8x^{3} + 27$.

---

## Corrigés détaillés

### Exercice 1
1. $\deg(P) = 3$, $\deg(Q) = 3$. Comme $P(x) + Q(x) = 3x^{2} - x + 9$, $\deg(P + Q) = 2$. $\deg(P \times Q) = 3 + 3 = 6$.
2. $P(x) + Q(x) = 3x^{2} - x + 9$. Dans $P \times Q$, le terme de degré $3$ vient de $2x^{3} \times 5 + 4 \times (-2x^{3}) = 10x^{3} - 8x^{3} = 2x^{3}$, donc le coefficient est $2$.

### Exercice 2
1. $P(2) = 2(8) - 3(4) - 8(2) + 12 = 16 - 12 - 16 + 12 = 0$. Donc $2$ est racine.
2. En développant $(x - 2)(ax^{2} + bx + c) = ax^{3} + (b - 2a)x^{2} + (c - 2b)x - 2c$ et en identifiant à $P(x)$ :
   $a = 2$ ; $b - 4 = -3 \Rightarrow b = 1$ ; $-2c = 12 \Rightarrow c = -6$.  
   On vérifie : $c - 2b = -6 - 2 = -8$. Donc $P(x) = (x - 2)(2x^{2} + x - 6)$.
3. Pour $2x^{2} + x - 6$, $-2$ est racine ($2(4) - 2 - 6 = 0$), donc $2x^{2} + x - 6 = (x + 2)(2x - 3)$.  
   Finalement, $P(x) = (x - 2)(x + 2)(2x - 3)$.

### Exercice 3
- $A(x) = x^{3} - 2^{3} = (x - 2)(x^{2} + 2x + 4)$.
- $B(x) = (2x)^{3} + 3^{3} = (2x + 3)(4x^{2} - 6x + 9)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel est le degré du polynôme $P(x) = (x^{2} + 1)(3x^{3} - 2x)$ ?  
A. $3$  
B. $5$  
C. $6$  
D. $2$  
*Réponse correcte :* B — $\deg(P) = 2 + 3 = 5$.

**Question 2 :** Si $P(-3) = 0$, alors $P(x)$ est factorisable par :  
A. $(x - 3)$  
B. $(x + 3)$  
C. $x^{2} - 9$ uniquement  
D. $3x$  
*Réponse correcte :* B — $x - (-3) = x + 3$.

**Question 3 :** L'expression $\dfrac{x^{2} + 1}{x}$ est-elle un polynôme ?  
A. Oui, de degré $2$  
B. Oui, de degré $1$  
C. Non  
D. Oui, si $x \neq 0$  
*Réponse correcte :* C — Un polynôme ne contient pas de variable au dénominateur.

**Question 4 :** Si $P(x) = ax^{2} + bx + c$ est identique à $3x^{2} - 5$, alors :  
A. $a = 3, b = -5, c = 0$  
B. $a = 3, b = 0, c = -5$  
C. $a = 0, b = 3, c = -5$  
D. $a = 3, b = 5, c = 0$  
*Réponse correcte :* B — Par identification des coefficients.

**Question 5 :** Que vaut la factorisation de $x^{3} - 1$ ?  
A. $(x - 1)^{3}$  
B. $(x - 1)(x^{2} + x + 1)$  
C. $(x - 1)(x^{2} - x + 1)$  
D. $(x + 1)(x^{2} - x + 1)$  
*Réponse correcte :* B — Identité $a^{3} - b^{3}$.

**Question 6 :** Si $\deg(P) = 4$ et $\deg(Q) = 4$, le degré de $P + Q$ est :  
A. Toujours égal à $4$  
B. Toujours égal à $8$  
C. Inférieur ou égal à $4$  
D. Toujours égal à $0$  
*Réponse correcte :* C — Les termes de degré $4$ peuvent s'annuler.

**Question 7 :** Le nombre $1$ est racine de $P(x) = x^{3} - 4x^{2} + ax + 1$ si et seulement si $a$ vaut :  
A. $2$  
B. $-2$  
C. $4$  
D. $0$  
*Réponse correcte :* A — $P(1) = 1 - 4 + a + 1 = a - 2 = 0 \Rightarrow a = 2$.

**Question 8 :** Combien de racines réelles au maximum peut posséder un polynôme non nul de degré $3$ ?  
A. $1$  
B. $2$  
C. $3$  
D. Une infinité  
*Réponse correcte :* C — Un polynôme non nul de degré $n$ possède au plus $n$ racines.
