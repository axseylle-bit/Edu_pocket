# SÉQUENCE 2 : FONCTIONS (PARTIE A : GÉNÉRALITÉS, PARITÉ, ÉLÉMENTS DE SYMÉTRIE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 3 du 1er Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Déterminer l'ensemble de définition $D_f$** d'une fonction polynôme, rationnelle ou irrationnelle.
2. **Étudier la parité d'une fonction** (paire ou impaire) et interpréter graphiquement la symétrie correspondante.
3. **Démontrer qu'une droite $x = a$ est axe de symétrie** ou qu'un point $\Omega(a ; b)$ est **centre de symétrie** de la courbe $\mathcal{C}_f$.

---

## I. Activité préparatoire
Soit $f(x) = x^{2} - 4x + 5$ définie sur $\mathbb{R}$.
1. Calculer $f(2 + h)$ et $f(2 - h)$ pour tout $h \in \mathbb{R}$, puis les comparer.
2. Que peut-on en déduire graphiquement pour la courbe de $f$ par rapport à la droite verticale $x = 2$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Ensemble de définition et parité
- **Ensemble de définition $D_f$ :** pour $\dfrac{A(x)}{B(x)}$, il faut $B(x) \neq 0$ ; pour $\sqrt{A(x)}$, il faut $A(x) \ge 0$.
- **Fonction paire :** $D_f$ est symétrique par rapport à $0$ et pour tout $x \in D_f$, $f(-x) = f(x)$. Graphiquement, $\mathcal{C}_f$ est symétrique par rapport à l'**axe des ordonnées $(Oy)$**.
- **Fonction impaire :** $D_f$ est symétrique par rapport à $0$ et pour tout $x \in D_f$, $f(-x) = -f(x)$. Graphiquement, $\mathcal{C}_f$ est symétrique par rapport à l'**origine $O(0 ; 0)$**.

### B. Axe et centre de symétrie quelconques
Soit $f$ une fonction définie sur $D_f$ :
- **Axe de symétrie $x = a$ :** La droite d'équation $x = a$ est axe de symétrie de $\mathcal{C}_f$ si pour tout $h \in \mathbb{R}$ tel que $a + h \in D_f$, on a $a - h \in D_f$ et :
  $$f(a + h) = f(a - h) \qquad \text{(ou } f(2a - x) = f(x)\text{)}$$
- **Centre de symétrie $\Omega(a ; b)$ :** Le point $\Omega(a ; b)$ est centre de symétrie de $\mathcal{C}_f$ si pour tout $h \in \mathbb{R}$ tel que $a + h \in D_f$, on a $a - h \in D_f$ et :
  $$\dfrac{f(a + h) + f(a - h)}{2} = b \qquad \text{(soit } f(a + h) + f(a - h) = 2b\text{)}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Parité et centre de symétrie
1. Étudier la parité de $f(x) = \dfrac{x^{3}}{x^{2} + 1}$ sur $\mathbb{R}$.
2. Montrer que le point $\Omega(1 ; 2)$ est centre de symétrie de la courbe de $g(x) = \dfrac{2x + 1}{x - 1}$ ($D_g = \mathbb{R} \setminus \{1\}$).

**Corrigé :**
1. $D_f = \mathbb{R}$ est symétrique par rapport à $0$. Pour tout $x \in \mathbb{R}$ :
   $$f(-x) = \dfrac{(-x)^{3}}{(-x)^{2} + 1} = \dfrac{-x^{3}}{x^{2} + 1} = -f(x)$$
   Donc $f$ est **impaire** ($\mathcal{C}_f$ est symétrique par rapport à $O$).
2. Pour tout $h \neq 0$, $1 + h \in D_g$ et $1 - h \in D_g$. Calculons :
   $$g(1 + h) + g(1 - h) = \dfrac{2(1 + h) + 1}{h} + \dfrac{2(1 - h) + 1}{-h} = \dfrac{3 + 2h}{h} - \dfrac{3 - 2h}{h} = \dfrac{4h}{h} = 4 = 2 \times 2$$
   Donc $\Omega(1 ; 2)$ est bien centre de symétrie de $\mathcal{C}_g$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La fonction $f(x) = x^{4} - 3x^{2} + 1$ sur $\mathbb{R}$ est :  
A. Paire  
B. Impaire  
C. Ni paire ni impaire  
D. Constante  
*Réponse correcte :* A — *Explication :* $f(-x) = (-x)^{4} - 3(-x)^{2} + 1 = f(x)$.

**Question 2 :** Pour montrer que $x = 3$ est axe de symétrie de $\mathcal{C}_f$, on vérifie que pour tout $h$ convenable :  
A. $f(3 + h) + f(3 - h) = 0$  
B. $f(3 + h) = f(3 - h)$  
C. $f(-x) = f(x)$  
D. $f(3) = 0$  
*Réponse correcte :* B — *Explication :* Critère d'axe de symétrie $x = a$ : $f(a + h) = f(a - h)$.
