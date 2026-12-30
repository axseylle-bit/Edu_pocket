# SÉQUENCE 20 : TRIGONOMÉTRIE (PARTIE A : ANGLES ORIENTÉS, RADIANS ET CERCLE TRIGONOMÉTRIQUE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Convertir les mesures d'angles** entre degrés et radians et déterminer la mesure principale d'un angle orienté.
2. **Maîtriser les angles orientés de vecteurs** (relation de Chasles, symétries, colinéarité).
3. **Connaître les valeurs remarquables** de $\cos x$ et $\sin x$ et les formules d'angles associés.

---

## I. Activité préparatoire
Sur le cercle trigonométrique de rayon $1$, le périmètre complet mesure $2\pi$ et correspond à $360^{\circ}$.
1. À combien de radians correspondent $180^{\circ}$, $90^{\circ}$, $60^{\circ}$, $45^{\circ}$ et $30^{\circ}$ ?
2. Si un point parcourt un angle de $\dfrac{17\pi}{4}$, combien de tours complets a-t-il effectués et où se situe-t-il sur le cercle ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Mesure principale d'un angle orienté
- Tout angle orienté $(\vec{u}, \vec{v})$ admet une infinité de mesures de la forme $\alpha + 2k\pi$ ($k \in \mathbb{Z}$).
- L'unique mesure appartenant à l'intervalle $]-\pi ; \pi]$ est appelée **mesure principale** de $(\vec{u}, \vec{v})$.

### 2. Propriétés des angles orientés
- **Relation de Chasles :** $(\vec{u}, \vec{v}) + (\vec{v}, \vec{w}) = (\vec{u}, \vec{w}) \pmod{2\pi}$.
- $(\vec{v}, \vec{u}) = -(\vec{u}, \vec{v}) \pmod{2\pi}$.
- $(-\vec{u}, \vec{v}) = (\vec{u}, \vec{v}) + \pi \pmod{2\pi}$ et $(-\vec{u}, -\vec{v}) = (\vec{u}, \vec{v}) \pmod{2\pi}$.
- $\vec{u}$ et $\vec{v}$ sont colinéaires de même sens $\Leftrightarrow (\vec{u}, \vec{v}) = 0 \pmod{2\pi}$ ; de sens contraires $\Leftrightarrow (\vec{u}, \vec{v}) = \pi \pmod{2\pi}$.

### 3. Cosinus, sinus et angles associés
Pour tout réel $x$, $\cos^{2} x + \sin^{2} x = 1$, $-1 \le \cos x \le 1$ et $-1 \le \sin x \le 1$.  
**Angles associés :**
- $\cos(-x) = \cos x$ et $\sin(-x) = -\sin x$
- $\cos(\pi - x) = -\cos x$ et $\sin(\pi - x) = \sin x$
- $\cos(\pi + x) = -\cos x$ et $\sin(\pi + x) = -\sin x$
- $\cos\left(\dfrac{\pi}{2} - x\right) = \sin x$ et $\sin\left(\dfrac{\pi}{2} - x\right) = \cos x$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Déterminer la mesure principale de $\dfrac{25\pi}{6}$ et de $-\dfrac{19\pi}{4}$.  
**Corrigé :**  
- $\dfrac{25\pi}{6} = \dfrac{24\pi + \pi}{6} = 4\pi + \dfrac{\pi}{6} = 2 \times 2\pi + \dfrac{\pi}{6}$. Comme $\dfrac{\pi}{6} \in ]-\pi ; \pi]$, la mesure principale est $\dfrac{\pi}{6}$.  
- $-\dfrac{19\pi}{4} = -\dfrac{16\pi + 3\pi}{4} = -4\pi - \dfrac{3\pi}{4}$. Comme $-\dfrac{3\pi}{4} \in ]-\pi ; \pi]$, la mesure principale est $-\dfrac{3\pi}{4}$.

