# SÉQUENCE 46 : FONCTIONS TRIGONOMÉTRIQUES (SINUS, COSINUS, TANGENTE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître les propriétés d'étude** (domaine, parité, périodicité, intervalle d'étude réduit) des fonctions $\sin$, $\cos$ et $\tan$.
2. **Dériver et étudier les variations** de $\sin$, $\cos$, $\tan$ et de fonctions trigonométriques simples.
3. **Connaître les limites usuelles** en $0$ ($\lim_{x \to 0} \dfrac{\sin x}{x} = 1$) et tracer les courbes représentatives.

---

## I. Activité préparatoire
On considère $f(x) = \cos x$ sur $\mathbb{R}$.
1. Justifier pourquoi il suffit d'étudier $f$ sur $[0 ; \pi]$ pour connaître toute sa courbe sur $\mathbb{R}$.
2. Calculer $f'(x)$ et dresser le tableau de variations de $f$ sur $[0 ; \pi]$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Étude des fonctions sinus et cosinus
- **Fonction $\cos$ :** Définie sur $\mathbb{R}$, **$2\pi$-périodique**, **paire** ($\cos(-x) = \cos x$). On réduit l'étude à $[0 ; \pi]$.  
  $(\cos x)' = -\sin x \le 0$ sur $[0 ; \pi]$, donc $\cos$ est décroissante de $1$ à $-1$ sur $[0 ; \pi]$.
- **Fonction $\sin$ :** Définie sur $\mathbb{R}$, **$2\pi$-périodique**, **impaire** ($\sin(-x) = -\sin x$). On réduit l'étude à $[0 ; \pi]$.  
  $(\sin x)' = \cos x$ : croissante sur $\left[0 ; \dfrac{\pi}{2}\right]$ de $0$ à $1$, décroissante sur $\left[\dfrac{\pi}{2} ; \pi\right]$ de $1$ à $0$.

### 2. Étude de la fonction tangente
- $\tan x = \dfrac{\sin x}{\cos x}$ est définie sur $D_{\tan} = \mathbb{R} \setminus \left\{\dfrac{\pi}{2} + k\pi,\; k \in \mathbb{Z}\right\}$.
- Elle est **$\pi$-périodique** et **impaire**. On réduit l'étude à $\left[0 ; \dfrac{\pi}{2}\right[$.
- **Dérivée :** $(\tan x)' = 1 + \tan^{2} x = \dfrac{1}{\cos^{2} x} > 0$ : elle est **strictement croissante** sur chaque intervalle de $D_{\tan}$, avec des asymptotes verticales en $\dfrac{\pi}{2} + k\pi$.

### 3. Limite fondamentale en $0$
$$\lim_{x \to 0} \dfrac{\sin x}{x} = 1 \quad ; \quad \lim_{x \to 0} \dfrac{\tan x}{x} = 1 \quad ; \quad \lim_{x \to 0} \dfrac{1 - \cos x}{x^{2}} = \dfrac{1}{2}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $\lim_{x \to 0} \dfrac{\sin(3x)}{2x}$.  
**Corrigé :** $\dfrac{\sin(3x)}{2x} = \dfrac{3}{2} \times \dfrac{\sin(3x)}{3x}$. En posant $X = 3x \to 0$, $\dfrac{\sin X}{X} \to 1$, donc la limite vaut $\dfrac{3}{2}$.

**Exercice 2 :** Étudier les variations de $f(x) = \cos(2x)$ sur $\left[0 ; \dfrac{\pi}{2}\right]$.  
**Corrigé :** $f'(x) = -2\sin(2x)$. Pour $x \in \left[0 ; \dfrac{\pi}{2}\right]$, $2x \in [0 ; \pi]$, donc $\sin(2x) \ge 0$ et $f'(x) \le 0$.  
$f$ est strictement décroissante sur $\left[0 ; \dfrac{\pi}{2}\right]$ de $f(0) = 1$ à $f\left(\dfrac{\pi}{2}\right) = -1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La fonction sinus est :  
A. Paire et $\pi$-périodique  
B. Impaire et $2\pi$-périodique  
C. Paire et $2\pi$-périodique  
D. Impaire et $\pi$-périodique  
*Réponse correcte :* B — $\sin(-x) = -\sin x$ et $\sin(x + 2\pi) = \sin x$.

**Question 2 :** La fonction tangente est :  
A. Définie sur $\mathbb{R}$  
B. $\pi$-périodique et impaire  
C. $2\pi$-périodique et paire  
D. Décroissante sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$  
*Réponse correcte :* B — $\tan(x + \pi) = \tan x$ et $\tan(-x) = -\tan x$.

**Question 3 :** La dérivée de $\tan x$ est :  
A. $\dfrac{1}{\sin^{2} x}$  
B. $1 + \tan^{2} x$  
C. $-\dfrac{1}{\cos^{2} x}$  
D. $\cot x$  
*Réponse correcte :* B — $(\tan x)' = \dfrac{1}{\cos^{2} x} = 1 + \tan^{2} x$.

**Question 4 :** $\lim_{x \to 0} \dfrac{\sin x}{x}$ vaut :  
A. $0$  
B. $+\infty$  
C. $1$  
D. $-1$  
*Réponse correcte :* C — C'est le nombre dérivé de $\sin x$ en $0$, soit $\cos(0) = 1$.

**Question 5 :** Sur $\left[0 ; \dfrac{\pi}{2}\right[$, la droite d'équation $x = \dfrac{\pi}{2}$ est pour la courbe de $\tan x$ :  
A. Une asymptote horizontale  
B. Une asymptote verticale  
C. Une tangente  
D. Un axe de symétrie  
*Réponse correcte :* B — $\lim_{x \to (\pi/2)^{-}} \tan x = +\infty$.

**Question 6 :** Quelle est la période de la fonction $f(x) = \sin(4x)$ ?  
A. $2\pi$  
B. $\pi$  
C. $\dfrac{\pi}{2}$  
D. $8\pi$  
*Réponse correcte :* C — $T = \dfrac{2\pi}{4} = \dfrac{\pi}{2}$.

**Question 7 :** $\lim_{x \to 0} \dfrac{\sin(5x)}{x}$ vaut :  
A. $1$  
B. $5$  
C. $\dfrac{1}{5}$  
D. $0$  
*Réponse correcte :* B — $5 \times \dfrac{\sin(5x)}{5x} \to 5 \times 1 = 5$.

**Question 8 :** La courbe de la fonction cosinus admet pour axe de symétrie :  
A. L'axe des abscisses $(Ox)$  
B. L'axe des ordonnées $(Oy)$  
C. La droite $y = x$  
D. Aucun axe  
*Réponse correcte :* B — Parce que la fonction cosinus est paire.
