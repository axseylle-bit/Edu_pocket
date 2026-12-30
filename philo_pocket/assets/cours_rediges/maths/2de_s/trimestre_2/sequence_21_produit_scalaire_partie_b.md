# SÉQUENCE 21 : PRODUIT SCALAIRE (PARTIE B : EXPRESSION ANALYTIQUE, THÉORÈMES D'AL-KASHI ET DE LA MÉDIANE)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Calculer le produit scalaire en repère orthonormé** par la formule $\vec{u} \cdot \vec{v} = xx' + yy'$.
2. **Appliquer le théorème d'Al-Kashi** (pythagore généralisé) pour calculer une longueur ou un angle dans un triangle quelconque.
3. **Utiliser le théorème de la médiane** ($MA^{2} + MB^{2} = 2\,MI^{2} + \dfrac{AB^{2}}{2}$).

---

## I. Activité préparatoire
Dans un repère orthonormé $(O, \vec{i}, \vec{j})$, soient $\vec{u} = x\,\vec{i} + y\,\vec{j}$ et $\vec{v} = x'\,\vec{i} + y'\,\vec{j}$.
1. Que valent $\vec{i} \cdot \vec{i}$, $\vec{j} \cdot \vec{j}$ et $\vec{i} \cdot \vec{j}$ ?
2. Développer $(x\,\vec{i} + y\,\vec{j}) \cdot (x'\,\vec{i} + y'\,\vec{j})$ par bilinéarité.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Expression analytique en repère orthonormé
Dans un repère orthonormé $(O, \vec{i}, \vec{j})$, pour $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ :
$$\vec{u} \cdot \vec{v} = xx' + yy'$$
- **Orthogonalité analytique :** $\vec{u} \perp \vec{v} \Leftrightarrow xx' + yy' = 0$.
- **Calcul d'angle :** $\cos(\widehat{\vec{u} ; \vec{v}}) = \dfrac{xx' + yy'}{\sqrt{x^{2} + y^{2}}\sqrt{x'^{2} + y'^{2}}}$.

### B. Théorème d'Al-Kashi (Formule des cosinus)
Dans un triangle $ABC$ de côtés $a = BC$, $b = AC$, $c = AB$ :
$$a^{2} = b^{2} + c^{2} - 2bc\cos(\widehat{BAC})$$
*(De même pour $b^{2}$ et $c^{2}$.)* Lorsque $\widehat{BAC} = 90^\circ$, on retrouve le théorème de Pythagore.

### C. Théorème de la médiane
Soit $[AB]$ un segment de milieu $I$. Pour tout point $M$ du plan :
$$MA^{2} + MB^{2} = 2\,MI^{2} + \dfrac{AB^{2}}{2} \qquad \text{et} \qquad \overrightarrow{MA} \cdot \overrightarrow{MB} = MI^{2} - \dfrac{AB^{2}}{4}$$

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Orthogonalité et angle en repère orthonormé
On donne $A(1 ; 2)$, $B(4 ; 3)$ et $C(2 ; -1)$.
1. Calculer $\overrightarrow{AB} \cdot \overrightarrow{AC}$. Le triangle $ABC$ est-il rectangle en $A$ ?
2. Calculer les longueurs $AB$ et $AC$, puis $\cos(\widehat{BAC})$.

### Exercice 2 : Application d'Al-Kashi
Dans un triangle $ABC$, on donne $AB = 5$, $AC = 8$ et $\widehat{BAC} = 60^\circ$. Calculer $BC$.

---

## Corrigés détaillés

### Exercice 1
1. $\overrightarrow{AB}(3 ; 1)$ et $\overrightarrow{AC}(1 ; -3)$. $\overrightarrow{AB} \cdot \overrightarrow{AC} = 3(1) + 1(-3) = 3 - 3 = 0$. Oui, $ABC$ est **rectangle en $A$**.
2. $AB = \sqrt{10}$, $AC = \sqrt{10}$ et $\cos(\widehat{BAC}) = 0$ ($\widehat{BAC} = 90^\circ$).

### Exercice 2
Par Al-Kashi : $BC^{2} = 5^{2} + 8^{2} - 2(5)(8)\cos(60^\circ) = 25 + 64 - 80 \times \dfrac{1}{2} = 89 - 40 = 49$. Donc $BC = 7$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** En repère orthonormé, si $\vec{u}(2 ; -3)$ et $\vec{v}(6 ; 4)$, alors $\vec{u} \cdot \vec{v}$ vaut :  
A. $24$  
B. $0$  
C. $12$  
D. $-24$  
*Réponse correcte :* B — $2(6) + (-3)(4) = 12 - 12 = 0$.

**Question 2 :** Les vecteurs $\vec{u}(4 ; 1)$ et $\vec{v}(-2 ; 8)$ sont :  
A. Colinéaires  
B. Orthogonaux  
C. Égaux  
D. Opposés  
*Réponse correcte :* B — $4(-2) + 1(8) = -8 + 8 = 0$.

**Question 3 :** Dans Al-Kashi, si $\widehat{A} = 90^\circ$, on retrouve :  
A. Thalès  
B. Pythagore  
C. Chasles  
D. La médiane  
*Réponse correcte :* B — $\cos(90^\circ) = 0 \Rightarrow a^{2} = b^{2} + c^{2}$.

**Question 4 :** Si $I$ est le milieu de $[AB]$, alors $\overrightarrow{MA} \cdot \overrightarrow{MB} = 0$ équivaut à :  
A. $M$ sur $(AB)$  
B. $MI = \dfrac{AB}{2}$ (cercle de diamètre $[AB]$)  
C. $M = I$  
D. $MA = MB$  
*Réponse correcte :* B — $MI^{2} - \dfrac{AB^{2}}{4} = 0 \Leftrightarrow MI = \dfrac{AB}{2}$.

**Question 5 :** Que vaut $xx' + yy'$ pour $\vec{u}(1 ; 5)$ et $\vec{v}(-3 ; 2)$ ?  
A. $7$  
B. $13$  
C. $-13$  
D. $17$  
*Réponse correcte :* A — $1(-3) + 5(2) = -3 + 10 = 7$.

**Question 6 :** Dans un triangle $ABC$ avec $b = 3$, $c = 4$ et $a = \sqrt{13}$, $\cos(\widehat{A})$ vaut :  
A. $\dfrac{1}{2}$  
B. $0$  
C. $-\dfrac{1}{2}$  
D. $\dfrac{\sqrt{3}}{2}$  
*Réponse correcte :* A — $13 = 9 + 16 - 24\cos(\widehat{A}) \Rightarrow 24\cos(\widehat{A}) = 12 \Rightarrow \cos(\widehat{A}) = \dfrac{1}{2}$.

**Question 7 :** La formule $\vec{u} \cdot \vec{v} = xx' + yy'$ est valable uniquement dans un repère :  
A. Quelconque  
B. Orthogonal seulement  
C. Orthonormé  
D. Direct uniquement  
*Réponse correcte :* C — Nécessite $\vec{i} \cdot \vec{j} = 0$ et $\|\vec{i}\| = \|\vec{j}\| = 1$.

**Question 8 :** Si $AB = 6$ et $I$ milieu de $[AB]$, alors $MA^{2} + MB^{2}$ vaut :  
A. $2\,MI^{2} + 18$  
B. $2\,MI^{2} + 36$  
C. $MI^{2} + 18$  
D. $2\,MI^{2} + 9$  
*Réponse correcte :* A — $\dfrac{AB^{2}}{2} = \dfrac{36}{2} = 18$.
