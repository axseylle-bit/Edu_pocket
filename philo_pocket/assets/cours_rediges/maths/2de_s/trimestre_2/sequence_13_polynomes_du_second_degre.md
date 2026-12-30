# SÉQUENCE 13 : POLYNÔMES DU SECOND DEGRÉ

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Mettre un trinôme du second degré** $P(x) = ax^{2} + bx + c$ ($a \neq 0$) sous **forme canonique**.
2. **Calculer le discriminant** $\Delta = b^{2} - 4ac$, déterminer le nombre et les valeurs des **racines** et factoriser $P(x)$.
3. **Déterminer le signe** d'un trinôme du second degré selon les valeurs de $x \in \mathbb{R}$.

---

## I. Activité préparatoire
On considère le trinôme $P(x) = x^{2} - 6x + 5$.
1. Compléter l'égalité : $x^{2} - 6x = (x - 3)^{2} - \dots$
2. En déduire que $P(x) = (x - 3)^{2} - 4$, puis factoriser $P(x)$ et résoudre $P(x) = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Forme canonique et discriminant
Soit $P(x) = ax^{2} + bx + c$ avec $a \in \mathbb{R}^{*}$ et $b, c \in \mathbb{R}$.
En factorisant par $a$ et en complétant le carré :
$$P(x) = a\left[\left(x + \dfrac{b}{2a}\right)^{2} - \dfrac{\Delta}{4a^{2}}\right], \qquad \text{où } \Delta = b^{2} - 4ac$$
Le nombre $\Delta$ est appelé **discriminant** du trinôme $P(x)$.

### B. Résolution de $ax^{2} + bx + c = 0$ et factorisation
- **Si $\Delta < 0$ :** L'équation n'a **aucune solution réelle** ($S = \varnothing$) ; $P(x)$ n'est pas factorisable dans $\mathbb{R}$.
- **Si $\Delta = 0$ :** L'équation admet une **racine double** $x_0 = -\dfrac{b}{2a}$ et $P(x) = a(x - x_0)^{2}$.
- **Si $\Delta > 0$ :** L'équation admet **deux racines réelles distinctes** :
  $$x_1 = \dfrac{-b - \sqrt{\Delta}}{2a} \qquad \text{et} \qquad x_2 = \dfrac{-b + \sqrt{\Delta}}{2a}$$
  et $P(x) = a(x - x_1)(x - x_2)$. De plus, $x_1 + x_2 = -\dfrac{b}{a}$ et $x_1 x_2 = \dfrac{c}{a}$.

### C. Signe du trinôme $ax^{2} + bx + c$
- **Si $\Delta < 0$ :** $P(x)$ est toujours du **signe de $a$** sur $\mathbb{R}$.
- **Si $\Delta = 0$ :** $P(x)$ est du **signe de $a$** pour tout $x \neq x_0$, et s'annule en $x_0$.
- **Si $\Delta > 0$** (avec $x_1 < x_2$) : $P(x)$ est du **signe de $a$ à l'extérieur** des racines ($]-\infty ; x_1[ \cup ]x_2 ; +\infty[$), et du **signe de $-a$ à l'intérieur** ($]x_1 ; x_2[$).

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Forme canonique, discriminant et factorisation
Pour chacun des trinômes suivants, calculer $\Delta$, résoudre $P(x) = 0$ et factoriser si possible :
1. $P_1(x) = 2x^{2} - 5x - 3$
2. $P_2(x) = x^{2} - 6x + 9$
3. $P_3(x) = -x^{2} + 2x - 5$

### Exercice 2 : Inéquation du second degré
Résoudre dans $\mathbb{R}$ l'inéquation : $2x^{2} - 5x - 3 \le 0$.

---

## Corrigés détaillés

### Exercice 1
1. $\Delta = (-5)^{2} - 4(2)(-3) = 25 + 24 = 49 > 0$ ($\sqrt{\Delta} = 7$).  
   $x_1 = \dfrac{5 - 7}{4} = -\dfrac{1}{2}$ et $x_2 = \dfrac{5 + 7}{4} = 3$. $P_1(x) = 2\left(x + \dfrac{1}{2}\right)(x - 3) = (2x + 1)(x - 3)$.
2. $\Delta = (-6)^{2} - 4(1)(9) = 0$. Racine double $x_0 = 3$. $P_2(x) = (x - 3)^{2}$.
3. $\Delta = 2^{2} - 4(-1)(-5) = 4 - 20 = -16 < 0$. Pas de racine réelle ($S = \varnothing$), non factorisable dans $\mathbb{R}$.

### Exercice 2
Pour $P_1(x) = 2x^{2} - 5x - 3$, on a $a = 2 > 0$ et les racines $-\dfrac{1}{2}$ et $3$. Le trinôme est négatif ou nul **entre** les racines :
$$S = \left[-\dfrac{1}{2} ; 3\right]$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Quel est le discriminant de $x^{2} + 4x + 5$ ?  
A. $36$  
B. $-4$  
C. $4$  
D. $-16$  
*Réponse correcte :* B — $\Delta = 4^{2} - 4(1)(5) = 16 - 20 = -4$.

**Question 2 :** Si $\Delta = 0$, alors $ax^{2} + bx + c = 0$ admet :  
A. Aucune solution  
B. Une solution double $-\dfrac{b}{2a}$  
C. Deux solutions opposées  
D. Une infinité de solutions  
*Réponse correcte :* B — Formule de la racine double.

**Question 3 :** Si $x_1$ et $x_2$ sont les racines de $2x^{2} - 8x + 6 = 0$, leur somme $x_1 + x_2$ vaut :  
A. $-4$  
B. $4$  
C. $3$  
D. $8$  
*Réponse correcte :* B — $x_1 + x_2 = -\dfrac{b}{a} = \dfrac{8}{2} = 4$.

**Question 4 :** Le produit $x_1 x_2$ des racines de $3x^{2} + 5x - 12 = 0$ vaut :  
A. $-4$  
B. $4$  
C. $-\dfrac{5}{3}$  
D. $-12$  
*Réponse correcte :* A — $x_1 x_2 = \dfrac{c}{a} = \dfrac{-12}{3} = -4$.

**Question 5 :** Si $\Delta < 0$ et $a = -2$, alors pour tout $x \in \mathbb{R}$, $P(x)$ est :  
A. Strictement positif  
B. Strictement négatif  
C. Positif ou nul  
D. De signe variable  
*Réponse correcte :* B — Toujours du signe de $a = -2 < 0$.

**Question 6 :** La forme canonique de $x^{2} + 2x - 3$ est :  
A. $(x + 1)^{2} - 4$  
B. $(x + 1)^{2} - 2$  
C. $(x - 1)^{2} - 4$  
D. $(x + 2)^{2} - 7$  
*Réponse correcte :* A — $(x + 1)^{2} - 1 - 3 = (x + 1)^{2} - 4$.

**Question 7 :** Les solutions de $(x - 2)(x + 5) > 0$ sont :  
A. $]-5 ; 2[$  
B. $]-\infty ; -5[ \cup ]2 ; +\infty[$  
C. $[-5 ; 2]$  
D. $]2 ; +\infty[$  
*Réponse correcte :* B — $a = 1 > 0$, donc strictement positif à l'extérieur des racines $-5$ et $2$.

**Question 8 :** La factorisation de $3x^{2} - 3x - 6$ est :  
A. $(x + 1)(x - 2)$  
B. $3(x + 1)(x - 2)$  
C. $3(x - 1)(x + 2)$  
D. $(3x + 1)(x - 2)$  
*Réponse correcte :* B — Ne jamais oublier le facteur $a = 3$.
