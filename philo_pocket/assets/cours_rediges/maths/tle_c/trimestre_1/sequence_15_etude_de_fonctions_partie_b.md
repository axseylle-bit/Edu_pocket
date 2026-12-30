# SÉQUENCE 15 : ÉTUDE DE FONCTIONS (PARTIE B : PARITÉ, PÉRIODICITÉ, FONCTIONS CIRCULAIRES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Exploiter la périodicité et la parité** pour réduire au maximum l'intervalle d'étude d'une fonction trigonométrique.
2. **Dériver et étudier des fonctions circulaires** combinant $\sin$, $\cos$ et $\tan$ (résolution d'inéquations trigonométriques sur l'intervalle réduit, extremums, tracé).

---

## I. Activité préparatoire
Soit $f(x) = \cos(2x) + 2\sin(x)$ définie sur $\mathbb{R}$.
1. Montrer que $f$ est $2\pi$-périodique.
2. Est-elle paire ou impaire ? Quel intervalle d'étude suffit-il de choisir ?

---

## II. Méthode d'étude des fonctions circulaires

1. **Périodicité :** Si $x \mapsto f(ax + b)$ avec $\cos$ ou $\sin$ ($a > 0$), la période est $T = \dfrac{2\pi}{a}$ (pour $\tan(ax + b)$, $T = \dfrac{\pi}{a}$). Pour une somme, prendre le PPCM des périodes. On réduit à un intervalle de longueur $T$ centré en $0$, soit $\left[-\dfrac{T}{2} ; \dfrac{T}{2}\right]$ ou $[0 ; T]$.
2. **Parité / Symétrie :** Si $f$ est paire ou impaire, on réduit à $\left[0 ; \dfrac{T}{2}\right]$.
3. **Dérivée et signe :** Factoriser $f'(x)$ (souvent grâce aux formules d'addition ou de duplication $\sin(2x) = 2\sin x \cos x$, $\cos(2x) = 1 - 2\sin^{2} x$) pour étudier son signe sur l'intervalle réduit.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude complète d'une fonction trigonométrique
Soit $f(x) = \sin(2x) - 2\sin(x)$ définie sur $\mathbb{R}$.
1. Montrer que $f$ est $2\pi$-périodique et impaire. En déduire un intervalle d'étude $[0 ; \pi]$.
2. Calculer $f'(x)$ et l'exprimer en fonction de $\cos(x)$ uniquement, puis dresser le tableau de variation de $f$ sur $[0 ; \pi]$.

**Corrigé :**
1. $f(x + 2\pi) = \sin(2x + 4\pi) - 2\sin(x + 2\pi) = f(x)$ ($2\pi$-périodique).
   $f(-x) = \sin(-2x) - 2\sin(-x) = -\sin(2x) + 2\sin(x) = -f(x)$ (impaire).
   On étudie sur $[0 ; \pi]$, puis on complète sur $[-\pi ; 0]$ par symétrie centrale par rapport à $O$, puis sur $\mathbb{R}$ par translations de vecteurs $2k\pi\vec{i}$.
2. $f'(x) = 2\cos(2x) - 2\cos(x) = 2(2\cos^{2}(x) - 1) - 2\cos(x) = 2(2\cos^{2}(x) - \cos(x) - 1)$.
   Racines de $2X^{2} - X - 1 = 0$ : $X_1 = 1$ et $X_2 = -\dfrac{1}{2}$, donc :
   $$f'(x) = 2(\cos x - 1)(2\cos x + 1)$$
   Sur $[0 ; \pi]$, $\cos x - 1 \le 0$ (nul en $0$). Ainsi $f'(x)$ a le signe opposé de $(2\cos x + 1)$ :
   - Sur $\left[0 ; \dfrac{2\pi}{3}\right]$, $\cos x \ge -\dfrac{1}{2} \Rightarrow f'(x) \le 0$ ($f$ décroît de $0$ à $-\dfrac{3\sqrt{3}}{2}$).
   - Sur $\left[\dfrac{2\pi}{3} ; \pi\right]$, $\cos x \le -\dfrac{1}{2} \Rightarrow f'(x) \ge 0$ ($f$ croît de $-\dfrac{3\sqrt{3}}{2}$ à $0$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La période de la fonction $f(x) = \tan(3x)$ est :  
A. $2\pi$  
B. $\dfrac{2\pi}{3}$  
C. $\dfrac{\pi}{3}$  
D. $\pi$  
*Réponse correcte :* C — *Explication :* $\tan$ est $\pi$-périodique, donc $\tan(3x)$ a pour période $\dfrac{\pi}{3}$.

**Question 2 :** La fonction $g(x) = \cos^{2}(x) - \sin(x)$ est :  
A. Paire  
B. Impaire  
C. Ni paire ni impaire  
D. Constante  
*Réponse correcte :* C — *Explication :* $\cos^{2}(-x) = \cos^{2}(x)$ mais $\sin(-x) = -\sin(x)$.
