# SÉQUENCE 2 : LIMITES (FONCTIONS DE RÉFÉRENCE, OPÉRATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 (Semaine 4 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Connaître les limites des fonctions de référence** en $+\infty$, $-\infty$ et en $0$.
2. **Appliquer les théorèmes d'opérations sur les limites** (somme, produit, quotient) et identifier les quatre formes indéterminées.
3. **Lever une indétermination simple** (factorisation par le terme de plus haut degré pour les polynômes et fractions rationnelles, simplification par $(x - a)$).

---

## I. Activité préparatoire
On considère la fonction $f(x) = \dfrac{2x + 1}{x}$ définie sur $\mathbb{R}^{*}$.
1. Calculer $f(10)$, $f(100)$ et $f(10\,000)$. Vers quelle valeur semble se rapprocher $f(x)$ lorsque $x$ devient très grand ?
2. Calculer $f(0{,}1)$, $f(0{,}01)$ et $f(0{,}001)$. Comment se comporte $f(x)$ lorsque $x$ tend vers $0$ par valeurs positives ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Limites des fonctions de référence
- **En $+\infty$ :**
  - $\lim\limits_{x \to +\infty} x^{n} = +\infty$ (pour $n \in \mathbb{N}^{*}$) et $\lim\limits_{x \to +\infty} \sqrt{x} = +\infty$.
  - $\lim\limits_{x \to +\infty} \dfrac{1}{x^{n}} = 0$ (pour $n \in \mathbb{N}^{*}$) et $\lim\limits_{x \to +\infty} \dfrac{1}{\sqrt{x}} = 0$.
- **En $-\infty$ :**
  - $\lim\limits_{x \to -\infty} x^{n} = +\infty$ si $n$ est pair, et $-\infty$ si $n$ est impair.
  - $\lim\limits_{x \to -\infty} \dfrac{1}{x^{n}} = 0$.
- **En $0$ :**
  - $\lim\limits_{x \to 0^{+}} \dfrac{1}{x} = +\infty$ et $\lim\limits_{x \to 0^{-}} \dfrac{1}{x} = -\infty$.
  - $\lim\limits_{x \to 0} \dfrac{1}{x^{2}} = +\infty$.

### B. Opérations sur les limites et formes indéterminées
Les théorèmes généraux (somme, produit, quotient) s'appliquent dès qu'il n'y a pas d'indétermination. Les **quatre formes indéterminées (FI)** sont :
$$\infty - \infty, \qquad 0 \times \infty, \qquad \dfrac{\infty}{\infty}, \qquad \dfrac{0}{0}$$

### C. Méthodes pour lever une indétermination
1. **Polynôme en $\pm\infty$ :** La limite d'un polynôme en $+\infty$ ou $-\infty$ est égale à la limite de son **terme de plus haut degré**.
   *Exemple :* $\lim\limits_{x \to -\infty} (3x^{3} - 5x^{2} + 7) = \lim\limits_{x \to -\infty} 3x^{3} = -\infty$.
2. **Fraction rationnelle en $\pm\infty$ :** La limite d'une fraction rationnelle en $+\infty$ ou $-\infty$ est égale à la limite du **quotient des termes de plus haut degré** du numérateur et du dénominateur.
   *Exemple :* $\lim\limits_{x \to +\infty} \dfrac{4x^{2} - 1}{2x^{2} + x} = \lim\limits_{x \to +\infty} \dfrac{4x^{2}}{2x^{2}} = 2$.
3. **Forme $\dfrac{0}{0}$ en un réel $a$ :** On factorise numérateur et dénominateur par $(x - a)$, puis on simplifie avant de passer à la limite.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs directs et indéterminations en l'infini
Calculer les limites suivantes :
1. $\lim\limits_{x \to +\infty} (-2x^{3} + 4x^{2} - 1)$
2. $\lim\limits_{x \to -\infty} \dfrac{3x + 5}{x^{2} + 2}$
3. $\lim\limits_{x \to +\infty} \dfrac{6x^{2} - x}{3x^{2} + 4}$

**Corrigé :**
1. $\lim\limits_{x \to +\infty} (-2x^{3} + 4x^{2} - 1) = \lim\limits_{x \to +\infty} (-2x^{3}) = -\infty$.
2. $\lim\limits_{x \to -\infty} \dfrac{3x + 5}{x^{2} + 2} = \lim\limits_{x \to -\infty} \dfrac{3x}{x^{2}} = \lim\limits_{x \to -\infty} \dfrac{3}{x} = 0$.
3. $\lim\limits_{x \to +\infty} \dfrac{6x^{2} - x}{3x^{2} + 4} = \lim\limits_{x \to +\infty} \dfrac{6x^{2}}{3x^{2}} = 2$.

### Exercice 2 : Limite en un réel
Calculer $\lim\limits_{x \to 2} \dfrac{x^{2} - 4}{x - 2}$ et $\lim\limits_{x \to 1^{+}} \dfrac{3x + 1}{x - 1}$.

**Corrigé :**
1. Pour $x \neq 2$, $\dfrac{x^{2} - 4}{x - 2} = \dfrac{(x - 2)(x + 2)}{x - 2} = x + 2$. D'où $\lim\limits_{x \to 2} \dfrac{x^{2} - 4}{x - 2} = 2 + 2 = 4$.
2. Quand $x \to 1^{+}$, le numérateur tend vers $4 > 0$ et le dénominateur $x - 1$ tend vers $0^{+}$. Donc $\lim\limits_{x \to 1^{+}} \dfrac{3x + 1}{x - 1} = +\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} \dfrac{4x^{3} - 1}{2x^{3} + 5}$ ?  
A. $0$  
B. $+\infty$  
C. $2$  
D. $-\dfrac{1}{5}$  
*Réponse correcte :* C — *Explication :* Quotient des termes de plus haut degré : $\dfrac{4x^{3}}{2x^{3}} = 2$.

**Question 2 :** Laquelle de ces expressions n'est PAS une forme indéterminée ?  
A. $\dfrac{0}{0}$  
B. $\dfrac{\infty}{\infty}$  
C. $\dfrac{5}{0^{+}}$  
D. $+\infty - \infty$  
*Réponse correcte :* C — *Explication :* $\dfrac{5}{0^{+}}$ donne directement $+\infty$.
