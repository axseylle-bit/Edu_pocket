# SÉQUENCE 17 : PRIMITIVES ($\int_{a}^{x} f(t)\,dt$, PRIMITIVES USUELLES, OPÉRATIONS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 10 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître l'existence et la structure des primitives** d'une fonction continue sur un intervalle $I$, ainsi que la notation $x \mapsto \displaystyle\int_{a}^{x} f(t)\,dt$.
2. **Calculer toute primitive usuelle ou composée** ($u' u^n$, $\dfrac{u'}{\sqrt{u}}$, $u'\cos u$, $u'\sin u$, $\dfrac{u'}{\cos^{2} u}$).
3. **Déterminer l'unique primitive** prenant une valeur donnée en un point $x_0$.

---

## I. Activité préparatoire
Soit $f(x) = \sin(x)\,\cos^{3}(x)$ sur $\mathbb{R}$.
1. En posant $u(x) = \cos(x)$, exprimer $f(x)$ sous la forme $-u'(x)\,[u(x)]^{3}$.
2. En déduire la primitive $F$ de $f$ sur $\mathbb{R}$ vérifiant $F(0) = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Théorème :** Toute fonction $f$ continue sur un intervalle $I$ admet des primitives sur $I$. Pour tout $a \in I$, la fonction $F(x) = \displaystyle\int_{a}^{x} f(t)\,dt$ est l'**unique primitive de $f$ sur $I$ s'annulant en $a$**.
- **Ensemble des primitives :** Si $F_0$ est une primitive de $f$ sur $I$, toute primitive de $f$ sur $I$ s'écrit $F(x) = F_0(x) + C$ ($C \in \mathbb{R}$).
- **Opérations et formes composées :**
  - $\int (u' u^n) = \dfrac{u^{n+1}}{n + 1} + C$ ($n \in \mathbb{Z} \setminus \{-1\}$) ;
  - $\int \dfrac{u'}{2\sqrt{u}} = \sqrt{u} + C$ ;
  - $\int u'\cos(u) = \sin(u) + C$ ; $\int u'\sin(u) = -\cos(u) + C$ ; $\int \dfrac{u'}{\cos^{2}(u)} = \tan(u) + C$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Primitives et condition initiale
1. Déterminer une primitive de $f(x) = \tan^{2}(x)$ sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$ en utilisant $1 + \tan^{2}(x) = \dfrac{1}{\cos^{2}(x)}$.
2. Déterminer la primitive $G$ de $g(x) = \dfrac{x - 1}{\sqrt{x^{2} - 2x + 5}}$ sur $\mathbb{R}$ vérifiant $G(1) = 3$.

**Corrigé :**
1. $\tan^{2}(x) = (1 + \tan^{2}(x)) - 1 = \dfrac{1}{\cos^{2}(x)} - 1$, donc $F(x) = \tan(x) - x$.
2. Soit $u(x) = x^{2} - 2x + 5 \ge 4 > 0$, $u'(x) = 2(x - 1)$.
   $g(x) = \dfrac{u'(x)}{2\sqrt{u(x)}} \Rightarrow G(x) = \sqrt{x^{2} - 2x + 5} + C$.
   $G(1) = \sqrt{1 - 2 + 5} + C = 2 + C = 3 \Rightarrow C = 1$. Donc $G(x) = \sqrt{x^{2} - 2x + 5} + 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La fonction $F(x) = \displaystyle\int_{3}^{x} \dfrac{1}{t^{2} + 1}\,dt$ vérifie :  
A. $F(3) = 1$ et $F'(x) = \dfrac{1}{x^{2} + 1}$  
B. $F(3) = 0$ et $F'(x) = \dfrac{1}{x^{2} + 1}$  
C. $F(0) = 0$ et $F'(x) = \dfrac{-2x}{(x^{2} + 1)^{2}}$  
D. $F'(3) = 0$  
*Réponse correcte :* B — *Explication :* $\int_a^a = 0$ et $F'(x) = f(x)$.

**Question 2 :** Une primitive de $h(x) = \cos^{2}(x)$ sur $\mathbb{R}$ (en linéarisant $\cos^{2} x = \dfrac{1 + \cos(2x)}{2}$) est :  
A. $\dfrac{x}{2} + \dfrac{\sin(2x)}{4}$  
B. $\dfrac{\cos^{3}(x)}{3}$  
C. $\dfrac{x}{2} - \dfrac{\sin(2x)}{4}$  
D. $\dfrac{\sin(2x)}{2}$  
*Réponse correcte :* A — *Explication :* $\int \left(\dfrac{1}{2} + \dfrac{1}{2}\cos(2x)\right)dx = \dfrac{x}{2} + \dfrac{\sin(2x)}{4}$.
