# TP 9 : MÉTHODE DU POINT FIXE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 7 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Ramener la résolution d'une équation $g(x) = 0$ à une équation de point fixe $f(x) = x$**.
2. **Utiliser une suite récurrente $u_{n+1} = f(u_n)$** (stabilité d'un intervalle $I$, IAF $|u_{n+1} - \alpha| \le k|u_n - \alpha|$ avec $0 \le k < 1$) pour **prouver la convergence vers $\alpha$** et majorer l'erreur $|u_n - \alpha| \le k^n |u_0 - \alpha|$.

---

## I. Activité préparatoire
On cherche une solution de $e^{-x} = x$ sur $[0 ; 1]$. On pose $f(x) = e^{-x}$, $u_0 = 0{,}5$ et $u_{n+1} = f(u_n)$.
1. Calculer $u_1$, $u_2$ et $u_3$ à $10^{-3}$ près.
2. Vérifier que $f([0 ; 1]) \subset [0 ; 1]$ et que $|f'(x)| \le 1$ (en fait $\le e^{-0{,}3}$ sur un sous-intervalle stable).

---

## II. Savoir-faire essentiels (Théorème du point fixe contractant)

Soit $f$ dérivable sur un intervalle fermé $I = [a ; b]$ tel que :
1. **Stabilité :** $f(I) \subset I$ (si $u_0 \in I$, alors $u_n \in I$ pour tout $n \in \mathbb{N}$).
2. **Contraction :** Il existe $k \in [0 ; 1[$ tel que pour tout $x \in I$, $|f'(x)| \le k$.
3. **Point fixe unique :** L'équation $f(x) = x$ admet une unique solution $\alpha \in I$.

Alors, par l'**inégalité des accroissements finis** :
- $|u_{n+1} - \alpha| = |f(u_n) - f(\alpha)| \le k\,|u_n - \alpha|$ ;
- Par récurrence : **$|u_n - \alpha| \le k^{n}\,|u_0 - \alpha|$** ;
- Comme $0 \le k < 1$, $\lim\limits_{n \to +\infty} k^n = 0$, donc **$\lim\limits_{n \to +\infty} u_n = \alpha$**.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Convergence par point fixe et majoration d'erreur
Soit $f(x) = \dfrac{1}{2}\cos(x) + 1$ sur $I = [0 ; 2]$, et $(u_n)$ définie par $u_0 = 1$ et $u_{n+1} = f(u_n)$.
1. Montrer que $f(I) \subset I$ et que pour tout $x \in I$, $|f'(x)| \le \dfrac{1}{2}$.
2. En admettant que $f(\alpha) = \alpha$ admet une unique solution $\alpha \in I$, montrer que $|u_n - \alpha| \le \left(\dfrac{1}{2}\right)^{n}$ et en déduire $\lim\limits_{n \to +\infty} u_n$.

**Corrigé :**
1. Pour tout $x \in \mathbb{R}$, $-1 \le \cos(x) \le 1 \Rightarrow \dfrac{1}{2} \le f(x) \le \dfrac{3}{2}$, donc $f(x) \in \left[\dfrac{1}{2} ; \dfrac{3}{2}\right] \subset [0 ; 2]$.
   De plus, $f'(x) = -\dfrac{1}{2}\sin(x)$, donc $|f'(x)| = \dfrac{1}{2}|\sin(x)| \le \dfrac{1}{2}$ sur $I$.
2. Pour tout $n \in \mathbb{N}$, $u_n \in I$ et $\alpha \in I$. Par l'IAF :
   $$|u_{n+1} - \alpha| = |f(u_n) - f(\alpha)| \le \dfrac{1}{2}|u_n - \alpha|$$
   Par récurrence, $|u_n - \alpha| \le \left(\dfrac{1}{2}\right)^{n}|u_0 - \alpha|$. Comme $u_0 = 1 \in [0 ; 2]$ et $\alpha \in [0 ; 2]$, $|u_0 - \alpha| \le 1$ (en fait $\le 2$, ici $\alpha \in [0{,}5 ; 1{,}5]$ donc $|1 - \alpha| \le 0{,}5 \le 1$), d'où $|u_n - \alpha| \le \left(\dfrac{1}{2}\right)^{n}$.
   Comme $\lim\limits_{n \to +\infty} \left(\dfrac{1}{2}\right)^{n} = 0$, on conclut par comparaison que **$\lim\limits_{n \to +\infty} u_n = \alpha$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour assurer la convergence par la méthode du point fixe via l'IAF ($|f'(x)| \le k$), il faut que $k$ vérifie :  
A. $k > 1$  
B. $0 \le k < 1$  
C. $k = 1$  
D. $k < 0$  
*Réponse correcte :* B — *Explication :* Il faut $0 \le k < 1$ pour que $k^n \to 0$.

**Question 2 :** Si $|u_n - \alpha| \le (0{,}1)^{n}$, à partir de quel rang $n$ est-on certain que $u_n$ approche $\alpha$ à $10^{-4}$ près ?  
A. $n = 2$  
B. $n = 3$  
C. $n = 4$  
D. $n = 5$  
*Réponse correcte :* C — *Explication :* $(0{,}1)^{4} = 10^{-4}$.
