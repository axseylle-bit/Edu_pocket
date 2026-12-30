# SÉQUENCE 4 : FONCTIONS (PARTIE B : NOTION DE LIMITES ET DE CONTINUITÉ)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Comprendre la notion intuitive et graphique de limite** d'une fonction en un réel $a$ (limite à gauche, limite à droite) et en $\pm\infty$.
2. **Connaître les limites des fonctions usuelles** ($x^n$, $\sqrt{x}$, $\dfrac{1}{x^n}$).
3. **Reconnaître la continuité d'une fonction** en un point ($\lim\limits_{x \to a} f(x) = f(a)$) et sur un intervalle.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{1}{x - 2}$ définie sur $\mathbb{R} \setminus \{2\}$.
1. Calculer $f(2{,}1)$, $f(2{,}01)$, $f(2{,}001)$, puis $f(1{,}9)$, $f(1{,}99)$, $f(1{,}999)$.
2. Que se passe-t-il lorsque $x$ se rapproche de $2$ par valeurs supérieures ? Par valeurs inférieures ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Notion de limite en $+\infty$, $-\infty$ et en un réel $a$
- **En $+\infty$ ou $-\infty$ :**
  - $\lim\limits_{x \to +\infty} f(x) = \ell$ signifie que $f(x)$ se rapproche de $\ell$ autant qu'on veut dès que $x$ est suffisamment grand.
  - $\lim\limits_{x \to +\infty} f(x) = +\infty$ signifie que $f(x)$ devient arbitrairement grand quand $x$ devient grand.
- **Limites usuelles :**
  - $\lim\limits_{x \to +\infty} x^{n} = +\infty$ ($n \ge 1$), $\lim\limits_{x \to +\infty} \sqrt{x} = +\infty$, $\lim\limits_{x \to \pm\infty} \dfrac{1}{x^{n}} = 0$.
  - En $0$ : $\lim\limits_{x \to 0^{+}} \dfrac{1}{x} = +\infty$, $\lim\limits_{x \to 0^{-}} \dfrac{1}{x} = -\infty$, $\lim\limits_{x \to 0} \dfrac{1}{x^{2}} = +\infty$.

### B. Notion de continuité
- Une fonction $f$ définie sur un intervalle ouvert contenant $a$ est **continue en $a$** si :
  $$\lim\limits_{x \to a} f(x) = f(a)$$
- Une fonction est **continue sur un intervalle $I$** si elle est continue en tout point de $I$ (sa courbe se trace sans lever le crayon).
- **Fonctions continues usuelles :** les fonctions polynômes, affines, valeur absolue, racine carrée (sur $[0 ; +\infty[$) et rationnelles (sur chaque intervalle de leur domaine) sont continues.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Limites en un point et continuité
1. Soit $f(x) = 3x^{2} - 2x + 1$. Calculer $\lim\limits_{x \to 2} f(x)$. $f$ est-elle continue en $2$ ?
2. Soit $g(x) = \dfrac{5}{x - 3}$. Calculer $\lim\limits_{x \to 3^{+}} g(x)$ et $\lim\limits_{x \to 3^{-}} g(x)$.

**Corrigé :**
1. $f$ est un polynôme donc continue sur $\mathbb{R}$ : $\lim\limits_{x \to 2} f(x) = f(2) = 3(4) - 4 + 1 = 9$. Oui, $f$ est continue en $2$.
2. Quand $x \to 3^{+}$, $x - 3 \to 0^{+}$, donc $\lim\limits_{x \to 3^{+}} g(x) = +\infty$. Quand $x \to 3^{-}$, $x - 3 \to 0^{-}$, donc $\lim\limits_{x \to 3^{-}} g(x) = -\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} x^{3}$ ?  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* B — *Explication :* L'exposant $3$ est impair, donc un nombre négatif élevé au cube reste négatif.

**Question 2 :** Une fonction $f$ est continue en $a$ si et seulement si :  
A. $f(a) = 0$  
B. $\lim\limits_{x \to a} f(x) = +\infty$  
C. $\lim\limits_{x \to a} f(x) = f(a)$  
D. $f$ est croissante  
*Réponse correcte :* C — *Explication :* C'est la définition même de la continuité en $a$.
