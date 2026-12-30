# TP 5 : RÉSOLUTION D'ÉQUATIONS ET D'INÉQUATIONS COMPORTANT $\ln(x)$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Déterminer systématiquement le domaine de validité ($D_E$)** avant toute résolution d'équation ou d'inéquation comportant $\ln$.
2. **Résoudre des équations et inéquations** de la forme $\ln(u(x)) = \ln(v(x))$, $\ln(u(x)) = k$, $\ln(u(x)) \le \ln(v(x))$ et des équations du 2nd degré en $\ln(x)$ par changement de variable $X = \ln(x)$.
3. **Déterminer un seuil $n$** dans un problème de suite géométrique ($q^n \ge k$) à l'aide du logarithme népérien.

---

## I. Activité préparatoire
On cherche à résoudre l'équation $\ln(2x - 4) = \ln(x + 1)$.
1. Pour quelles valeurs de $x$ les deux membres existent-ils simultanément ?
2. En déduire la solution dans cet ensemble de validité.

---

## II. Méthodes de résolution

La fonction $\ln$ étant **continue et strictement croissante** sur $]0 ; +\infty[$ :
- **Équivalence pour les équations :** Pour $a > 0$ et $b > 0$ :
  $$\ln(a) = \ln(b) \Longleftrightarrow a = b \qquad \text{et} \qquad \ln(a) = k \Longleftrightarrow a = e^k$$
- **Équivalence pour les inéquations :** Pour $a > 0$ et $b > 0$ :
  $$\ln(a) < \ln(b) \Longleftrightarrow a < b \qquad \text{et} \qquad \ln(a) \le k \Longleftrightarrow a \le e^k$$
- **Règle d'or (Domaine de validité) :** Toujours poser **d'abord** les conditions d'existence ($u(x) > 0$, $v(x) > 0$) et ne retenir que les solutions appartenant à $D_E$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Équation et inéquation logarithmiques
Résoudre dans $\mathbb{R}$ :
1. $\ln(x + 2) + \ln(x - 1) = \ln(4)$
2. $\ln(3x - 6) \le \ln(x + 2)$

**Corrigé :**
1. Domaine de validité : $x + 2 > 0$ et $x - 1 > 0 \Leftrightarrow x > 1$, soit $D_E = ]1 ; +\infty[$.
   Sur $D_E$ : $\ln[(x + 2)(x - 1)] = \ln(4) \Leftrightarrow (x + 2)(x - 1) = 4 \Leftrightarrow x^{2} + x - 2 = 4 \Leftrightarrow x^{2} + x - 6 = 0$.
   $\Delta = 1 + 24 = 25 \Rightarrow x_1 = -3$ et $x_2 = 2$.
   Comme $-3 \notin D_E$ et $2 \in D_E$, $S = \{2\}$.
2. Domaine : $3x - 6 > 0$ et $x + 2 > 0 \Leftrightarrow x > 2$, soit $D_E = ]2 ; +\infty[$.
   Sur $D_E$ : $3x - 6 \le x + 2 \Leftrightarrow 2x \le 8 \Leftrightarrow x \le 4$.
   D'où $S = ]2 ; 4]$.

### Exercice 2 : Changement de variable
Résoudre dans $]0 ; +\infty[$ : $(\ln x)^{2} - 3\,\ln x + 2 = 0$.

**Corrigé :**
On pose $X = \ln x$. L'équation devient $X^{2} - 3X + 2 = 0$, de solutions $X_1 = 1$ et $X_2 = 2$.
- $\ln x = 1 \Leftrightarrow x = e$ ;
- $\ln x = 2 \Leftrightarrow x = e^{2}$.
Donc $S = \{e ; e^{2}\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble des solutions de $\ln(x - 3) = 0$ est :  
A. $\{3\}$  
B. $\{4\}$  
C. $\{1\}$  
D. $\varnothing$  
*Réponse correcte :* B — *Explication :* $x - 3 > 0 \Leftrightarrow x > 3$, et $\ln(x - 3) = \ln(1) \Leftrightarrow x - 3 = 1 \Leftrightarrow x = 4$.

**Question 2 :** L'inéquation $\ln(x) < 1$ a pour ensemble de solutions :  
A. $]-\infty ; e[$  
B. $]0 ; e[$  
C. $]e ; +\infty[$  
D. $]0 ; 1[$  
*Réponse correcte :* B — *Explication :* Il faut $x > 0$ et $x < e^1 = e$, donc $S = ]0 ; e[$.
