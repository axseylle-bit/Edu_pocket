# SÉQUENCE 4 : DÉRIVÉE (NOMBRE DÉRIVÉ, TANGENTE, CALCULS)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 6 (Semaine 6 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Définir le nombre dérivé $f'(a)$** comme limite du taux d'accroissement en $a$ et l'interpréter graphiquement comme coefficient directeur de la tangente.
2. **Déterminer l'équation réduite de la tangente** à la courbe $\mathcal{C}_f$ au point d'abscisse $a$ : $y = f'(a)(x - a) + f(a)$.
3. **Calculer la fonction dérivée $f'$** d'une somme, d'un produit, d'un quotient et d'une fonction composée simple.

---

## I. Activité préparatoire
Soit $f(x) = x^{2}$. On cherche la pente de la courbe au point $A(1 ; 1)$.
1. Pour $h \neq 0$, calculer le taux d'accroissement $\dfrac{f(1 + h) - f(1)}{h}$.
2. Quelle est sa limite lorsque $h \to 0$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Nombre dérivé et tangente
Soit $f$ une fonction définie sur un intervalle ouvert contenant $a$.
- $f$ est **dérivable en $a$** si le taux d'accroissement $\dfrac{f(a + h) - f(a)}{h}$ admet une limite finie lorsque $h \to 0$. Cette limite est le **nombre dérivé**, noté $f'(a)$.
- **Interprétation géométrique :** Si $f$ est dérivable en $a$, la courbe $\mathcal{C}_f$ admet au point $A(a ; f(a))$ une **tangente** $(T)$ de coefficient directeur $f'(a)$, dont l'équation est :
  $$y = f'(a)(x - a) + f(a)$$
  Si $f'(a) = 0$, la tangente en $A$ est **horizontale** ($y = f(a)$).

### B. Dérivées des fonctions usuelles et opérations

| Fonction $f(x)$ | Dérivée $f'(x)$ | Domaine de dérivabilité |
| :--- | :--- | :--- |
| $k$ (constante) | $0$ | $\mathbb{R}$ |
| $x^{n}$ ($n \in \mathbb{N}^{*}$) | $nx^{n-1}$ | $\mathbb{R}$ |
| $\dfrac{1}{x}$ | $-\dfrac{1}{x^{2}}$ | $\mathbb{R}^{*}$ |
| $\sqrt{x}$ | $\dfrac{1}{2\sqrt{x}}$ | $]0 ; +\infty[$ |

**Règles de dérivation** (pour deux fonctions $u$ et $v$ dérivables sur $I$) :
- $(u + v)' = u' + v'$ et $(k\,u)' = k\,u'$ ;
- **Produit :** $(u \cdot v)' = u'v + uv'$ ;
- **Inverse et Quotient :** $\left(\dfrac{1}{v}\right)' = -\dfrac{v'}{v^{2}}$ et $\left(\dfrac{u}{v}\right)' = \dfrac{u'v - uv'}{v^{2}}$ (pour $v \neq 0$) ;
- **Puissance et racine :** $(u^{n})' = n\,u'\,u^{n-1}$ et $(\sqrt{u})' = \dfrac{u'}{2\sqrt{u}}$ (pour $u > 0$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Calculs de dérivées
Déterminer $f'(x)$ sur l'ensemble de dérivabilité pour :
1. $f(x) = 2x^{3} - 5x^{2} + 4x - 7$
2. $g(x) = \dfrac{3x - 1}{x + 2}$ ($x \neq -2$)
3. $h(x) = (2x + 1)^{4}$

**Corrigé :**
1. $f'(x) = 6x^{2} - 10x + 4$.
2. $u(x) = 3x - 1 \Rightarrow u'(x) = 3$ ; $v(x) = x + 2 \Rightarrow v'(x) = 1$.
   $$g'(x) = \dfrac{3(x + 2) - 1(3x - 1)}{(x + 2)^{2}} = \dfrac{3x + 6 - 3x + 1}{(x + 2)^{2}} = \dfrac{7}{(x + 2)^{2}}$$
3. $h'(x) = 4 \times 2 \times (2x + 1)^{3} = 8(2x + 1)^{3}$.

### Exercice 2 : Équation de la tangente
Soit $f(x) = x^{2} - 3x + 4$. Déterminer l'équation de la tangente $(T)$ à $\mathcal{C}_f$ au point d'abscisse $a = 2$.

**Corrigé :**
$f(2) = 4 - 6 + 4 = 2$. $f'(x) = 2x - 3$, donc $f'(2) = 4 - 3 = 1$.
Équation de $(T)$ : $y = 1(x - 2) + 2$, soit $y = x$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $f(x) = \dfrac{1}{2x + 1}$ est :  
A. $\dfrac{1}{2}$  
B. $-\dfrac{2}{(2x + 1)^{2}}$  
C. $-\dfrac{1}{(2x + 1)^{2}}$  
D. $\dfrac{2}{(2x + 1)^{2}}$  
*Réponse correcte :* B — *Explication :* $\left(\dfrac{1}{v}\right)' = -\dfrac{v'}{v^{2}}$ avec $v'(x) = 2$.

**Question 2 :** Si $f(1) = 3$ et $f'(1) = -2$, l'équation de la tangente à $\mathcal{C}_f$ en $a = 1$ est :  
A. $y = -2x + 5$  
B. $y = -2x + 1$  
C. $y = 3x - 2$  
D. $y = -2x + 3$  
*Réponse correcte :* A — *Explication :* $y = -2(x - 1) + 3 = -2x + 5$.
