# SÉQUENCE 36 : NOTATION EXPONENTIELLE D'UN NOMBRE COMPLEXE (EULER, MOIVRE, RACINES $n$-IÈMES, ÉQUATIONS DANS $\mathbb{C}$)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser la notation exponentielle** $z = r\,e^{i\theta}$, les **formules d'Euler et de Moivre** (linéarisation et expression de $\cos(nx), \sin(nx)$).
2. **Déterminer les racines $n$-ièmes** d'un nombre complexe (et racines $n$-ièmes de l'unité $\mathbb{U}_n$).
3. **Résoudre dans $\mathbb{C}$ des équations du 1er et 2nd degré** (y compris à coefficients complexes via recherche des racines carrées d'un complexe) et factoriser des polynômes dans $\mathbb{C}$.

---

## I. Activité préparatoire
On cherche les deux racines carrées complexes $\delta = x + iy$ du nombre $\Delta = 3 + 4i$.
1. Écrire le système vérifié par $x$ et $y$ en égalant partie réelle, partie imaginaire et module ($|\delta|^{2} = |\Delta|$).
2. En déduire les deux valeurs de $\delta$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Euler & Moivre :** $\cos\theta = \dfrac{e^{i\theta} + e^{-i\theta}}{2}$, $\sin\theta = \dfrac{e^{i\theta} - e^{-i\theta}}{2i}$, $(e^{i\theta})^n = e^{in\theta}$.
- **Racines $n$-ièmes de $Z = R\,e^{i\alpha}$ ($R > 0$) :** $z_k = \sqrt[n]{R}\;e^{i\left(\dfrac{\alpha}{n} + \dfrac{2k\pi}{n}\right)}$ ($0 \le k \le n - 1$). La somme des $n$ racines $n$-ièmes ($n \ge 2$) est toujours **nulle**.
- **Équation du 2nd degré à coefficients complexes $az^{2} + bz + c = 0$ ($a \neq 0$) :**
  On calcule $\Delta = b^{2} - 4ac \in \mathbb{C}$, on cherche une racine carrée complexe $\delta$ telle que $\delta^{2} = \Delta$ (via $x^{2} - y^{2} = \text{Re}(\Delta)$, $2xy = \text{Im}(\Delta)$, $x^{2} + y^{2} = |\Delta|$), puis $z_{1,2} = \dfrac{-b \pm \delta}{2a}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Équation du 2nd degré à coefficients complexes
Résoudre dans $\mathbb{C}$ l'équation $z^{2} - (3 + 2i)z + (1 + 3i) = 0$.

**Corrigé :**
$\Delta = (3 + 2i)^{2} - 4(1 + 3i) = (9 + 12i - 4) - (4 + 12i) = 1$.
Ici $\delta = 1$ convient directement :
- $z_1 = \dfrac{3 + 2i - 1}{2} = 1 + i$ ;
- $z_2 = \dfrac{3 + 2i + 1}{2} = 2 + i$.
Donc $S = \{1 + i ; 2 + i\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La somme des $5$ racines $5$-ièmes de l'unité ($1 + \omega + \omega^{2} + \omega^{3} + \omega^{4}$) vaut :  
A. $5$  
B. $1$  
C. $0$  
D. $-1$  
*Réponse correcte :* C — *Explication :* Pour tout $n \ge 2$, la somme des racines $n$-ièmes de $1$ est nulle.

**Question 2 :** Les racines carrées de $2i$ dans $\mathbb{C}$ sont :  
A. $1 + i$ et $-1 - i$  
B. $1 - i$ et $-1 + i$  
C. $\sqrt{2}i$ et $-\sqrt{2}i$  
D. $2$ et $-2$  
*Réponse correcte :* A — *Explication :* $(1 + i)^{2} = 1 + 2i - 1 = 2i$.
