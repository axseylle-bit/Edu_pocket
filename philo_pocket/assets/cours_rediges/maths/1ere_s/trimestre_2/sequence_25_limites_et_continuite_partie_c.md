# SÉQUENCE 25 : LIMITES ET CONTINUITÉ (PARTIE C : ASYMPTOTES ET BRANCHES INFINIES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Identifier les asymptotes verticales et horizontales** à partir des limites de la fonction.
2. **Démontrer qu'une droite $y = ax + b$ est asymptote oblique** à la courbe $\mathscr{C}_f$ en $\pm\infty$.
3. **Déterminer la position relative** d'une courbe par rapport à son asymptote.

---

## I. Activité préparatoire
Soit la fonction $f(x) = 2x + 1 + \dfrac{3}{x - 1}$ définie sur $\mathbb{R} \setminus \{1\}$.
1. Calculer $\lim_{x \to 1^{+}} f(x)$ et $\lim_{x \to 1^{-}} f(x)$. Que peut-on dire de la droite d'équation $x = 1$ ?
2. Calculer $\lim_{x \to +\infty} [f(x) - (2x + 1)]$. Que représente la droite $(D) : y = 2x + 1$ pour $\mathscr{C}_f$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Asymptotes parallèles aux axes
- **Asymptote verticale :** Si $\lim_{x \to a^{+}} f(x) = \pm\infty$ ou $\lim_{x \to a^{-}} f(x) = \pm\infty$, alors la droite d'équation **$x = a$** est asymptote verticale à $\mathscr{C}_f$.
- **Asymptote horizontale :** Si $\lim_{x \to +\infty} f(x) = b$ (ou en $-\infty$), avec $b \in \mathbb{R}$, alors la droite d'équation **$y = b$** est asymptote horizontale à $\mathscr{C}_f$ en $+\infty$ (ou $-\infty$).

### 2. Asymptote oblique
La droite $(D) : y = ax + b$ ($a \neq 0$) est **asymptote oblique** à $\mathscr{C}_f$ en $+\infty$ (resp. $-\infty$) si et seulement si :
$$\lim_{x \to +\infty} [f(x) - (ax + b)] = 0 \quad (\text{resp. } x \to -\infty)$$
*Méthode de recherche :* Si $\lim_{x \to \pm\infty} \dfrac{f(x)}{x} = a \neq 0$ et $\lim_{x \to \pm\infty} [f(x) - ax] = b \in \mathbb{R}$, alors $y = ax + b$ est asymptote oblique.

