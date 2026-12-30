# SÉQUENCE 9 : LIMITES ET CONTINUITÉ (PARTIE A : APPROCHE INTUITIVE ET OPÉRATIONS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Comprendre la notion de limite** finie ou infinie d'une fonction en un point $x_0$ et à l'infini ($+\infty$, $-\infty$).
2. **Calculer des limites** à l'aide des limites de référence et des théorèmes d'opérations (somme, produit, quotient).
3. **Identifier la continuité** d'une fonction en un point $x_0$ et sur un intervalle.

---

## I. Activité préparatoire
Soit la fonction $f(x) = \dfrac{1}{x - 2}$ définie sur $\mathbb{R} \setminus \{2\}$.
1. Calculer $f(2{,}1)$, $f(2{,}01)$, $f(2{,}001)$, puis $f(1{,}9)$, $f(1{,}99)$, $f(1{,}999)$.
2. Que constate-t-on lorsque $x$ s'approche de $2$ par valeurs supérieures ($x > 2$) ou inférieures ($x < 2$) ?
3. Calculer $f(100)$ et $f(10\,000)$ : vers quelle valeur tend $f(x)$ quand $x$ devient très grand ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Limites de référence
- Pour tout entier $n \ge 1$ :
  $$\lim_{x \to +\infty} x^{n} = +\infty \quad ; \quad \lim_{x \to +\infty} \dfrac{1}{x^{n}} = 0 \quad ; \quad \lim_{x \to +\infty} \sqrt{x} = +\infty$$
- En $-\infty$ :
  $$\lim_{x \to -\infty} x^{n} = \begin{cases} +\infty & \text{si } n \text{ est pair} \\ -\infty & \text{si } n \text{ est impair} \end{cases} \quad ; \quad \lim_{x \to -\infty} \dfrac{1}{x^{n}} = 0$$
- En $0$ : $\lim_{x \to 0^{+}} \dfrac{1}{x} = +\infty$ et $\lim_{x \to 0^{-}} \dfrac{1}{x} = -\infty$.

### 2. Opérations sur les limites et formes indéterminées
Les règles usuelles s'appliquent (somme, produit, quotient), sauf dans les **4 formes indéterminées** :
$$+\infty - \infty \quad ; \quad 0 \times \infty \quad ; \quad \dfrac{\infty}{\infty} \quad ; \quad \dfrac{0}{0}$$
**Méthodes pour lever une indétermination :**
- **Polynôme en $\pm\infty$ :** factoriser par le terme de plus haut degré.
- **Fraction rationnelle en $\pm\infty$ :** factoriser numérateur et dénominateur par leurs termes de plus haut degré (la limite est celle du quotient des monômes de plus haut degré).
- **Forme $\dfrac{0}{0}$ en $x_0$ :** factoriser par $(x - x_0)$ ou multiplier par l'expression conjuguée s'il y a une racine carrée.

