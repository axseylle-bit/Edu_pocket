# SÉQUENCE 18 : FONCTIONS (PARTIE I : FONCTION EXPONENTIELLE — DÉFINITION ET PROPRIÉTÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 8 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Définir la fonction exponentielle $x \mapsto e^x$** comme réciproque de $\ln$ sur $\mathbb{R}$, et retenir que **$e^x > 0$ pour tout $x \in \mathbb{R}$**.
2. **Appliquer les propriétés algébriques de $e^x$** ($e^{a+b}$, $e^{a-b}$, $e^{-a}$, $(e^a)^n$) et les relations $e^{\ln y} = y$, $\ln(e^x) = x$.

---

## I. Activité préparatoire
1. À l'aide de la calculatrice, calculer $e^{0}$, $e^{1}$, $e^{2}$ et $e^{-1}$.
2. Vérifier que $\ln(e^{2}) = 2$ et que $e^{\ln 5} = 5$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et positivité
La **fonction exponentielle**, notée $\exp$ ou $x \mapsto e^x$, est définie sur $\mathbb{R}$ à valeurs dans $]0 ; +\infty[$ :
- Pour tout $x \in \mathbb{R}$, **$e^x > 0$** (strictement positif).
- $e^0 = 1$ et $e^1 = e \approx 2{,}718$.
- **Réciproque de $\ln$ :**
  - Pour tout $x \in \mathbb{R}$ et $y > 0$ : $y = e^x \Longleftrightarrow x = \ln(y)$.
  - $\ln(e^x) = x$ (pour tout $x \in \mathbb{R}$) et $e^{\ln y} = y$ (pour tout $y > 0$).

### B. Propriétés algébriques
Pour tous réels $a$, $b$ et tout entier $n \in \mathbb{Z}$ :
$$e^{a+b} = e^a \times e^b, \qquad e^{-a} = \dfrac{1}{e^a}, \qquad e^{a-b} = \dfrac{e^a}{e^b}, \qquad (e^a)^n = e^{na}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Simplification d'expressions
Simplifier :
1. $A = e^{2x} \times e^{3 - 2x}$
2. $B = \dfrac{(e^{x})^{3} \times e^{-x}}{e^{x+1}}$
3. $C = \ln(e^{4}) - e^{\ln 3}$

**Corrigé :**
1. $A = e^{2x + 3 - 2x} = e^{3}$.
2. $B = \dfrac{e^{3x} \times e^{-x}}{e^{x+1}} = \dfrac{e^{2x}}{e^{x+1}} = e^{2x - (x + 1)} = e^{x - 1}$.
3. $C = 4 - 3 = 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout réel $x$, le signe de $e^{-x}$ est :  
A. Toujours négatif  
B. Toujours strictement positif  
C. Positif si $x > 0$ et négatif si $x < 0$  
D. Nul en $0$  
*Réponse correcte :* B — *Explication :* L'exponentielle de n'importe quel réel est strictement positive.

**Question 2 :** L'expression $\dfrac{e^{5x}}{e^{2x}}$ est égale à :  
A. $e^{3x}$  
B. $e^{2{,}5}$  
C. $e^{7x}$  
D. $e^{\dfrac{5x}{2}}$  
*Réponse correcte :* A — *Explication :* $\dfrac{e^a}{e^b} = e^{a - b} = e^{5x - 2x} = e^{3x}$.