### 3. Position relative de $\mathscr{C}_f$ et de $(D) : y = ax + b$
On étudie le **signe de la différence** $d(x) = f(x) - (ax + b)$ :
- Si $d(x) > 0$, $\mathscr{C}_f$ est **au-dessus** de $(D)$.
- Si $d(x) < 0$, $\mathscr{C}_f$ est **en dessous** de $(D)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $f(x) = \dfrac{x^{2} - 3x + 4}{x - 2}$ sur $\mathbb{R} \setminus \{2\}$.
1. Montrer que $f(x)$ peut s'écrire sous la forme $ax + b + \dfrac{c}{x - 2}$.
2. En déduire les asymptotes de $\mathscr{C}_f$ et sa position par rapport à l'asymptote oblique.  
**Corrigé :**  
1. $x^{2} - 3x + 4 = (x - 2)(x - 1) + 2$, donc $f(x) = x - 1 + \dfrac{2}{x - 2}$.
2. $\lim_{x \to 2^{+}} f(x) = +\infty$ et $\lim_{x \to 2^{-}} f(x) = -\infty$ : la droite $x = 2$ est **asymptote verticale**.  
   $\lim_{x \to \pm\infty} [f(x) - (x - 1)] = \lim_{x \to \pm\infty} \dfrac{2}{x - 2} = 0$ : la droite $(D) : y = x - 1$ est **asymptote oblique** en $+\infty$ et $-\infty$.  
   Pour la position : $f(x) - (x - 1) = \dfrac{2}{x - 2}$. Pour $x > 2$, c'est positif ($\mathscr{C}_f$ au-dessus de $(D)$) ; pour $x < 2$, c'est négatif ($\mathscr{C}_f$ en dessous de $(D)$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\lim_{x \to -\infty} f(x) = 3$, alors $\mathscr{C}_f$ admet en $-\infty$ :  
A. Une asymptote verticale $x = 3$  
B. Une asymptote horizontale $y = 3$  
C. Une asymptote oblique $y = 3x$  
D. Aucune asymptote  
*Réponse correcte :* B — Limite finie $b = 3$ à l'infini $\Rightarrow$ asymptote horizontale $y = 3$.

**Question 2 :** Si $\lim_{x \to 2^{-}} f(x) = -\infty$, alors $\mathscr{C}_f$ admet :  
A. Une asymptote horizontale $y = 2$  
B. Une asymptote verticale $x = 2$  
C. Une asymptote oblique $y = 2x$  
D. Un extremum en $2$  
*Réponse correcte :* B — Limite infinie en $a = 2$ $\Rightarrow$ asymptote verticale $x = 2$.

**Question 3 :** La droite $y = 2x - 1$ est asymptote oblique à $\mathscr{C}_f$ en $+\infty$ si :  
A. $\lim_{x \to +\infty} f(x) = 2x - 1$  
B. $\lim_{x \to +\infty} [f(x) - (2x - 1)] = 0$  
C. $f(x) = 2x - 1$  
D. $\lim_{x \to 0} [f(x) - (2x - 1)] = 0$  
*Réponse correcte :* B — L'écart entre la courbe et la droite tend vers $0$ à l'infini.

**Question 4 :** Pour étudier si $\mathscr{C}_f$ est au-dessus de $(D) : y = ax + b$, on étudie le signe de :  
A. $f'(x)$  
B. $f(x) + ax + b$  
C. $f(x) - (ax + b)$  
D. $f(x) \times (ax + b)$  
*Réponse correcte :* C — $\mathscr{C}_f$ est au-dessus lorsque $f(x) > ax + b$.

**Question 5 :** Quelle est l'asymptote horizontale de $f(x) = \dfrac{4x + 1}{2x - 3}$ ?  
A. $y = \dfrac{3}{2}$  
B. $y = 2$  
C. $x = 2$  
D. $y = -\dfrac{1}{3}$  
*Réponse correcte :* B — $\lim_{x \to \pm\infty} \dfrac{4x}{2x} = 2$.

**Question 6 :** Quelle est l'asymptote verticale de $f(x) = \dfrac{4x + 1}{2x - 3}$ ?  
A. $x = 2$  
B. $x = \dfrac{3}{2}$  
C. $y = \dfrac{3}{2}$  
D. $x = -\dfrac{1}{4}$  
*Réponse correcte :* B — Le dénominateur $2x - 3$ s'annule en $\dfrac{3}{2}$ tandis que le numérateur vaut $7 \neq 0$.

**Question 7 :** Si $f(x) = -x + 4 + \dfrac{1}{x^{2}}$, alors $\mathscr{C}_f$ par rapport à $(D) : y = -x + 4$ est :  
A. Toujours en dessous  
B. Toujours au-dessus  
C. Au-dessus pour $x > 0$ et en dessous pour $x < 0$  
D. Sécante en $0$  
*Réponse correcte :* B — $\dfrac{1}{x^{2}} > 0$ pour tout $x \neq 0$.

**Question 8 :** La courbe de $f(x) = \sqrt{x}$ admet-elle une asymptote horizontale en $+\infty$ ?  
A. Oui, $y = 0$  
B. Oui, $y = 1$  
C. Non, car $\lim_{x \to +\infty} \sqrt{x} = +\infty$  
D. Oui, $x = 0$  
*Réponse correcte :* C — La limite en $+\infty$ est infinie, pas finie.
