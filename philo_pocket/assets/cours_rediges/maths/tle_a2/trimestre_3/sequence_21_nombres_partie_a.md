# SÉQUENCE 21 : NOMBRES (PARTIE A : DÉVELOPPEMENT DÉCIMAL ILLIMITÉ ET PÉRIODIQUE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Reconnaître un développement décimal illimité et périodique (DDIP)** et identifier sa période.
2. **Déterminer l'écriture fractionnaire irréductible $\dfrac{p}{q}$** d'un nombre rationnel donné par son DDIP.

---

## I. Activité préparatoire
Soit $x = 0{,}3333\dots = 0{,}\overline{3}$.
1. Calculer $10x$, puis $10x - x$.
2. En déduire la valeur exacte de $x$ sous forme de fraction.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Caractérisation des nombres rationnels
Tout nombre rationnel $x \in \mathbb{Q}$ admet un développement décimal qui est soit **fini** (nombre décimal), soit **illimité et périodique** à partir d'un certain rang. Réciproquement, tout nombre ayant un développement décimal illimité périodique est un **nombre rationnel**.
- *Notation :* On surligne la période. Par exemple, $0{,}272727\dots = 0{,}\overline{27}$ (période de longueur $2$), et $1{,}4\overline{5} = 1{,}4555\dots$

### B. Méthode algébrique de conversion en fraction
Soit $x$ un nombre dont la période a une longueur $k$ :
1. **Si la période commence juste après la virgule :** multiplier $x$ par $10^k$, puis calculer $10^k x - x$ pour éliminer la partie décimale infinie.
2. **S'il y a $m$ chiffres non périodiques après la virgule avant la période :** multiplier d'abord par $10^m$ pour ramener la virgule juste avant la période, puis multiplier par $10^k$ et soustraire.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Conversion de DDIP en fractions
Écrire sous forme de fraction irréductible :
1. $x = 0{,}\overline{27}$
2. $y = 2{,}\overline{135}$
3. $z = 1{,}4\overline{6}$

**Corrigé :**
1. Période de longueur $k = 2$ : $100x = 27{,}2727\dots = 27 + x \Rightarrow 99x = 27 \Rightarrow x = \dfrac{27}{99} = \dfrac{3}{11}$.
2. Période de longueur $k = 3$ : $1\,000y = 2\,135{,}135\dots = 2\,133 + y \Rightarrow 999y = 2\,133 \Rightarrow y = \dfrac{2\,133}{999} = \dfrac{79}{37}$.
3. Ici $m = 1$ chiffre avant la période ($4$), puis période de longueur $k = 1$ ($6$) :
   - $10z = 14{,}\overline{6}$ ;
   - $100z = 146{,}\overline{6}$.
   En soustrayant : $100z - 10z = 146 - 14 \Leftrightarrow 90z = 132 \Leftrightarrow z = \dfrac{132}{90} = \dfrac{22}{15}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'écriture fractionnaire de $0{,}\overline{7}$ est :  
A. $\dfrac{7}{10}$  
B. $\dfrac{7}{9}$  
C. $\dfrac{7}{99}$  
D. $\dfrac{1}{7}$  
*Réponse correcte :* B — *Explication :* $10x - x = 7 \Rightarrow 9x = 7 \Rightarrow x = \dfrac{7}{9}$.

**Question 2 :** Que vaut $0{,}\overline{9}$ ?  
A. $0{,}99$  
B. Strictement inférieur à $1$  
C. Exactement égal à $1$  
D. Irrationnel  
*Réponse correcte :* C — *Explication :* $10x - x = 9 \Rightarrow 9x = 9 \Rightarrow x = 1$.
