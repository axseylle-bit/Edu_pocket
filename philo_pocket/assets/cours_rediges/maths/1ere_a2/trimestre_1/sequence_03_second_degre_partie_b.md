# SÉQUENCE 3 : ÉQUATIONS, FONCTIONS POLYNÔMES DU SECOND DEGRÉ (PARTIE B)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer le discriminant $\Delta = b^{2} - 4ac$** d'un trinôme $ax^{2} + bx + c$.
2. **Résoudre toute équation du second degré** selon le signe de $\Delta$.
3. **Factoriser** (lorsque $\Delta \ge 0$) et **étudier le signe** d'un polynôme du second degré.

---

## I. Activité préparatoire
Résoudre les trois équations suivantes et observer le nombre de solutions dans chaque cas :
1. $x^{2} - 5x + 6 = 0$
2. $x^{2} - 4x + 4 = 0$
3. $x^{2} + 2x + 5 = 0$

---

## II. Cours structuré et Savoirs fondamentaux

Soit $P(x) = ax^{2} + bx + c$ avec $a \neq 0$, et $\Delta = b^{2} - 4ac$ son **discriminant** :

### 1. Cas $\Delta < 0$
- L'équation $P(x) = 0$ n'a **aucune solution réelle** ($S = \emptyset$).
- $P(x)$ ne se factorise pas dans $\mathbb{R}$.
- **Signe :** $P(x)$ est toujours du **signe de $a$** sur $\mathbb{R}$.

### 2. Cas $\Delta = 0$
- L'équation $P(x) = 0$ admet une **solution unique (racine double)** : $x_0 = -\dfrac{b}{2a}$.
- **Factorisation :** $P(x) = a(x - x_0)^{2}$.
- **Signe :** $P(x)$ est du **signe de $a$** sur $\mathbb{R}$ (et s'annule en $x_0$).

### 3. Cas $\Delta > 0$
- L'équation $P(x) = 0$ admet **deux racines distinctes** :
  $$x_1 = \dfrac{-b - \sqrt{\Delta}}{2a} \quad \text{et} \quad x_2 = \dfrac{-b + \sqrt{\Delta}}{2a}$$
- **Factorisation :** $P(x) = a(x - x_1)(x - x_2)$.
- **Signe :** $P(x)$ est du signe de $a$ à l'extérieur des racines et du signe contraire de $a$ entre les racines.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre $3x^{2} - 5x - 2 = 0$, puis $3x^{2} - 5x - 2 \ge 0$.  
**Corrigé :** $\Delta = (-5)^{2} - 4(3)(-2) = 25 + 24 = 49 > 0$ ($\sqrt{\Delta} = 7$).  
$x_1 = \dfrac{5 - 7}{6} = -\dfrac{1}{3}$ et $x_2 = \dfrac{5 + 7}{6} = 2$.  
Comme $a = 3 > 0$, le trinôme est positif ou nul à l'extérieur des racines :  
$S = \left]-\infty ; -\dfrac{1}{3}\right] \cup [2 ; +\infty[$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le discriminant de $2x^{2} - 4x + 5 = 0$ vaut :  
A. $56$  
B. $-24$  
C. $24$  
D. $-56$  
*Réponse correcte :* B — $\Delta = (-4)^{2} - 4(2)(5) = 16 - 40 = -24$.

**Question 2 :** Lorsque $\Delta = 0$, le trinôme $ax^{2} + bx + c$ se factorise en :  
A. $a(x - x_0)$  
B. $a(x - x_0)^{2}$  
C. $(x - x_0)^{2}$  
D. Ne se factorise pas  
*Réponse correcte :* B — Ne pas oublier le facteur $a$ devant $(x - x_0)^{2}$.

**Question 3 :** Les solutions de $x^{2} - 6x + 9 = 0$ sont :  
A. $-3$ et $3$  
B. $3$ (racine double)  
C. Aucune solution  
D. $0$ et $6$  
*Réponse correcte :* B — $\Delta = 36 - 36 = 0$, $x_0 = \dfrac{6}{2} = 3$.

**Question 4 :** Si $\Delta < 0$ et $a = -3$, alors pour tout $x \in \mathbb{R}$, $P(x)$ est :  
A. Strictement positif  
B. Strictement négatif  
C. Tantôt positif, tantôt négatif  
D. Nul en $0$  
*Réponse correcte :* B — Toujours du signe de $a = -3 < 0$.

**Question 5 :** Quelles sont les racines de $x^{2} - x - 6 = 0$ ?  
A. $-2$ et $3$  
B. $2$ et $-3$  
C. $1$ et $-6$  
D. $2$ et $3$  
*Réponse correcte :* A — $\Delta = 1 + 24 = 25$, racines $\dfrac{1 \pm 5}{2}$, soit $-2$ et $3$.

**Question 6 :** L'inéquation $-x^{2} - 4 < 0$ a pour solution sur $\mathbb{R}$ :  
A. $\emptyset$  
B. $\mathbb{R}$  
C. $]-2 ; 2[$  
D. $]2 ; +\infty[$  
*Réponse correcte :* B — $-x^{2} \le 0 \Rightarrow -x^{2} - 4 \le -4 < 0$ pour tout $x \in \mathbb{R}$.

**Question 7 :** Si $P(x)$ a deux racines $1$ et $4$ et $a = 2$, alors $P(x) < 0$ pour :  
A. $x \in ]-\infty ; 1[ \cup ]4 ; +\infty[$  
B. $x \in ]1 ; 4[$  
C. $x \in [1 ; 4]$  
D. Aucun $x$  
*Réponse correcte :* B — Entre les racines, $P(x)$ est du signe contraire de $a$.

**Question 8 :** La formule donnant les racines lorsque $\Delta > 0$ est :  
A. $\dfrac{b \pm \sqrt{\Delta}}{2a}$  
B. $\dfrac{-b \pm \sqrt{\Delta}}{2a}$  
C. $\dfrac{-b \pm \sqrt{\Delta}}{a}$  
D. $\dfrac{-b \pm \Delta}{2a}$  
*Réponse correcte :* B — $x_{1,2} = \dfrac{-b \pm \sqrt{\Delta}}{2a}$.
