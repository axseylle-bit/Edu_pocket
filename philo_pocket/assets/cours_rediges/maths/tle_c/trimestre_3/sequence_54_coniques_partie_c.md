# SÉQUENCE 54 : CONIQUES (PARTIE C : DÉFINITION BIFOCALE DES CONIQUES À CENTRE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition bifocale** d'une ellipse ($MF + MF' = 2a$) et d'une hyperbole ($|MF - MF'| = 2a$).
2. **Construire point par point** une conique à centre et **construire géométriquement la tangente** en un point $M$ à l'aide des rayons focaux (propriété de la bissectrice).

---

## I. Activité préparatoire
On fixe deux points $F$ et $F'$ distants de $2c = 6\text{ cm}$ et une ficelle de longueur $2a = 10\text{ cm}$ tendue par un crayon en $M$.
1. Quelle relation vérifie $MF + MF'$ ?
2. Lorsque $M$ est sur $(FF')$ entre $F$ et $F'$? Non, à l'extérieur de $[FF']$, où se trouvent les deux sommets $A$ et $A'$ ?

---

## II. Cours structuré et Savoirs fondamentaux

Soient $F$ et $F'$ deux points distincts (les **foyers**) tels que $FF' = 2c > 0$, et soit $a > 0$ :
- **Ellipse ($2a > 2c$, i.e. $a > c$) :** ensemble des points $M$ du plan tels que :
  $$MF + MF' = 2a$$
  *(Construction point par point : choisir $r \in [a - c ; a + c]$ et prendre l'intersection des cercles $\mathcal{C}(F, r)$ et $\mathcal{C}(F', 2a - r)$.)*
- **Hyperbole ($0 < 2a < 2c$, i.e. $a < c$) :** ensemble des points $M$ du plan tels que :
  $$|MF - MF'| = 2a$$
  *(Construction : intersection des cercles $\mathcal{C}(F, r)$ et $\mathcal{C}(F', r \pm 2a)$.)*
- **Propriété optique des tangentes :**
  - Pour une **ellipse**, la tangente en $M$ est la **bissectrice extérieure** de l'angle $\widehat{FMF'}$ (la normale en $M$ est la bissectrice intérieure).
  - Pour une **hyperbole**, la tangente en $M$ est la **bissectrice intérieure** de l'angle $\widehat{FMF'}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Définition bifocale et excentricité
Soient $F(-3 ; 0)$ et $F'(3 ; 0)$ dans un repère orthonormé. Identifier l'ensemble des points $M(x ; y)$ tels que :
1. $MF + MF' = 10$ ;
2. $|MF - MF'| = 4$.

**Corrigé :**
Ici $2c = FF' = 6 \Rightarrow c = 3$.
1. $2a = 10 \Rightarrow a = 5 > c = 3$ : c'est une **ellipse** de centre $O(0 ; 0)$, de demi-grand axe $a = 5$, de demi-petit axe $b = \sqrt{a^{2} - c^{2}} = \sqrt{25 - 9} = 4$ et d'excentricité $e = \dfrac{3}{5}$. Équation : $\dfrac{x^{2}}{25} + \dfrac{y^{2}}{16} = 1$.
2. $2a = 4 \Rightarrow a = 2 < c = 3$ : c'est une **hyperbole** de centre $O(0 ; 0)$, avec $a = 2$, $b = \sqrt{c^{2} - a^{2}} = \sqrt{9 - 4} = \sqrt{5}$ et $e = \dfrac{3}{2}$. Équation : $\dfrac{x^{2}}{4} - \dfrac{y^{2}}{5} = 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble des points $M$ vérifiant $MF + MF' = FF'$ est :  
A. Une ellipse  
B. Le segment $[FF']$  
C. Une hyperbole  
D. La médiatrice de $[FF']$  
*Réponse correcte :* B — *Explication :* Cas limite d'égalité triangulaire ($a = c$).

**Question 2 :** En un point $M$ d'une hyperbole de foyers $F$ et $F'$, la tangente est :  
A. La médiatrice de $[FF']$  
B. La bissectrice intérieure de $\widehat{FMF'}$  
C. La bissectrice extérieure de $\widehat{FMF'}$  
D. Perpendiculaire à $(MF)$  
*Réponse correcte :* B — *Explication :* Propriété focale de la tangente à l'hyperbole.
