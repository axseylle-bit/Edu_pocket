# SÉQUENCE 17 (PARTIE B) : FONCTION EXPONENTIELLE (DÉFINITION, PROPRIÉTÉS ALGÉBRIQUES)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Définir la fonction exponentielle $\exp$ ($x \mapsto e^x$)** comme fonction réciproque de $\ln$ sur $\mathbb{R}$ (strictement positive sur $\mathbb{R}$).
2. **Maîtriser les relations entre $\exp$ et $\ln$** ($e^{\ln x} = x$ pour $x > 0$, $\ln(e^x) = x$ pour tout $x \in \mathbb{R}$).
3. **Appliquer les propriétés algébriques de $e^x$** ($e^{a+b}$, $e^{a-b}$, $e^{-a}$, $(e^a)^n$) pour simplifier des expressions.

---

## I. Activité préparatoire
On sait que pour tout $y > 0$, l'équation $\ln(y) = x$ admet une unique solution notée $y = e^x$.
1. Que vaut $e^0$ ? Que vaut $e^1$ ?
2. Vérifier avec la calculatrice que $e^{2} \times e^{3} = e^{5}$ et que $e^{-2} = \dfrac{1}{e^{2}}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et propriétés immédiates
La **fonction exponentielle**, notée $\exp$ ou $x \mapsto e^x$, est la fonction réciproque de la fonction $\ln$. Elle est définie sur $\mathbb{R}$ à valeurs dans $]0 ; +\infty[$ :
- **Positivité stricte :** Pour tout $x \in \mathbb{R}$, **$e^x > 0$** (jamais nul, jamais négatif).
- **Valeurs remarquables :** $e^0 = 1$ et $e^1 = e \approx 2{,}718$.
- **Liens $\exp$ / $\ln$ :**
  - Pour tout $x \in \mathbb{R}$ et tout $y > 0$ : $y = e^x \Longleftrightarrow x = \ln(y)$.
  - Pour tout $x \in \mathbb{R}$ : $\ln(e^x) = x$.
  - Pour tout $y > 0$ : $e^{\ln(y)} = y$.

### B. Propriétés algébriques fondamentales
Pour tous réels $a$, $b$ et tout entier relatif $n \in \mathbb{Z}$ :
- **Produit :** $e^{a+b} = e^a \times e^b$ ;
- **Inverse :** $e^{-a} = \dfrac{1}{e^a}$ ;
- **Quotient :** $e^{a-b} = \dfrac{e^a}{e^b}$ ;
- **Puissance :** $(e^a)^n = e^{na}$ et $\sqrt{e^a} = e^{\dfrac{a}{2}}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Simplification d'expressions
Simplifier au maximum les expressions suivantes :
1. $A = \dfrac{e^{3x} \times e^{-x}}{e^{x}}$
2. $B = \left(e^{x} + e^{-x}\right)^{2} - \left(e^{x} - e^{-x}\right)^{2}$
3. $C = e^{2\ln 3} - \ln(e^{5})$

**Corrigé :**
1. $A = \dfrac{e^{3x - x}}{e^{x}} = \dfrac{e^{2x}}{e^{x}} = e^{2x - x} = e^x$.
2. $B = (e^{2x} + 2 + e^{-2x}) - (e^{2x} - 2 + e^{-2x}) = 4$.
3. $C = e^{\ln(3^{2})} - 5 = 9 - 5 = 4$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour tout réel $x$, $e^{x} \times e^{1 - x}$ est égal à :  
A. $e^{x^2}$  
B. $e$  
C. $1$  
D. $2e$  
*Réponse correcte :* B — *Explication :* $e^{x + (1 - x)} = e^{1} = e$.

**Question 2 :** Que vaut $e^{-\ln 4}$ ?  
A. $-4$  
B. $\dfrac{1}{4}$  
C. $4$  
D. $e - 4$  
*Réponse correcte :* B — *Explication :* $e^{-\ln 4} = \dfrac{1}{e^{\ln 4}} = \dfrac{1}{4}$.
