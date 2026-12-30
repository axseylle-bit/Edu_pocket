# SÉQUENCE 7 : DÉRIVATION (DÉRIVABILITÉ, COMPOSÉE, VARIATIONS, DÉRIVÉES SUCCESSIVES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Étudier la dérivabilité en un point** (à droite, à gauche, interprétation géométrique des demi-tangentes et tangente verticale).
2. **Calculer toute dérivée** (somme, produit, quotient, **composée $(g \circ u)' = (g' \circ u) \cdot u'$**) et les **dérivées successives** $f^{(n)}$.
3. **Relier le signe de $f'$ au sens de variation** et identifier les extrémums et points d'inflexion.

---

## I. Activité préparatoire
Soit $f(x) = \cos(2x + \dfrac{\pi}{3})$.
1. Calculer $f'(x)$, $f''(x)$, $f^{(3)}(x)$ et $f^{(4)}(x)$.
2. Conjecturer une formule pour $f^{(n)}(x)$ en fonction de $n \in \mathbb{N}^{*}$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Dérivabilité en $a$ :** $f$ est dérivable en $a$ ssi $f$ est dérivable à droite et à gauche en $a$ et $f_d'(a) = f_g'(a)$.
- **Approximation affine :** $f(a + h) = f(a) + h\,f'(a) + h\,\varepsilon(h)$ avec $\lim\limits_{h \to 0} \varepsilon(h) = 0$.
- **Composée :** $(g \circ u)' = u' \cdot (g' \circ u)$.
- **Dérivées successives :** $f^{(n)} = (f^{(n-1)})'$. Si $f''$ s'annule en $x_0$ en changeant de signe, $(x_0 ; f(x_0))$ est un **point d'inflexion**.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Dérivée $n$-ième par récurrence
Soit $f(x) = \dfrac{1}{1 - x}$ sur $]-\infty ; 1[$. Démontrer par récurrence que pour tout $n \in \mathbb{N}$, $f^{(n)}(x) = \dfrac{n!}{(1 - x)^{n+1}}$.

**Corrigé :**
- *Initialisation ($n = 0$) :* $f^{(0)}(x) = f(x) = \dfrac{0!}{(1 - x)^{1}} = \dfrac{1}{1 - x}$.
- *Hérédité :* Supposons $f^{(k)}(x) = k!(1 - x)^{-(k+1)}$. En dérivant :
  $$f^{(k+1)}(x) = k!\left(-(k + 1)\right)(-1)(1 - x)^{-(k+2)} = \dfrac{(k + 1)!}{(1 - x)^{k+2}}$$
  La formule est vraie pour tout $n \in \mathbb{N}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = \tan(x)$ sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$ est :  
A. $\dfrac{1}{\sin^{2} x}$  
B. $1 + \tan^{2}(x) = \dfrac{1}{\cos^{2} x}$  
C. $-\dfrac{1}{\cos^{2} x}$  
D. $\cot(x)$  
*Réponse correcte :* B — *Explication :* $\left(\dfrac{\sin x}{\cos x}\right)' = \dfrac{\cos^{2} x + \sin^{2} x}{\cos^{2} x} = \dfrac{1}{\cos^{2} x}$.

**Question 2 :** Si $f(x) = \sin(x)$, alors $f^{(4)}(x)$ vaut :  
A. $\cos(x)$  
B. $-\sin(x)$  
C. $\sin(x)$  
D. $-\cos(x)$  
*Réponse correcte :* C — *Explication :* Dérivées successives de $\sin x$ : $\cos x, -\sin x, -\cos x, \sin x$.
