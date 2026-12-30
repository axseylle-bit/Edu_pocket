# TP 10 : MÉTHODE DU POINT FIXE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Ramener $g(x) = 0$ à un problème de point fixe $f(x) = x$** sur un intervalle stable $I$ ($f(I) \subset I$).
2. **Démontrer la convergence de $u_{n+1} = f(u_n)$** vers l'unique point fixe $\alpha$ grâce à l'IAF ($|f'(x)| \le k < 1$) et majorer l'erreur $|u_n - \alpha| \le k^n |u_0 - \alpha|$.

---

## I. Activité préparatoire
Pour résoudre $\ln(x) + x - 2 = 0$ sur $[1 ; 2]$, on pose $f(x) = 2 - \ln(x)$.
1. Montrer que $f([1 ; 2]) \subset [1 ; 2]$.
2. Calculer $\sup_{x \in [1{,}2 ; 2]} |f'(x)|$ et vérifier que $f$ est contractante sur $[1{,}2 ; 2]$.

---

## II. Savoir-faire essentiels (Point fixe contractant)

Si $f$ est dérivable sur $I = [a ; b]$ avec $f(I) \subset I$ et $\exists k \in [0 ; 1[$ tel que $\forall x \in I,\; |f'(x)| \le k$, alors :
- L'équation $f(x) = x$ admet une **unique solution $\alpha \in I$** (TVI sur $x \mapsto f(x) - x$).
- Pour tout $u_0 \in I$, la suite $u_{n+1} = f(u_n)$ reste dans $I$ et vérifie :
  $$|u_n - \alpha| \le k^n |u_0 - \alpha| \le \dfrac{k^n}{1 - k} |u_1 - u_0|$$
- Comme $k \in [0 ; 1[$, $\lim\limits_{n \to +\infty} u_n = \alpha$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Convergence et précision
Soit $f(x) = \dfrac{1}{3}\sin(x) + 1$ sur $I = \left[\dfrac{2}{3} ; \dfrac{4}{3}\right]$ et $u_0 = 1$, $u_{n+1} = f(u_n)$.
1. Montrer que $f(I) \subset I$ et $|f'(x)| \le \dfrac{1}{3}$ sur $I$.
2. En déduire que $(u_n)$ converge vers l'unique point fixe $\alpha \in I$ et trouver $n$ tel que $|u_n - \alpha| \le 10^{-4}$.

**Corrigé :**
1. Pour tout $x \in \mathbb{R}$, $-1 \le \sin(x) \le 1 \Rightarrow \dfrac{2}{3} \le f(x) \le \dfrac{4}{3}$, donc $f(I) \subset I$.
   $f'(x) = \dfrac{1}{3}\cos(x)$, d'où $|f'(x)| \le \dfrac{1}{3}$ sur $I$.
2. Par l'IAF, $|u_n - \alpha| \le \left(\dfrac{1}{3}\right)^{n}|u_0 - \alpha| \le \dfrac{2}{3}\left(\dfrac{1}{3}\right)^{n}$ (car la longueur de $I$ est $\dfrac{2}{3}$).
   Ainsi $\lim\limits_{n \to +\infty} u_n = \alpha$.
   On cherche $\dfrac{2}{3^{n+1}} \le 10^{-4} \Leftrightarrow 3^{n+1} \ge 20\,000$. Comme $3^{9} = 19\,683$ et $3^{10} = 59\,049$, il suffit de $n + 1 \ge 10$, soit **$n \ge 9$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $f(I) \subset I$ et $|f'(x)| \le \dfrac{1}{4}$ sur $I$, alors $|u_{n+1} - \alpha|$ est majoré par :  
A. $4|u_n - \alpha|$  
B. $\dfrac{1}{4}|u_n - \alpha|$  
C. $\dfrac{1}{4^n}$  
D. $|u_n - u_0|$  
*Réponse correcte :* B — *Explication :* Application directe de l'IAF entre $u_n$ et $\alpha$.

**Question 2 :** La vitesse de convergence d'un point fixe contractant de constante $k$ est :  
A. Linéaire (géométrique de raison $k$)  
B. Logarithmique  
C. Nulle  
D. Quadratique toujours  
*Réponse correcte :* A — *Explication :* L'erreur décroît au moins comme $k^n$.
