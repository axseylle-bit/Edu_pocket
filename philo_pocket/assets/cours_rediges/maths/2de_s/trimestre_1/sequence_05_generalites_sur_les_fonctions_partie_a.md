# SÉQUENCE 5 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 (Semaine 4 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir une fonction numérique** d'une variable réelle, son **ensemble de définition** $D_f$, l'**image** et les **antécédents** d'un réel.
2. **Déterminer algébriquement l'ensemble de définition** $D_f$ d'une fonction comportant un quotient ou une racine carrée.
3. **Lire graphiquement** sur la courbe représentative $\mathcal{C}_f$ l'ensemble de définition, des images, des antécédents et résoudre graphiquement $f(x) = k$ ou $f(x) \ge k$.

---

## I. Activité préparatoire
À la station météorologique de **Makokou**, on enregistre la température $T(t)$ (en $^\circ\text{C}$) en fonction de l'heure $t \in [0 ; 24]$ :
1. À chaque heure $t$ correspond-il une seule température $T(t)$ ?
2. Si l'on cherche les instants $t$ où $T(t) = 25\,^\circ\text{C}$, peut-il y en avoir plusieurs dans la journée ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition, ensemble de définition, image et antécédents
- **Fonction :** Soit $D$ une partie de $\mathbb{R}$. Définir une fonction $f$ sur $D$, c'est associer à **chaque** réel $x \in D$ **au plus un** (et sur $D_f$, **un unique**) réel noté $f(x)$.
  $$f : D_f \longrightarrow \mathbb{R}, \quad x \longmapsto f(x)$$
- **Ensemble de définition ($D_f$) :** ensemble des réels $x$ pour lesquels $f(x)$ existe.
  - *Règle 1 (Quotient) :* $\dfrac{A(x)}{B(x)}$ existe si et seulement si $B(x) \neq 0$.
  - *Règle 2 (Racine carrée) :* $\sqrt{A(x)}$ existe si et seulement si $A(x) \ge 0$.
- **Image :** $y = f(x)$ est l'**image** de $x$ par $f$. Un réel de $D_f$ possède une **unique** image.
- **Antécédent :** $x \in D_f$ est un **antécédent** de $y$ par $f$ si $f(x) = y$. Un réel $y$ peut avoir $0$, $1$ ou plusieurs antécédents.

#### B. Représentation graphique $\mathcal{C}_f$
Dans un repère $(O, I, J)$ du plan, la **courbe représentative** de $f$, notée $\mathcal{C}_f$, est l'ensemble des points $M(x ; y)$ tels que :
$$x \in D_f \quad \text{et} \quad y = f(x)$$
- **Résolution graphique de $f(x) = k$ :** ce sont les abscisses des points d'intersection de $\mathcal{C}_f$ avec la droite horizontale d'équation $y = k$.
- **Résolution graphique de $f(x) > k$ :** ce sont les abscisses des points de $\mathcal{C}_f$ situés **strictement au-dessus** de la droite $y = k$.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Ensemble de définition
Déterminer l'ensemble de définition $D_f$ de chacune des fonctions suivantes :
1. $f(x) = 3x^{2} - 5x + 1$
2. $g(x) = \dfrac{2x + 1}{x - 4}$
3. $h(x) = \sqrt{2x - 6}$
4. $k(x) = \dfrac{1}{\sqrt{x + 3}}$

### Niveau 2 : Calculs d'images et d'antécédents
Soit $f$ la fonction définie sur $\mathbb{R}$ par $f(x) = x^{2} - 4x + 3$.
1. Calculer les images de $0$, $2$ et $-1$ par $f$.
2. Déterminer les antécédents éventuels de $3$ par $f$.
3. Vérifier que $f(x) = (x - 1)(x - 3)$ et en déduire les antécédents de $0$.

### Niveau 3 : Modélisation (Coût de production)
Un atelier de menuiserie à **Oyem** fabrique $x$ chaises par semaine ($x \in [0 ; 50]$). Le coût total hebdomadaire (en milliers de FCFA) est modélisé par $C(x) = 0{,}2x^{2} + 4x + 100$.
1. Quel est le coût fixe (pour $x = 0$) ?
2. Calculer le coût pour $20$ chaises.
3. Résoudre $C(x) = 220$ pour trouver le nombre de chaises produites avec un budget de $220\,000$ FCFA.

---

## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. $D_f = \mathbb{R}$ (fonction polynôme).
2. $x - 4 \neq 0 \Leftrightarrow x \neq 4$, donc $D_g = \mathbb{R} \setminus \{4\} = ]-\infty ; 4[ \cup ]4 ; +\infty[$.
3. $2x - 6 \ge 0 \Leftrightarrow x \ge 3$, donc $D_h = [3 ; +\infty[$.
4. Il faut $x + 3 \ge 0$ et $\sqrt{x + 3} \neq 0$, soit $x + 3 > 0 \Leftrightarrow x > -3$, donc $D_k = ]-3 ; +\infty[$.

### Niveau 2
1. $f(0) = 3$ ; $f(2) = 4 - 8 + 3 = -1$ ; $f(-1) = 1 + 4 + 3 = 8$.
2. $f(x) = 3 \Leftrightarrow x^{2} - 4x + 3 = 3 \Leftrightarrow x(x - 4) = 0 \Leftrightarrow x = 0$ ou $x = 4$. Antécédents de $3$ : $0$ et $4$.
3. $(x - 1)(x - 3) = x^{2} - 3x - x + 3 = x^{2} - 4x + 3 = f(x)$. Donc $f(x) = 0 \Leftrightarrow x = 1$ ou $x = 3$.

### Niveau 3
1. $C(0) = 100$, soit $100\,000$ FCFA.
2. $C(20) = 0{,}2 \times 400 + 80 + 100 = 260$, soit $260\,000$ FCFA.
3. $0{,}2x^{2} + 4x + 100 = 220 \Leftrightarrow 0{,}2x^{2} + 4x - 120 = 0 \Leftrightarrow x^{2} + 20x - 600 = 0$. En remarquant $(x - 16)(x + 36) = x^{2} + 20x - 576$... résolvons exactement : $(x + 10)^{2} - 700 = 0 \Rightarrow x = -10 + 10\sqrt{7} \approx 16{,}46$ chaises (soit $16$ chaises complètes dans le budget).

---

## IV. Évaluation Sommative & Mini-Quiz (8 questions)

**Question 1 :** Quel est l'ensemble de définition de $f(x) = \dfrac{5}{x + 2}$ ?  
A. $\mathbb{R}$  
B. $\mathbb{R} \setminus \{2\}$  
C. $\mathbb{R} \setminus \{-2\}$  
D. $]-2 ; +\infty[$  
*Réponse correcte :* C  
*Explication :* Le dénominateur $x + 2$ s'annule pour $x = -2$.

**Question 2 :** Quel est l'ensemble de définition de $g(x) = \sqrt{5 - x}$ ?  
A. $[5 ; +\infty[$  
B. $]-\infty ; 5]$  
C. $]-\infty ; 5[$  
D. $\mathbb{R} \setminus \{5\}$  
*Réponse correcte :* B  
*Explication :* Il faut $5 - x \ge 0 \Leftrightarrow x \le 5$.

**Question 3 :** Si $f(3) = -7$, alors :  
A. $3$ est l'image de $-7$  
B. $-7$ est l'antécédent de $3$  
C. $-7$ est l'image de $3$  
D. Le point $(-7 ; 3) \in \mathcal{C}_f$  
*Réponse correcte :* C  
*Explication :* $f(x)$ est l'image de $x$, et $(3 ; -7) \in \mathcal{C}_f$.

**Question 4 :** Un réel $x \in D_f$ peut avoir :  
A. Plusieurs images par $f$  
B. Aucune image par $f$  
C. Une unique image par $f$  
D. Uniquement $0$ comme image  
*Réponse correcte :* C  
*Explication :* Par définition d'une fonction sur $D_f$, chaque $x \in D_f$ a exactement une image.

**Question 5 :** Les solutions de $f(x) = 2$ se lisent graphiquement comme les abscisses des points d'intersection de $\mathcal{C}_f$ avec la droite :  
A. $x = 2$  
B. $y = 2$  
C. $y = 2x$  
D. $y = 0$  
*Réponse correcte :* B  
*Explication :* On cherche les $x$ dont l'ordonnée $y = f(x)$ vaut $2$.

**Question 6 :** Soit $f(x) = 2x^{2} - 1$. Quelle est l'image de $-3$ ?  
A. $-19$  
B. $17$  
C. $35$  
D. $11$  
*Réponse correcte :* B  
*Explication :* $2 \times (-3)^{2} - 1 = 2 \times 9 - 1 = 17$.

**Question 7 :** Quels sont les antécédents de $0$ par $f(x) = x^{2} - 9$ ?  
A. $3$ uniquement  
B. $-3$ et $3$  
C. $-9$ et $9$  
D. Aucun  
*Réponse correcte :* B  
*Explication :* $x^{2} - 9 = 0 \Leftrightarrow (x - 3)(x + 3) = 0 \Leftrightarrow x = 3$ ou $x = -3$.

**Question 8 :** Le point $A(2 ; 5)$ appartient à $\mathcal{C}_f$ si et seulement si :  
A. $f(5) = 2$  
B. $f(2) = 5$  
C. $f(2) + f(5) = 0$  
D. $2 \notin D_f$  
*Réponse correcte :* B  
*Explication :* Un point $(x ; y)$ est sur $\mathcal{C}_f$ si $x \in D_f$ et $y = f(x)$.
