# SÉQUENCE 27 : DÉRIVATION (PARTIE G : FONCTIONS RATIONNELLES ET ASYMPTOTES OBLIQUES)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Étudier une fonction rationnelle** du type $f(x) = ax + b + \dfrac{c}{dx + e}$ (limites, dérivée, tableau de variations).
2. **Démontrer qu'une droite $y = ax + b$ est asymptote oblique** à la courbe $\mathscr{C}_f$ en $\pm\infty$.
3. **Déterminer la position relative** de $\mathscr{C}_f$ par rapport à son asymptote oblique et tracer la courbe.

---

## I. Activité préparatoire
Soit $f(x) = x + 1 + \dfrac{4}{x - 2}$ définie sur $\mathbb{R} \setminus \{2\}$.
1. Calculer $\lim_{x \to +\infty} [f(x) - (x + 1)]$. Que représente la droite $(D) : y = x + 1$ ?
2. Étudier le signe de $f(x) - (x + 1)$ selon les valeurs de $x$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Asymptote oblique et asymptote verticale
Pour $f(x) = ax + b + \dfrac{c}{dx + e}$ ($c \neq 0$, $d \neq 0$) :
- **Asymptote verticale :** $x = -\dfrac{e}{d}$ (valeur qui annule le dénominateur).
- **Asymptote oblique :** Comme $\lim_{x \to \pm\infty} \dfrac{c}{dx + e} = 0$, on a :
  $$\lim_{x \to \pm\infty} [f(x) - (ax + b)] = 0$$
  La droite $(D) : y = ax + b$ est **asymptote oblique** à $\mathscr{C}_f$ en $+\infty$ et en $-\infty$.

### 2. Position relative de $\mathscr{C}_f$ et de $(D)$
On étudie le signe de $f(x) - (ax + b) = \dfrac{c}{dx + e}$ :
- Si $\dfrac{c}{dx + e} > 0$, $\mathscr{C}_f$ est **au-dessus** de $(D)$.
- Si $\dfrac{c}{dx + e} < 0$, $\mathscr{C}_f$ est **en dessous** de $(D)$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Étudier les variations et les asymptotes de $f(x) = x - 2 + \dfrac{9}{x + 1}$ sur $\mathbb{R} \setminus \{-1\}$.  
**Corrigé :**  
- **Asymptotes :** $x = -1$ (verticale) et $(D) : y = x - 2$ (oblique en $\pm\infty$).  
- **Dérivée :** $f'(x) = 1 - \dfrac{9}{(x + 1)^{2}} = \dfrac{(x + 1)^{2} - 9}{(x + 1)^{2}} = \dfrac{(x - 2)(x + 4)}{(x + 1)^{2}}$.  
  $f'(x) > 0$ sur $]-\infty ; -4[$ et $]2 ; +\infty[$ ($f$ croissante) ; $f'(x) < 0$ sur $]-4 ; -1[$ et $]-1 ; 2[$ ($f$ décroissante).  
  Maximum local : $f(-4) = -4 - 2 + \dfrac{9}{-3} = -9$ ; minimum local : $f(2) = 2 - 2 + \dfrac{9}{3} = 3$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $f(x) = 2x + 3 - \dfrac{1}{x - 1}$, l'asymptote oblique a pour équation :  
A. $y = 2x + 3$  
B. $x = 1$  
C. $y = -1$  
D. $y = 2x$  
*Réponse correcte :* A — $\lim_{x \to \pm\infty} [f(x) - (2x + 3)] = 0$.

**Question 2 :** Pour la même fonction $f(x) = 2x + 3 - \dfrac{1}{x - 1}$, l'asymptote verticale est :  
A. $x = -1$  
B. $x = 1$  
C. $y = 1$  
D. $x = 3$  
*Réponse correcte :* B — $x - 1 = 0 \iff x = 1$.

**Question 3 :** Si $f(x) - (x + 2) = \dfrac{5}{x - 3}$, alors pour $x > 3$, $\mathscr{C}_f$ est par rapport à $y = x + 2$ :  
A. Au-dessus  
B. En dessous  
C. Confondue  
D. Sécante  
*Réponse correcte :* A — Pour $x > 3$, $\dfrac{5}{x - 3} > 0$.

**Question 4 :** Pour justifier que $y = ax + b$ est asymptote oblique à $\mathscr{C}_f$ en $+\infty$, il faut montrer :  
A. $\lim_{x \to +\infty} f(x) = b$  
B. $\lim_{x \to +\infty} [f(x) - (ax + b)] = 0$  
C. $f'(x) = a$  
D. $f(0) = b$  
*Réponse correcte :* B — L'écart vertical entre $\mathscr{C}_f$ et la droite tend vers $0$.

**Question 5 :** La dérivée de $f(x) = x + \dfrac{4}{x}$ sur $]0 ; +\infty[$ s'annule en :  
A. $x = 4$  
B. $x = 2$  
C. $x = 1$  
D. $x = 0$  
*Réponse correcte :* B — $1 - \dfrac{4}{x^{2}} = 0 \iff x^{2} = 4 \iff x = 2$ (pour $x > 0$).

**Question 6 :** Soit $f(x) = -x + 1 + \dfrac{2}{x}$. Quelle est l'asymptote oblique ?  
A. $y = -x + 1$  
B. $y = x + 1$  
C. $x = 0$  
D. $y = 2$  
*Réponse correcte :* A — $\dfrac{2}{x} \to 0$ quand $x \to \pm\infty$.

**Question 7 :** Si $f'(x) = \dfrac{x^{2} + 1}{(x - 2)^{2}}$ sur $\mathbb{R} \setminus \{2\}$, alors $f$ est :  
A. Croissante sur $]-\infty ; 2[$ et sur $]2 ; +\infty[$  
B. Décroissante partout  
C. Constante  
D. Croissante puis décroissante  
*Réponse correcte :* A — $x^{2} + 1 > 0$ et $(x - 2)^{2} > 0$, donc $f'(x) > 0$ sur chaque intervalle.

**Question 8 :** La position relative de $\mathscr{C}_f$ par rapport à $(D) : y = ax + b$ s'obtient en étudiant le signe de :  
A. $f'(x)$  
B. $f(x) - (ax + b)$  
C. $f(x) + (ax + b)$  
D. $ax + b$  
*Réponse correcte :* B — On compare l'ordonnée de la courbe $f(x)$ à celle de la droite $ax + b$.
