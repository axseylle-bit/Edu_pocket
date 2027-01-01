# SÉQUENCE 9 : CONTINUITÉ (BIJECTION, PROLONGEMENT, FONCTION RÉCIPROQUE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 7 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser la continuité en un point, sur un intervalle**, la **composée** et le **prolongement par continuité**.
2. **Appliquer le théorème des valeurs intermédiaires (TVI)** et le **théorème de la bijection** (injection, surjection, bijection, image d'un intervalle).
3. **Étudier la fonction réciproque $f^{-1}$** d'une fonction continue strictement monotone (continuité, monotonie, symétrie par rapport à $y = x$, dérivabilité).

---

## I. Activité préparatoire
Soit $f(x) = x + \sqrt{x^{2} + 1}$ sur $\mathbb{R}$.
1. Montrer que $f$ réalise une bijection de $\mathbb{R}$ sur $]0 ; +\infty[$.
2. Exprimer $f^{-1}(y)$ pour tout $y > 0$ en résolvant $y = x + \sqrt{x^{2} + 1}$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Continuité et dérivabilité :** Toute fonction dérivable en $a$ est continue en $a$ (la réciproque est fausse, ex. $|x|$ en $0$).
- **Image d'un intervalle :** L'image d'un intervalle par une fonction continue est un intervalle (et l'image d'un segment $[a ; b]$ est un segment $[m ; M]$).
- **Bijection :** Si $f$ est continue et strictement monotone sur $I$, alors $f$ réalise une bijection de $I$ sur $J = f(I)$. Sa réciproque $f^{-1} : J \to I$ est continue, strictement monotone de **même sens de variation** que $f$, et si $f'(x_0) \neq 0$, $(f^{-1})'(f(x_0)) = \dfrac{1}{f'(x_0)}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Prolongement et réciproque
1. La fonction $f(x) = \dfrac{\sin(x)}{x}$ définie sur $\mathbb{R}^{*}$ est-elle prolongeable par continuité en $0$ ?
2. Soit $g(x) = \tan(x)$ sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$. Justifier l'existence de $g^{-1}$ (notée $\arctan$) sur $\mathbb{R}$ et calculer $(\arctan)'(y)$ pour tout $y \in \mathbb{R}$.

**Corrigé :**
1. $\lim\limits_{x \to 0} \dfrac{\sin(x)}{x} = 1 \in \mathbb{R}$, donc $f$ est prolongeable par continuité en $0$ en posant $\tilde{f}(0) = 1$.
2. Sur $I = \left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$, $g$ est continue, strictement croissante ($g'(x) = 1 + \tan^{2}(x) > 0$), avec $\lim\limits_{-\dfrac{\pi}{2}^{+}} g = -\infty$ et $\lim\limits_{\dfrac{\pi}{2}^{-}} g = +\infty$. Donc $g$ réalise une bijection de $I$ sur $\mathbb{R}$.
   Pour tout $y \in \mathbb{R}$, en posant $x = \arctan(y) \in I$ (soit $\tan(x) = y$) :
   $$(\arctan)'(y) = \dfrac{1}{g'(x)} = \dfrac{1}{1 + \tan^{2}(x)} = \dfrac{1}{1 + y^{2}}$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'image de l'intervalle $[0 ; 2]$ par $f(x) = x^{2} - 2x$ est :  
A. $[0 ; 0]$  
B. $[-1 ; 0]$  
C. $[0 ; 4]$  
D. $[-1 ; 4]$  
*Réponse correcte :* B — *Explication :* Minimum en $x = 1$ ($f(1) = -1$) et $f(0) = f(2) = 0$.

**Question 2 :** Si $f(x) = x^{5} + x$, alors $(f^{-1})'(2)$ vaut :  
A. $\dfrac{1}{6}$  
B. $6$  
C. $\dfrac{1}{2}$  
D. $\dfrac{1}{5}$  
*Réponse correcte :* A — *Explication :* $f(1) = 2$ et $f'(1) = 5(1)^{4} + 1 = 6$, donc $(f^{-1})'(2) = \dfrac{1}{6}$.
