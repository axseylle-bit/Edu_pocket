# SÉQUENCE 30 : DÉRIVATION (PARTIE H : FONCTIONS PUISSANCES $x \mapsto x^{n}$ POUR $n \in \mathbb{Z}$)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Maîtriser les dérivées** des fonctions carré, cube, inverse et racine carrée.
2. **Généraliser à la dérivée de $x \mapsto x^{n}$** pour tout entier relatif $n \in \mathbb{Z}$ (positif ou négatif).
3. **Dériver des combinaisons linéaires** de puissances positives et négatives de $x$.

---

## I. Activité préparatoire
1. Rappeler les dérivées de $x^{2}$, $x^{3}$ et $x^{-1} = \dfrac{1}{x}$.
2. Vérifier dans ces trois cas que la formule $(x^{n})' = n x^{n - 1}$ s'applique aussi bien pour $n = 2$, $n = 3$ que pour $n = -1$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Dérivée de $x \mapsto x^{n}$ ($n \in \mathbb{Z}$)
Pour tout entier relatif $n \in \mathbb{Z}^{*}$ :
$$(x^{n})' = n x^{n - 1}$$
- **Si $n > 0$ :** la fonction $x \mapsto x^{n}$ est dérivable sur **$\mathbb{R}$**.
- **Si $n < 0$ :** $x^{n} = \dfrac{1}{x^{|n|}}$ est dérivable sur **$\mathbb{R}^{*}$** ($]-\infty ; 0[$ et $]0 ; +\infty[$), et en posant $k = -n > 0$ :
  $$\left(\dfrac{1}{x^{k}}\right)' = (x^{-k})' = -k x^{-k - 1} = -\dfrac{k}{x^{k + 1}}$$

### 2. Rappel des dérivées usuelles
- $(x^{2})' = 2x$ ; $(x^{3})' = 3x^{2}$
- $\left(\dfrac{1}{x}\right)' = -\dfrac{1}{x^{2}}$ ; $\left(\dfrac{1}{x^{2}}\right)' = -\dfrac{2}{x^{3}}$
- $(\sqrt{x})' = \dfrac{1}{2\sqrt{x}}$ sur $]0 ; +\infty[$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Dériver sur $]0 ; +\infty[$ : $f(x) = x^{4} + \dfrac{3}{x^{2}} - 2\sqrt{x}$.  
**Corrigé :** On écrit $f(x) = x^{4} + 3x^{-2} - 2\sqrt{x}$ :
$$f'(x) = 4x^{3} + 3(-2x^{-3}) - 2\left(\dfrac{1}{2\sqrt{x}}\right) = 4x^{3} - \dfrac{6}{x^{3}} - \dfrac{1}{\sqrt{x}}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $x^{5}$ sur $\mathbb{R}$ est :  
A. $5x^{5}$  
B. $5x^{4}$  
C. $x^{4}$  
D. $4x^{5}$  
*Réponse correcte :* B — $n x^{n - 1}$ avec $n = 5$.

**Question 2 :** La dérivée de $\dfrac{1}{x^{2}}$ sur $\mathbb{R}^{*}$ est :  
A. $-\dfrac{1}{x^{3}}$  
B. $-\dfrac{2}{x^{3}}$  
C. $\dfrac{2}{x^{3}}$  
D. $-\dfrac{2}{x}$  
*Réponse correcte :* B — $(x^{-2})' = -2x^{-3} = -\dfrac{2}{x^{3}}$.

**Question 3 :** La dérivée de $\dfrac{1}{x^{3}}$ sur $\mathbb{R}^{*}$ est :  
A. $-\dfrac{3}{x^{4}}$  
B. $-\dfrac{3}{x^{2}}$  
C. $\dfrac{1}{3x^{2}}$  
D. $-\dfrac{1}{x^{4}}$  
*Réponse correcte :* A — $(x^{-3})' = -3x^{-4} = -\dfrac{3}{x^{4}}$.

**Question 4 :** La fonction $x \mapsto x^{-2}$ est dérivable sur :  
A. $\mathbb{R}$  
B. $\mathbb{R}^{*}$  
C. $[0 ; +\infty[$  
D. $\mathbb{N}$  
*Réponse correcte :* B — $0$ est valeur interdite car $x^{-2} = \dfrac{1}{x^{2}}$.

**Question 5 :** Que vaut $f'(1)$ si $f(x) = x^{4} + \dfrac{1}{x}$ ?  
A. $5$  
B. $3$  
C. $4$  
D. $2$  
*Réponse correcte :* B — $f'(x) = 4x^{3} - \dfrac{1}{x^{2}}$, donc $f'(1) = 4 - 1 = 3$.

**Question 6 :** La dérivée de $f(x) = 2\sqrt{x}$ sur $]0 ; +\infty[$ est :  
A. $\dfrac{1}{\sqrt{x}}$  
B. $\dfrac{2}{\sqrt{x}}$  
C. $\dfrac{1}{2\sqrt{x}}$  
D. $\sqrt{x}$  
*Réponse correcte :* A — $2 \times \dfrac{1}{2\sqrt{x}} = \dfrac{1}{\sqrt{x}}$.

**Question 7 :** La dérivée de $x^{0} = 1$ est :  
A. $1$  
B. $0$  
C. $x^{-1}$  
D. $-1$  
*Réponse correcte :* B — La dérivée d'une constante est toujours nulle.

**Question 8 :** La dérivée de $f(x) = \dfrac{5}{x^{4}}$ sur $\mathbb{R}^{*}$ est :  
A. $-\dfrac{20}{x^{5}}$  
B. $-\dfrac{5}{x^{5}}$  
C. $-\dfrac{20}{x^{3}}$  
D. $\dfrac{20}{x^{5}}$  
*Réponse correcte :* A — $5 \times (-4x^{-5}) = -\dfrac{20}{x^{5}}$.
