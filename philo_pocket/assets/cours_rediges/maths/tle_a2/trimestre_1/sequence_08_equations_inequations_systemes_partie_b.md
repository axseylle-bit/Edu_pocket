# SÉQUENCE 8 : ÉQUATIONS, INÉQUATIONS ET SYSTÈMES (PARTIE B : SYSTÈMES LINÉAIRES À DEUX INCONNUES)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Résoudre un système linéaire de $2$ équations à $2$ inconnues** par substitution, combinaison linéaire ou méthode du déterminant ($\Delta = ab' - a'b$).
2. **Interpréter graphiquement** un système comme l'intersection de deux droites dans le plan.
3. **Mettre en équation et résoudre un problème concret** à deux inconnues.

---

## I. Activité préparatoire
À la librairie de **Port-Gentil**, $3$ cahiers et $2$ stylos coûtent $3\,100\text{ FCFA}$, tandis que $2$ cahiers et $2$ stylos coûtent $2\,400\text{ FCFA}$.
1. En soustrayant les deux informations, trouver le prix d'un cahier.
2. En déduire le prix d'un stylo.

---

## II. Savoir-faire essentiels : Méthodes de résolution

Pour le système $\begin{cases} ax + by = c \\ a'x + b'y = c' \end{cases}$ :
1. **Méthode de combinaison linéaire :** Multiplier les équations pour obtenir des coefficients opposés devant $x$ (ou $y$), puis additionner membre à membre.
2. **Méthode du déterminant (Cramer) :**
   - On calcule $\Delta = ab' - a'b$.
   - Si $\Delta \neq 0$, le système admet une **unique solution** $(x ; y)$ donnée par :
     $$x = \dfrac{cb' - c'b}{\Delta} \qquad \text{et} \qquad y = \dfrac{ac' - a'c}{\Delta}$$
   - Si $\Delta = 0$, les deux droites sont parallèles (système impossible si elles sont strictement parallèles, ou infinité de solutions si elles sont confondues).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Résolution par déterminant et combinaison
Résoudre dans $\mathbb{R}^{2}$ :
1. $\begin{cases} 3x + 2y = 12 \\ 5x - 4y = -2 \end{cases}$
2. $\begin{cases} 2x - 3y = 5 \\ -4x + 6y = 7 \end{cases}$

**Corrigé :**
1. $\Delta = 3(-4) - 5(2) = -12 - 10 = -22 \neq 0$ (solution unique).
   - Par combinaison : on multiplie $(L_1)$ par $2$ : $6x + 4y = 24$. En additionnant avec $(L_2)$ : $11x = 22 \Rightarrow x = 2$.
   - On remplace dans $(L_1)$ : $3(2) + 2y = 12 \Rightarrow 2y = 6 \Rightarrow y = 3$.
   Donc $S = \{(2 ; 3)\}$.
2. $\Delta = 2(6) - (-4)(-3) = 12 - 12 = 0$.
   En multipliant $(L_1)$ par $-2$, on obtient $-4x + 6y = -10$, ce qui contredit $(L_2) : -4x + 6y = 7$. Donc $S = \varnothing$.

### Exercice 2 : Problème concret
Un cinéma de **Libreville** a vendu $120$ billets pour une recette totale de $310\,000\text{ FCFA}$. Les places adultes coûtent $3\,000\text{ FCFA}$ et les places jeunes coûtent $2\,000\text{ FCFA}$. Combien de places de chaque catégorie ont été vendues ?

**Corrigé :**
Soient $x$ le nombre de places adultes et $y$ le nombre de places jeunes :
$$\begin{cases} x + y = 120 \\ 3\,000x + 2\,000y = 310\,000 \end{cases} \Longleftrightarrow \begin{cases} x + y = 120 \\ 3x + 2y = 310 \end{cases}$$
$y = 120 - x \Rightarrow 3x + 2(120 - x) = 310 \Rightarrow x + 240 = 310 \Rightarrow x = 70$, et $y = 50$.
Il a été vendu **$70$ places adultes** et **$50$ places jeunes**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le déterminant $\Delta$ du système $\begin{cases} 4x - y = 5 \\ 2x + 3y = 1 \end{cases}$ vaut :  
A. $10$  
B. $14$  
C. $-10$  
D. $12$  
*Réponse correcte :* B — *Explication :* $\Delta = 4(3) - 2(-1) = 12 + 2 = 14$.

**Question 2 :** Si deux droites associées à un système sont strictement parallèles, alors le système admet :  
A. Une solution unique  
B. Deux solutions  
C. Aucune solution ($S = \varnothing$)  
D. Une infinité de solutions  
*Réponse correcte :* C — *Explication :* Deux droites strictement parallèles n'ont aucun point d'intersection.
