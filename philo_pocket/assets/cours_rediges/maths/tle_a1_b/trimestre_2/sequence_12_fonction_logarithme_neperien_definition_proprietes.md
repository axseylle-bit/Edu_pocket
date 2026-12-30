# SÉQUENCE 12 : FONCTION LOGARITHME NÉPÉRIEN (DÉFINITION, PROPRIÉTÉS DE $\ln$)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Connaître la définition de la fonction logarithme népérien $\ln$** (primitive de $x \mapsto \dfrac{1}{x}$ sur $]0 ; +\infty[$ s'annulant en $1$) et le nombre $e \approx 2{,}718$.
2. **Maîtriser les propriétés algébriques de $\ln$** ($\ln(ab)$, $\ln\left(\dfrac{a}{b}\right)$, $\ln(a^n)$, $\ln\left(\dfrac{1}{a}\right)$, $\ln(\sqrt{a})$).
3. **Simplifier des expressions logarithmiques** et connaître le signe de $\ln(x)$ sur $]0 ; +\infty[$.

---

## I. Activité préparatoire
À l'aide de la calculatrice, comparer $\ln(2 \times 3)$ et $\ln(2) + \ln(3)$, puis $\ln(8)$ et $3\,\ln(2)$. Quelle propriété algébrique conjecture-t-on ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition et valeurs remarquables
La **fonction logarithme népérien**, notée $\ln$, est l'unique primitive sur $]0 ; +\infty[$ de la fonction $x \mapsto \dfrac{1}{x}$ qui s'annule en $1$ :
- Ensemble de définition : $D_{\ln} = ]0 ; +\infty[$ (attention : $\ln(x)$ n'existe **jamais** pour $x \le 0$).
- $\ln(1) = 0$ et $(\ln x)' = \dfrac{1}{x} > 0$ sur $]0 ; +\infty[$, donc $\ln$ est **strictement croissante** sur $]0 ; +\infty[$.
- **Le nombre $e$ :** il existe un unique réel $e \approx 2{,}718$ tel que $\ln(e) = 1$.

### B. Signe de $\ln(x)$
- Pour $0 < x < 1$ : $\ln(x) < 0$.
- Pour $x = 1$ : $\ln(1) = 0$.
- Pour $x > 1$ : $\ln(x) > 0$.

### C. Propriétés algébriques fondamentales
Pour tous réels $a > 0$, $b > 0$ et tout entier relatif $n \in \mathbb{Z}$ :
- **Produit :** $\ln(a \times b) = \ln(a) + \ln(b)$ ;
- **Inverse :** $\ln\left(\dfrac{1}{a}\right) = -\ln(a)$ ;
- **Quotient :** $\ln\left(\dfrac{a}{b}\right) = \ln(a) - \ln(b)$ ;
- **Puissance :** $\ln(a^n) = n\,\ln(a)$ ;
- **Racine carrée :** $\ln(\sqrt{a}) = \dfrac{1}{2}\,\ln(a)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Simplification d'expressions
Exprimer en fonction de $\ln(2)$ et $\ln(3)$ les nombres suivants :
1. $A = \ln(12)$
2. $B = \ln\left(\dfrac{8}{9}\right)$
3. $C = \ln(\sqrt{6}) + \ln\left(\dfrac{1}{3}\right)$

**Corrigé :**
1. $A = \ln(4 \times 3) = \ln(2^{2}) + \ln(3) = 2\,\ln(2) + \ln(3)$.
2. $B = \ln(8) - \ln(9) = \ln(2^{3}) - \ln(3^{2}) = 3\,\ln(2) - 2\,\ln(3)$.
3. $C = \dfrac{1}{2}\,\ln(2 \times 3) - \ln(3) = \dfrac{1}{2}\,\ln(2) + \dfrac{1}{2}\,\ln(3) - \ln(3) = \dfrac{1}{2}\,\ln(2) - \dfrac{1}{2}\,\ln(3)$.

### Exercice 2 : Réduction en un seul logarithme
Écrire sous forme d'un seul $\ln$ : $D = 2\,\ln(5) - \ln(10) + \ln(4)$.

**Corrigé :**
$D = \ln(5^{2}) - \ln(10) + \ln(4) = \ln(25) - \ln(10) + \ln(4) = \ln\left(\dfrac{25 \times 4}{10}\right) = \ln(10)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'expression $\ln(a) + \ln(b)$ est égale à :  
A. $\ln(a + b)$  
B. $\ln(ab)$  
C. $\ln(a) \times \ln(b)$  
D. $\ln(a^b)$  
*Réponse correcte :* B — *Explication :* Le logarithme transforme un produit en somme.

**Question 2 :** Que vaut $\ln(e^{3}) - \ln(1)$ ?  
A. $e^{3}$  
B. $3$  
C. $2$  
D. $3e$  
*Réponse correcte :* B — *Explication :* $\ln(e^{3}) = 3\,\ln(e) = 3 \times 1 = 3$ et $\ln(1) = 0$.
