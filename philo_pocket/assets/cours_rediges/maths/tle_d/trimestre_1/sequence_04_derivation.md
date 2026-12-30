# SÉQUENCE 4 : DÉRIVATION (APPROXIMATION AFFINE, DÉRIVABILITÉ, IAF)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Étudier la dérivabilité en un point** (à droite, à gauche, demi-tangentes, point anguleux, tangente verticale).
2. **Utiliser l'approximation affine locale** $f(a + h) \approx f(a) + h f'(a)$ et calculer les dérivées composées $(g \circ u)' = (g' \circ u) \cdot u'$.
3. **Calculer des dérivées successives** et appliquer l'**inégalité des accroissements finis (IAF)**.

---

## I. Activité préparatoire
Soit $f(x) = |x^{2} - 1|$ sur $\mathbb{R}$.
1. Exprimer $f(x)$ sans valeur absolue au voisinage de $1$.
2. Calculer $\lim\limits_{h \to 0^{+}} \dfrac{f(1 + h) - f(1)}{h}$ et $\lim\limits_{h \to 0^{-}} \dfrac{f(1 + h) - f(1)}{h}$. Que conclure pour la dérivabilité de $f$ en $1$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Dérivabilité en $a$, à droite et à gauche
- $f$ est dérivable en $a$ si $\lim\limits_{h \to 0} \dfrac{f(a + h) - f(a)}{h} = \ell \in \mathbb{R}$ ; on note $f'(a) = \ell$.
- **Dérivabilité à droite / à gauche :** $f$ est dérivable en $a$ si et seulement si elle est dérivable à droite et à gauche en $a$ **et** $f_d'(a) = f_g'(a)$. Sinon, la courbe présente un **point anguleux** (deux demi-tangentes de pentes distinctes).
- **Tangente verticale :** Si $\lim\limits_{x \to a} \dfrac{f(x) - f(a)}{x - a} = \pm\infty$, $f$ n'est pas dérivable en $a$ mais $\mathcal{C}_f$ admet une **tangente verticale** $x = a$.
- **Approximation affine :** Au voisinage de $a$, $f(a + h) \approx f(a) + h\,f'(a)$.

### B. Opérations, dérivées successives et IAF
- **Dérivée d'une composée :** $(g \circ u)'(x) = u'(x) \cdot g'(u(x))$. En particulier : $(u^n)' = n\,u'\,u^{n-1}$, $(\sqrt{u})' = \dfrac{u'}{2\sqrt{u}}$.
- **Inégalité des accroissements finis (IAF) :** Si $f$ est dérivable sur $[a ; b]$ et $m \le f'(x) \le M$ sur $[a ; b]$, alors $m(b - a) \le f(b) - f(a) \le M(b - a)$. En particulier, si $|f'(x)| \le k$ sur $I$, alors pour tous $x, y \in I$, $|f(x) - f(y)| \le k\,|x - y|$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Dérivabilité en $0$ d'une fonction irrationnelle
Soit $f(x) = x\sqrt{x}$ définie sur $[0 ; +\infty[$. Étudier la dérivabilité de $f$ en $0$.

**Corrigé :**
Pour $h > 0$, $\dfrac{f(0 + h) - f(0)}{h} = \dfrac{h\sqrt{h}}{h} = \sqrt{h} \xrightarrow[h \to 0^{+}]{} 0 \in \mathbb{R}$.
Donc $f$ est dérivable à droite en $0$, $f_d'(0) = 0$ : $\mathcal{C}_f$ admet une demi-tangente horizontale en $O(0 ; 0)$.

### Exercice 2 : Dérivée composée et IAF
Soit $g(x) = \cos(2x)$ sur $\mathbb{R}$. Calculer $g'(x)$ et montrer que pour tous $x, y \in \mathbb{R}$, $|\cos(2x) - \cos(2y)| \le 2|x - y|$.

**Corrigé :**
$g'(x) = -2\sin(2x)$. Pour tout $t \in \mathbb{R}$, $|g'(t)| = 2|\sin(2t)| \le 2$. D'après l'IAF, $|\cos(2x) - \cos(2y)| \le 2|x - y|$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La fonction $x \mapsto \sqrt{x}$ en $0^{+}$ admet :  
A. Une tangente horizontale  
B. Une tangente verticale ($x = 0$)  
C. Un point anguleux  
D. Aucune tangente  
*Réponse correcte :* B — *Explication :* $\lim\limits_{h \to 0^{+}} \dfrac{\sqrt{h}}{h} = \lim\limits_{h \to 0^{+}} \dfrac{1}{\sqrt{h}} = +\infty$.

**Question 2 :** La dérivée de $f(x) = \sin(3x + 1)$ est :  
A. $\cos(3x + 1)$  
B. $3\cos(3x + 1)$  
C. $-3\cos(3x + 1)$  
D. $3\sin(3x + 1)$  
*Réponse correcte :* B — *Explication :* $(g \circ u)' = u' \cdot g'(u)$ avec $u'(x) = 3$.
