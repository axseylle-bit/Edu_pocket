# SÉQUENCE 36 : HOMOTHÉTIE (PARTIE B : COMPOSÉE, EFFET ANALYTIQUE)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Déterminer l'expression analytique** d'une homothétie $h(O, k)$ en repère : $x' - x_O = k(x - x_O)$ et $y' - y_O = k(y - y_O)$.
2. **Composer deux homothéties** de même centre ou de centres distincts (homothétie de rapport $kk'$ ou translation si $kk' = 1$).
3. **Utiliser l'homothétie** pour résoudre des problèmes d'alignement et de concours de droites.

---

## I. Activité préparatoire
Dans un repère, on considère $O(1 ; 2)$ et l'homothétie $h$ de centre $O$ et de rapport $k = 3$.
Soit $M(x ; y)$ et $M'(x' ; y') = h(M)$. Traduire $\overrightarrow{OM'} = 3\,\overrightarrow{OM}$ en coordonnées.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Expression analytique d'une homothétie
Soit $h$ l'homothétie de centre $\Omega(a ; b)$ et de rapport $k \in \mathbb{R}^{*}$. $M'(x' ; y') = h(M(x ; y))$ équivaut à :
$$\begin{cases} x' = kx + (1 - k)a \\ y' = ky + (1 - k)b \end{cases} \qquad \text{(soit } x' - a = k(x - a),\; y' - b = k(y - b)\text{)}$$
Réciproquement, toute transformation d'écriture $x' = kx + c$, $y' = ky + d$ ($k \neq 1$) est une **homothétie de rapport $k$** ; si $k = 1$, c'est une **translation**.

### B. Composée de deux homothéties
- **Même centre $\Omega$ :** $h(\Omega, k') \circ h(\Omega, k) = h(\Omega, k \times k')$.
- **Centres distincts :** la composée de $h_1(\Omega_1, k_1)$ et $h_2(\Omega_2, k_2)$ est :
  - si $k_1 k_2 \neq 1$ : une **homothétie** de rapport $k_1 k_2$ (dont le centre appartient à $(\Omega_1\Omega_2)$) ;
  - si $k_1 k_2 = 1$ : une **translation**.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Expression analytique et réciproque
Soit $f$ la transformation du plan qui à $M(x ; y)$ associe $M'(x' ; y')$ tel que $x' = -2x + 3$ et $y' = -2y - 6$.
1. Montrer que $f$ admet un unique point invariant $\Omega$ dont on calculera les coordonnées.
2. En déduire la nature et les éléments caractéristiques de $f$.

---

## Corrigés détaillés

### Exercice 1
1. $M$ invariant $\Leftrightarrow x = -2x + 3 \text{ et } y = -2y - 6 \Leftrightarrow 3x = 3 \text{ et } 3y = -6 \Leftrightarrow x = 1 \text{ et } y = -2$. Donc $\Omega(1 ; -2)$.
2. $x' - 1 = -2(x - 1)$ et $y' - (-2) = -2(y - (-2))$, soit $\overrightarrow{\Omega M'} = -2\,\overrightarrow{\Omega M}$ : $f$ est l'**homothétie de centre $\Omega(1 ; -2)$ et de rapport $k = -2$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'image de $M(x ; y)$ par l'homothétie de centre $O(0 ; 0)$ et de rapport $k = 4$ est :  
A. $(x + 4 ; y + 4)$  
B. $(4x ; 4y)$  
C. $\left(\dfrac{x}{4} ; \dfrac{y}{4}\right)$  
D. $(-4x ; -4y)$  
*Réponse correcte :* B — $\overrightarrow{OM'} = 4\,\overrightarrow{OM}$.

**Question 2 :** La composée de deux homothéties de même centre $O$ et de rapports $2$ et $-3$ est :  
A. Une translation  
B. L'homothétie de centre $O$ et de rapport $-6$  
C. L'homothétie de centre $O$ et de rapport $-1$  
D. Une rotation  
*Réponse correcte :* B — On multiplie les rapports : $2 \times (-3) = -6$.

**Question 3 :** La composée de deux homothéties de centres distincts et de rapports $k_1 = 2$ et $k_2 = \dfrac{1}{2}$ est :  
A. Une homothétie de rapport $1$  
B. Une translation  
C. Une symétrie centrale  
D. Une rotation  
*Réponse correcte :* B — $k_1 k_2 = 1$ avec centres distincts donne une translation.

**Question 4 :** L'écriture $x' = 3x - 4$, $y' = 3y + 2$ caractérise :  
A. Une translation  
B. Une homothétie de rapport $3$  
C. Une rotation  
D. Une symétrie  
*Réponse correcte :* B — Coefficient $k = 3 \neq 1$.

**Question 5 :** Le centre $\Omega$ de $x' = 3x - 4$, $y' = 3y + 2$ a pour coordonnées :  
A. $(-4 ; 2)$  
B. $(2 ; -1)$  
C. $(-2 ; 1)$  
D. $(0 ; 0)$  
*Réponse correcte :* B — $x = 3x - 4 \Rightarrow x = 2$ et $y = 3y + 2 \Rightarrow y = -1$.

**Question 6 :** La réciproque de $h(\Omega, k)$ ($k \neq 0$) est :  
A. $h(\Omega, -k)$  
B. $h\left(\Omega, \dfrac{1}{k}\right)$  
C. $h(\Omega, k)$  
D. Une translation  
*Réponse correcte :* B — $k \times \dfrac{1}{k} = 1$ donne l'identité.

**Question 7 :** L'écriture $x' = x + 5$, $y' = y - 2$ représente :  
A. Une homothétie de rapport $1$ (translation de vecteur $\vec{u}(5 ; -2)$)  
B. Une homothétie de rapport $5$  
C. Une symétrie  
D. Une rotation  
*Réponse correcte :* A — $k = 1$ correspond à une translation.

**Question 8 :** L'image du barycentre de $(A, \alpha), (B, \beta)$ par une homothétie $h$ est :  
A. Le barycentre des images $(h(A), \alpha), (h(B), \beta)$  
B. Toujours le centre $O$  
C. Le milieu de $[AB]$  
D. Non définie  
*Réponse correcte :* A — L'homothétie conserve les rapports vectoriels et donc le barycentre.