**Exercice 2 :** Simplifier $A = \cos(\pi - x) + \sin\left(\dfrac{\pi}{2} + x\right) + \sin(-x)$.  
**Corrigé :**  
$\cos(\pi - x) = -\cos x$ ; $\sin\left(\dfrac{\pi}{2} + x\right) = \cos x$ ; $\sin(-x) = -\sin x$.  
Donc $A = -\cos x + \cos x - \sin x = -\sin x$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La conversion de $120^{\circ}$ en radians est :  
A. $\dfrac{\pi}{3}$  
B. $\dfrac{2\pi}{3}$  
C. $\dfrac{3\pi}{4}$  
D. $\dfrac{5\pi}{6}$  
*Réponse correcte :* B — $\dfrac{120}{180}\pi = \dfrac{2\pi}{3}$.

**Question 2 :** La mesure principale de $\dfrac{13\pi}{3}$ est :  
A. $\dfrac{\pi}{3}$  
B. $\dfrac{4\pi}{3}$  
C. $-\dfrac{\pi}{3}$  
D. $\dfrac{2\pi}{3}$  
*Réponse correcte :* A — $\dfrac{13\pi}{3} = 4\pi + \dfrac{\pi}{3}$.

**Question 3 :** Que vaut $\cos\left(\dfrac{5\pi}{6}\right)$ ?  
A. $\dfrac{\sqrt{3}}{2}$  
B. $-\dfrac{\sqrt{3}}{2}$  
C. $-\dfrac{1}{2}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — $\cos\left(\pi - \dfrac{\pi}{6}\right) = -\cos\left(\dfrac{\pi}{6}\right) = -\dfrac{\sqrt{3}}{2}$.

**Question 4 :** Que vaut $\sin\left(-\dfrac{\pi}{4}\right)$ ?  
A. $\dfrac{\sqrt{2}}{2}$  
B. $-\dfrac{\sqrt{2}}{2}$  
C. $\dfrac{1}{2}$  
D. $-\dfrac{1}{2}$  
*Réponse correcte :* B — $\sin(-x) = -\sin x$.

**Question 5 :** Si $(\vec{u}, \vec{v}) = \dfrac{\pi}{4} \pmod{2\pi}$ et $(\vec{v}, \vec{w}) = \dfrac{\pi}{3} \pmod{2\pi}$, alors $(\vec{u}, \vec{w})$ vaut :  
A. $\dfrac{\pi}{12}$  
B. $\dfrac{7\pi}{12}$  
C. $-\dfrac{\pi}{12}$  
D. $\dfrac{2\pi}{7}$  
*Réponse correcte :* B — Relation de Chasles : $\dfrac{\pi}{4} + \dfrac{\pi}{3} = \dfrac{7\pi}{12}$.

**Question 6 :** $\cos\left(\dfrac{\pi}{2} - x\right)$ est égal à :  
A. $-\sin x$  
B. $\sin x$  
C. $-\cos x$  
D. $\cos x$  
*Réponse correcte :* B — Angles complémentaires.

**Question 7 :** Si $\cos x = \dfrac{3}{5}$ et $x \in \left[0 ; \dfrac{\pi}{2}\right]$, alors $\sin x$ vaut :  
A. $\dfrac{2}{5}$  
B. $\dfrac{4}{5}$  
C. $-\dfrac{4}{5}$  
D. $\dfrac{16}{25}$  
*Réponse correcte :* B — $\sin^{2} x = 1 - \dfrac{9}{25} = \dfrac{16}{25}$ et $\sin x \ge 0$ sur $\left[0 ; \dfrac{\pi}{2}\right]$.

**Question 8 :** Deux vecteurs $\vec{u}$ et $\vec{v}$ sont orthogonaux si et seulement si $(\vec{u}, \vec{v})$ vaut modulo $2\pi$ :  
A. $0$ ou $\pi$  
B. $\dfrac{\pi}{2}$ ou $-\dfrac{\pi}{2}$  
C. $\dfrac{\pi}{4}$  
D. $\pi$  
*Réponse correcte :* B — Un angle droit orienté vaut $+\dfrac{\pi}{2}$ ou $-\dfrac{\pi}{2}$.
