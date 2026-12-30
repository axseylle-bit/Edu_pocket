# SÉQUENCE 43 : TRIGONOMÉTRIE (ÉQUATIONS ET INÉQUATIONS TRIGONOMÉTRIQUES)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Résoudre les équations fondamentales** $\cos x = \cos a$, $\sin x = \sin a$ et $\tan x = \tan a$ dans $\mathbb{R}$ et sur un intervalle donné.
2. **Résoudre des équations de la forme $a\cos x + b\sin x = c$** en les ramenant à $\cos(x - \varphi) = \dfrac{c}{R}$.
3. **Résoudre des inéquations trigonométriques** simples à l'aide du cercle trigonométrique.

---

## I. Activité préparatoire
Sur le cercle trigonométrique, placer le point correspondant à l'angle $\dfrac{\pi}{3}$.
1. Quels sont tous les réels $x \in [0 ; 2\pi[$ ayant le même cosinus que $\dfrac{\pi}{3}$ ?
2. Quels sont tous les réels $x \in [0 ; 2\pi[$ ayant le même sinus que $\dfrac{\pi}{3}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Équations trigonométriques de référence
Pour $x, a \in \mathbb{R}$ et $k \in \mathbb{Z}$ :
- **Cosinus :** $\cos x = \cos a \iff x = a + 2k\pi \quad \text{ou} \quad x = -a + 2k\pi$
- **Sinus :** $\sin x = \sin a \iff x = a + 2k\pi \quad \text{ou} \quad x = \pi - a + 2k\pi$
- **Tangente** (pour $x, a \neq \dfrac{\pi}{2} + k\pi$) : $\tan x = \tan a \iff x = a + k\pi$

### 2. Équation linéaire $a\cos x + b\sin x = c$
Avec $R = \sqrt{a^{2} + b^{2}} > 0$, on écrit :
$$a\cos x + b\sin x = c \iff \cos(x - \varphi) = \dfrac{c}{R}$$
- Si $|c| > R$ (c'est-à-dire $\left|\dfrac{c}{R}\right| > 1$), l'équation n'a **aucune solution**.
- Si $|c| \le R$, on pose $\cos\alpha = \dfrac{c}{R}$ et on résout $\cos(x - \varphi) = \cos\alpha$.

### 3. Inéquations trigonométriques
On représente les bornes sur le cercle trigonométrique, on repère l'arc correspondant à la condition ($\cos x \ge m$ à droite de la droite verticale $x = m$, $\sin x \ge m$ au-dessus de la droite horizontale $y = m$), puis on lit les intervalles solutions dans le sens trigonométrique.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Résoudre dans $[0 ; 2\pi[$ l'équation $\cos(2x) = \dfrac{1}{2}$.  
**Corrigé :** $\cos(2x) = \cos\left(\dfrac{\pi}{3}\right) \iff 2x = \dfrac{\pi}{3} + 2k\pi$ ou $2x = -\dfrac{\pi}{3} + 2k\pi$, soit :
$x = \dfrac{\pi}{6} + k\pi$ ou $x = -\dfrac{\pi}{6} + k\pi$ ($k \in \mathbb{Z}$).  
Dans $[0 ; 2\pi[$ :
- Pour $k = 0$ : $\dfrac{\pi}{6}$ (et $-\dfrac{\pi}{6} \notin [0 ; 2\pi[$).
- Pour $k = 1$ : $\dfrac{7\pi}{6}$ et $\dfrac{5\pi}{6}$.
- Pour $k = 2$ : $\dfrac{11\pi}{6}$.  
Donc $S = \left\{\dfrac{\pi}{6} ; \dfrac{5\pi}{6} ; \dfrac{7\pi}{6} ; \dfrac{11\pi}{6}\right\}$.

**Exercice 2 :** Résoudre sur $[0 ; 2\pi[$ l'inéquation $\sin x \ge \dfrac{\sqrt{2}}{2}$.  
**Corrigé :** Sur le cercle trigonométrique, $\sin x = \dfrac{\sqrt{2}}{2}$ en $\dfrac{\pi}{4}$ et $\dfrac{3\pi}{4}$. L'arc supérieur correspond à $S = \left[\dfrac{\pi}{4} ; \dfrac{3\pi}{4}\right]$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans $\mathbb{R}$, $\cos x = \cos a$ équivaut à ($k \in \mathbb{Z}$) :  
A. $x = a + 2k\pi$ ou $x = \pi - a + 2k\pi$  
B. $x = a + 2k\pi$ ou $x = -a + 2k\pi$  
C. $x = a + k\pi$  
D. $x = a + 2k\pi$ uniquement  
*Réponse correcte :* B — Deux angles opposés ont le même cosinus.

**Question 2 :** Dans $\mathbb{R}$, $\sin x = \sin a$ équivaut à ($k \in \mathbb{Z}$) :  
A. $x = a + 2k\pi$ ou $x = \pi - a + 2k\pi$  
B. $x = a + 2k\pi$ ou $x = -a + 2k\pi$  
C. $x = a + k\pi$  
D. $x = \pi + a + 2k\pi$  
*Réponse correcte :* A — Deux angles supplémentaires ont le même sinus.

**Question 3 :** Combien de solutions possède $\sin x = \dfrac{1}{2}$ dans $[0 ; 2\pi[$ ?  
A. $1$  
B. $2$  
C. $3$  
D. $4$  
*Réponse correcte :* B — $\dfrac{\pi}{6}$ et $\dfrac{5\pi}{6}$.

**Question 4 :** L'équation $\cos x + \sin x = 2$ possède dans $\mathbb{R}$ :  
A. Une infinité de solutions  
B. $2$ solutions  
C. Aucune solution  
D. $1$ solution  
*Réponse correcte :* C — $R = \sqrt{1^{2} + 1^{2}} = \sqrt{2} < 2$, donc $\cos\left(x - \dfrac{\pi}{4}\right) = \dfrac{2}{\sqrt{2}} = \sqrt{2} > 1$, impossible.

**Question 5 :** Dans $[-\pi ; \pi]$, les solutions de $\cos x \le 0$ sont :  
A. $\left[-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right]$  
B. $\left[-\pi ; -\dfrac{\pi}{2}\right] \cup \left[\dfrac{\pi}{2} ; \pi\right]$  
C. $[0 ; \pi]$  
D. $[-\pi ; 0]$  
*Réponse correcte :* B — Le cosinus est négatif dans les cadrans de gauche (II et III).

**Question 6 :** L'équation $\tan x = \sqrt{3}$ dans $\mathbb{R}$ a pour solutions ($k \in \mathbb{Z}$) :  
A. $\dfrac{\pi}{3} + 2k\pi$  
B. $\dfrac{\pi}{3} + k\pi$  
C. $\dfrac{\pi}{6} + k\pi$  
D. $\pm\dfrac{\pi}{3} + 2k\pi$  
*Réponse correcte :* B — La fonction tangente est $\pi$-périodique.

**Question 7 :** Sur $[0 ; 2\pi[$, l'équation $\sin(2x) = 0$ admet combien de solutions ?  
A. $2$  
B. $3$  
C. $4$  
D. $1$  
*Réponse correcte :* C — $0, \dfrac{\pi}{2}, \pi, \dfrac{3\pi}{2}$.

**Question 8 :** L'équation $2\cos^{2} x - \cos x - 1 = 0$ se résout en posant :  
A. $X = \sin x$  
B. $X = \cos x$ ($-1 \le X \le 1$)  
C. $X = x^{2}$  
D. $X = \tan x$  
*Réponse correcte :* B — On obtient $2X^{2} - X - 1 = 0$ ($X = 1$ ou $X = -\dfrac{1}{2}$).
