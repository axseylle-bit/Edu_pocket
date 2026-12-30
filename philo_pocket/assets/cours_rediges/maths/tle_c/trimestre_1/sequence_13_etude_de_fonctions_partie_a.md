# SÉQUENCE 13 : ÉTUDE DE FONCTIONS (PARTIE A : SYMÉTRIES, TRANSFORMATIONS DE COURBES, FONCTIONS USUELLES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Démontrer l'existence d'un axe de symétrie $x = a$** ou d'un **centre de symétrie $\Omega(a ; b)$**.
2. **Déduire la courbe de $|f(x)|$, $f(|x|)$, $-f(x)$ et $f(x + a) + b$** à partir de celle de $f$.
3. **Conduire l'étude complète** de fonctions polynômes, rationnelles et irrationnelles.

---

## I. Activité préparatoire
À partir de la courbe $\mathcal{C}_f$ d'une fonction $f$, comment obtient-on :
1. La courbe de $g(x) = |f(x)|$ ?
2. La courbe de $h(x) = f(|x|)$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Éléments de symétrie
- **Axe de symétrie $x = a$ :** $\forall x \in D_f,\; 2a - x \in D_f$ et $f(2a - x) = f(x)$ (ou $f(a + h) = f(a - h)$).
- **Centre de symétrie $\Omega(a ; b)$ :** $\forall x \in D_f,\; 2a - x \in D_f$ et $f(2a - x) + f(x) = 2b$.

### B. Courbes associées à $\mathcal{C}_f$
- **$-f(x)$ :** symétrique de $\mathcal{C}_f$ par rapport à $(Ox)$.
- **$f(x + a) + b$ :** image de $\mathcal{C}_f$ par la translation de vecteur $\vec{u}(-a ; b)$.
- **$|f(x)|$ :** coïncide avec $\mathcal{C}_f$ là où $f(x) \ge 0$, et symétrique par rapport à $(Ox)$ là où $f(x) < 0$.
- **$f(|x|)$ :** fonction paire ; coïncide avec $\mathcal{C}_f$ pour $x \ge 0$, puis on complète par symétrie par rapport à $(Oy)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Centre de symétrie et courbe associée
Soit $f(x) = x + 1 + \dfrac{1}{x - 2}$ sur $\mathbb{R} \setminus \{2\}$.
1. Montrer que $\Omega(2 ; 3)$ est centre de symétrie de $\mathcal{C}_f$.
2. Comment tracer la courbe de $g(x) = f(x - 1) + 2$ à partir de $\mathcal{C}_f$ ?

**Corrigé :**
1. Pour $h \neq 0$, $2 + h \in D_f$ et $2 - h \in D_f$ :
   $$f(2 + h) + f(2 - h) = \left(3 + h + \dfrac{1}{h}\right) + \left(3 - h - \dfrac{1}{h}\right) = 6 = 2 \times 3$$
   Donc $\Omega(2 ; 3)$ est centre de symétrie de $\mathcal{C}_f$.
2. $\mathcal{C}_g$ est l'image de $\mathcal{C}_f$ par la translation de vecteur $\vec{u}(1 ; 2)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La courbe de $x \mapsto f(x - 3) + 2$ s'obtient à partir de $\mathcal{C}_f$ par la translation de vecteur :  
A. $(-3 ; 2)$  
B. $(3 ; 2)$  
C. $(3 ; -2)$  
D. $(-3 ; -2)$  
*Réponse correcte :* B — *Explication :* $f(x + a) + b$ correspond à $\vec{u}(-a ; b)$, ici $a = -3 \Rightarrow -a = 3$ et $b = 2$.

**Question 2 :** La fonction $x \mapsto f(|x|)$ est toujours :  
A. Impaire  
B. Paire  
C. Positive  
D. Croissante  
*Réponse correcte :* B — *Explication :* $f(|-x|) = f(|x|)$.
