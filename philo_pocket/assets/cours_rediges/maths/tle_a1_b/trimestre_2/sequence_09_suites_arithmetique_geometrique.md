# SÉQUENCE 9 : SUITES ARITHMÉTIQUES ET GÉOMÉTRIQUES

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Identifier et caractériser une suite arithmétique** ($u_{n+1} = u_n + r$) et une **suite géométrique** ($v_{n+1} = q \cdot v_n$).
2. **Exprimer le terme général** ($u_n$ ou $v_n$) en fonction de $n$ et calculer la **somme des premiers termes** ou de termes consécutifs.
3. **Étudier la convergence** d'une suite géométrique selon la valeur de sa raison $q$, et utiliser une suite auxiliaire arithmético-géométrique.

---

## I. Activité préparatoire
Une épargne de $200\,000\text{ FCFA}$ placée à **Libreville** rapporte $5\,\%$ d'intérêts composés par an ($C_0 = 200\,000$, $C_{n+1} = 1{,}05\,C_n$).
1. Quelle est la nature de la suite $(C_n)$ ? Préciser sa raison.
2. Calculer le capital disponible au bout de $4$ ans.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Suites arithmétiques
Une suite $(u_n)$ est **arithmétique** de raison $r \in \mathbb{R}$ si, pour tout $n$, $u_{n+1} = u_n + r$.
- **Terme général :** $u_n = u_0 + n r$ (et plus généralement $u_n = u_p + (n - p) r$).
- **Sens de variation :** croissante si $r > 0$, décroissante si $r < 0$, constante si $r = 0$.
- **Somme de termes consécutifs :**
  $$S = \text{Nombre de termes} \times \dfrac{\text{Premier terme} + \text{Dernier terme}}{2}$$
  En particulier : $1 + 2 + \dots + n = \dfrac{n(n + 1)}{2}$.

### B. Suites géométriques
Une suite $(v_n)$ est **géométrique** de raison $q \in \mathbb{R}$ si, pour tout $n$, $v_{n+1} = q \cdot v_n$.
- **Terme général :** $v_n = v_0 \cdot q^n$ (et plus généralement $v_n = v_p \cdot q^{n-p}$).
- **Somme de termes consécutifs ($q \neq 1$) :**
  $$S = \text{Premier terme} \times \dfrac{1 - q^{\text{Nombre de termes}}}{1 - q}$$
  En particulier : $1 + q + q^{2} + \dots + q^{n} = \dfrac{1 - q^{n+1}}{1 - q}$.
- **Limite de $q^n$ :**
  - Si $q > 1$ : $\lim\limits_{n \to +\infty} q^n = +\infty$ (divergente).
  - Si $-1 < q < 1$ : $\lim\limits_{n \to +\infty} q^n = 0$ (convergente vers $0$).
  - Si $q = 1$ : $q^n = 1$ (converge vers $1$). Si $q \le -1$ : pas de limite (divergente).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Suite arithmético-géométrique
On considère la suite $(u_n)$ définie par $u_0 = 5$ et $u_{n+1} = 0{,}6\,u_n + 8$. On pose $v_n = u_n - 20$.
1. Montrer que $(v_n)$ est une suite géométrique dont on précisera la raison et le premier terme $v_0$.
2. Exprimer $v_n$, puis $u_n$ en fonction de $n$, et déterminer $\lim\limits_{n \to +\infty} u_n$.

**Corrigé :**
1. $v_0 = u_0 - 20 = 5 - 20 = -15$.
   Pour tout $n \in \mathbb{N}$ :
   $$v_{n+1} = u_{n+1} - 20 = 0{,}6\,u_n + 8 - 20 = 0{,}6\,u_n - 12 = 0{,}6(u_n - 20) = 0{,}6\,v_n$$
   Donc $(v_n)$ est géométrique de raison $q = 0{,}6$ et de premier terme $v_0 = -15$.
2. $v_n = -15 \times 0{,}6^n$, d'où $u_n = 20 - 15 \times 0{,}6^n$.
   Comme $-1 < 0{,}6 < 1$, $\lim\limits_{n \to +\infty} 0{,}6^n = 0$, donc $\lim\limits_{n \to +\infty} u_n = 20$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour une suite arithmétique telle que $u_3 = 10$ et $u_7 = 22$, la raison $r$ vaut :  
A. $2$  
B. $3$  
C. $4$  
D. $12$  
*Réponse correcte :* B — *Explication :* $u_7 - u_3 = 4r \Rightarrow 12 = 4r \Rightarrow r = 3$.

**Question 2 :** La suite géométrique $v_n = 5 \times (-0{,}8)^n$ converge vers :  
A. $-\infty$  
B. $5$  
C. $0$  
D. Elle diverge  
*Réponse correcte :* C — *Explication :* Comme $-1 < -0{,}8 < 1$, $\lim\limits_{n \to +\infty} (-0{,}8)^n = 0$.
