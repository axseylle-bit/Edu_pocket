# SÉQUENCE 6 : FONCTIONS (PARTIE C : OPÉRATIONS SUR LES LIMITES ET ASYMPTOTES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Calculer la limite d'une somme, d'un produit ou d'un quotient** de fonctions et repérer les quatre formes indéterminées.
2. **Déterminer la limite en $\pm\infty$ d'un polynôme ou d'une fraction rationnelle** par la règle du terme de plus haut degré.
3. **Identifier une asymptote verticale ($x = a$)** ou **horizontale ($y = b$)** à la courbe $\mathcal{C}_f$.

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{4x + 3}{2x - 1}$ définie sur $\mathbb{R} \setminus \left\{\dfrac{1}{2}\right\}$.
1. Calculer $\lim\limits_{x \to +\infty} f(x)$ en simplifiant par $x$.
2. Calculer $\lim\limits_{x \to \left(\dfrac{1}{2}\right)^{+}} f(x)$. Que représente la droite $x = \dfrac{1}{2}$ pour la courbe ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Opérations sur les limites et formes indéterminées
Les opérations (somme, produit, quotient) suivent les règles algébriques usuelles, sauf pour les **quatre formes indéterminées** :
$$\infty - \infty, \qquad 0 \times \infty, \qquad \dfrac{\infty}{\infty}, \qquad \dfrac{0}{0}$$
- **Polynôme en $\pm\infty$ :** même limite que son terme de plus haut degré.
- **Fraction rationnelle en $\pm\infty$ :** même limite que le quotient des termes de plus haut degré.

### B. Notion d'asymptotes
- **Asymptote verticale ($x = a$) :** Si $\lim\limits_{x \to a^{+}} f(x) = \pm\infty$ ou $\lim\limits_{x \to a^{-}} f(x) = \pm\infty$, la droite verticale $x = a$ est asymptote à $\mathcal{C}_f$.
- **Asymptote horizontale ($y = b$) :** Si $\lim\limits_{x \to +\infty} f(x) = b$ (ou en $-\infty$), la droite horizontale $y = b$ est asymptote à $\mathcal{C}_f$ en $+\infty$ (ou en $-\infty$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Limites et asymptotes
Soit $f(x) = \dfrac{3x - 1}{x + 2}$ définie sur $\mathbb{R} \setminus \{-2\}$.
1. Calculer $\lim\limits_{x \to -\infty} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$. En déduire l'asymptote horizontale.
2. Calculer $\lim\limits_{x \to -2^{-}} f(x)$ et $\lim\limits_{x \to -2^{+}} f(x)$. En déduire l'asymptote verticale.

**Corrigé :**
1. $\lim\limits_{x \to \pm\infty} f(x) = \lim\limits_{x \to \pm\infty} \dfrac{3x}{x} = 3$. La droite **$y = 3$** est asymptote horizontale à $\mathcal{C}_f$ en $-\infty$ et en $+\infty$.
2. En $x = -2$, le numérateur tend vers $3(-2) - 1 = -7 < 0$ :
   - Quand $x \to -2^{-}$, $x + 2 \to 0^{-}$, donc $\lim\limits_{x \to -2^{-}} f(x) = +\infty$.
   - Quand $x \to -2^{+}$, $x + 2 \to 0^{+}$, donc $\lim\limits_{x \to -2^{+}} f(x) = -\infty$.
   La droite **$x = -2$** est asymptote verticale à $\mathcal{C}_f$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to +\infty} \dfrac{5x^{2} + 1}{x^{2} - 3}$ ?  
A. $0$  
B. $5$  
C. $+\infty$  
D. $-\dfrac{1}{3}$  
*Réponse correcte :* B — *Explication :* Quotient des termes de plus haut degré : $\dfrac{5x^{2}}{x^{2}} = 5$.

**Question 2 :** Si $\lim\limits_{x \to 4^{+}} f(x) = -\infty$, la courbe $\mathcal{C}_f$ admet :  
A. Une asymptote horizontale $y = 4$  
B. Une asymptote verticale $x = 4$  
C. Un centre de symétrie en $4$  
D. Aucune asymptote  
*Réponse correcte :* B — *Explication :* Une limite infinie en un réel $a = 4$ donne une asymptote verticale $x = 4$.