### 3. Limite à gauche, limite à droite et continuité
- Une fonction $f$ admet une limite $L$ en $x_0$ si et seulement si $\lim_{x \to x_0^{-}} f(x) = \lim_{x \to x_0^{+}} f(x) = L$.
- **Continuité en $x_0$ :** $f$ est continue en $x_0 \in D_f$ si $\lim_{x \to x_0} f(x) = f(x_0)$.
- Les fonctions polynômes, rationnelles (sur leur domaine), racine carrée (sur $[0 ; +\infty[$), sinus et cosinus sont continues sur tout intervalle de leur ensemble de définition.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\lim_{x \to +\infty} \dfrac{3x^{2} - 5x + 1}{2x^{2} + 7}$ et $\lim_{x \to 3} \dfrac{x^{2} - 9}{x - 3}$.  
**Corrigé :**  
1. En $+\infty$, c'est une forme $\dfrac{\infty}{\infty}$. On factorise par $x^{2}$ :
   $$\dfrac{3x^{2} - 5x + 1}{2x^{2} + 7} = \dfrac{x^{2}\left(3 - \dfrac{5}{x} + \dfrac{1}{x^{2}}\right)}{x^{2}\left(2 + \dfrac{7}{x^{2}}\right)} = \dfrac{3 - \dfrac{5}{x} + \dfrac{1}{x^{2}}}{2 + \dfrac{7}{x^{2}}} \xrightarrow[x \to +\infty]{} \dfrac{3}{2}$$
2. En $3$, on a une forme $\dfrac{0}{0}$. Pour $x \neq 3$, $\dfrac{x^{2} - 9}{x - 3} = \dfrac{(x - 3)(x + 3)}{x - 3} = x + 3 \xrightarrow[x \to 3]{} 6$.

**Exercice 2 :** Calculer $\lim_{x \to 0} \dfrac{\sqrt{x + 4} - 2}{x}$.  
**Corrigé :** Forme $\dfrac{0}{0}$. On multiplie par l'expression conjuguée $\sqrt{x + 4} + 2$ :
$$\dfrac{(\sqrt{x + 4} - 2)(\sqrt{x + 4} + 2)}{x(\sqrt{x + 4} + 2)} = \dfrac{(x + 4) - 4}{x(\sqrt{x + 4} + 2)} = \dfrac{1}{\sqrt{x + 4} + 2} \xrightarrow[x \to 0]{} \dfrac{1}{4}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\lim_{x \to -\infty} (-2x^{3} + 5x - 1)$ vaut :  
A. $-\infty$  
B. $+\infty$  
C. $-2$  
D. $0$  
*Réponse correcte :* B — En $-\infty$, $x^{3} \to -\infty$, donc $-2x^{3} \to +\infty$.

**Question 2 :** $\lim_{x \to +\infty} \dfrac{4x - 1}{2x^{2} + 3}$ vaut :  
A. $2$  
B. $+\infty$  
C. $0$  
D. $-\dfrac{1}{3}$  
*Réponse correcte :* C — Le degré du dénominateur ($2$) est supérieur à celui du numérateur ($1$), donc la limite est $0$.

**Question 3 :** Laquelle de ces écritures est une forme indéterminée ?  
A. $\dfrac{1}{0^{+}}$  
B. $+\infty + \infty$  
C. $0 \times \infty$  
D. $3 \times (+\infty)$  
*Réponse correcte :* C — $0 \times \infty$ est l'une des quatre formes indéterminées.

**Question 4 :** Si $f(x) = \dfrac{x^{2} - 4}{x - 2}$ pour $x \neq 2$, alors $\lim_{x \to 2} f(x)$ vaut :  
A. $0$  
B. $4$  
C. $+\infty$  
D. N'existe pas  
*Réponse correcte :* B — $\dfrac{x^{2} - 4}{x - 2} = x + 2 \to 4$.

**Question 5 :** Une fonction $f$ est continue en $x_0$ si :  
A. $f(x_0) = 0$  
B. $\lim_{x \to x_0} f(x) = +\infty$  
C. $\lim_{x \to x_0} f(x) = f(x_0)$  
D. $f$ est définie sur $\mathbb{R}$  
*Réponse correcte :* C — C'est la définition de la continuité en un point.

**Question 6 :** $\lim_{x \to 1^{+}} \dfrac{3}{x - 1}$ vaut :  
A. $0$  
B. $3$  
C. $-\infty$  
D. $+\infty$  
*Réponse correcte :* D — Pour $x > 1$, $x - 1 \to 0^{+}$, donc le quotient tend vers $+\infty$.

**Question 7 :** $\lim_{x \to +\infty} \left(\sqrt{x^{2} + 1} - x\right)$ vaut :  
A. $1$  
B. $+\infty$  
C. $0$  
D. $-1$  
*Réponse correcte :* C — Par expression conjuguée, $\dfrac{1}{\sqrt{x^{2} + 1} + x} \to 0$.

**Question 8 :** La fonction $f(x) = \dfrac{1}{x^{2} + 1}$ est continue sur :  
A. $\mathbb{R} \setminus \{-1 ; 1\}$  
B. $]0 ; +\infty[$  
C. $\mathbb{R}$  
D. $\mathbb{R}^{*}$  
*Réponse correcte :* C — $x^{2} + 1 \ge 1 > 0$ sur $\mathbb{R}$, donc le dénominateur ne s'annule jamais.
