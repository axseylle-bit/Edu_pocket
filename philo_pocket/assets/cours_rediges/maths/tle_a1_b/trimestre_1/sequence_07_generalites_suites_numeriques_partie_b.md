# SÉQUENCE 7 : GÉNÉRALITÉS SUR LES SUITES NUMÉRIQUES (PARTIE B)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 (Semaine 9 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Définir une suite majorée, minorée et bornée**.
2. **Démontrer une propriété par récurrence** (initialisation, hérédité, conclusion) pour majorer, minorer ou étudier le sens de variation d'une suite récurrente.
3. **Connaître la notion de convergence** d'une suite (suite convergente vers $\ell \in \mathbb{R}$, suite divergente) et le théorème de convergence monotone.

---

## I. Activité préparatoire
On considère la suite $(u_n)$ définie par $u_0 = 1$ et $u_{n+1} = \dfrac{1}{2}u_n + 2$.
1. Calculer $u_1$, $u_2$, $u_3$.
2. Vérifier que ces premiers termes restent inférieurs à $4$. Vers quelle valeur semble tendre $u_n$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Suites majorées, minorées, bornées
Soit $(u_n)$ une suite définie sur $\mathbb{N}$ :
- $(u_n)$ est **majorée** s'il existe un réel $M$ tel que pour tout $n \in \mathbb{N}$, $u_n \le M$.
- $(u_n)$ est **minorée** s'il existe un réel $m$ tel que pour tout $n \in \mathbb{N}$, $u_n \ge m$.
- $(u_n)$ est **bornée** si elle est à la fois majorée et minorée ($m \le u_n \le M$).

### B. Raisonnement par récurrence
Pour démontrer qu'une propriété $P(n)$ est vraie pour tout entier $n \ge n_0$ :
1. **Initialisation :** Vérifier que $P(n_0)$ est vraie.
2. **Hérédité :** Supposer que $P(k)$ est vraie pour un entier fixé $k \ge n_0$ (*hypothèse de récurrence*), et démontrer que $P(k + 1)$ est alors vraie.
3. **Conclusion :** Par le principe de récurrence, $P(n)$ est vraie pour tout $n \ge n_0$.

### C. Convergence et théorème de convergence monotone
- Une suite $(u_n)$ est **convergente** vers un réel $\ell$ si $\lim\limits_{n \to +\infty} u_n = \ell$. Sinon (limite infinie ou absence de limite), elle est **divergente**.
- **Théorème de convergence monotone :**
  - Toute suite **croissante et majorée** converge vers une limite finie $\ell$.
  - Toute suite **décroissante et minorée** converge vers une limite finie $\ell$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Récurrence et convergence
Soit $(u_n)$ définie par $u_0 = 1$ et $u_{n+1} = \dfrac{1}{2}u_n + 2$.
1. Démontrer par récurrence que pour tout $n \in \mathbb{N}$, $u_n < 4$.
2. Montrer que $(u_n)$ est croissante et en déduire qu'elle converge.

**Corrigé :**
1. Soit $P(n)$ : « $u_n < 4$ ».
   - *Initialisation :* $u_0 = 1 < 4$, donc $P(0)$ est vraie.
   - *Hérédité :* Supposons $u_k < 4$ pour un rang $k \in \mathbb{N}$. Alors $\dfrac{1}{2}u_k < 2$, donc $\dfrac{1}{2}u_k + 2 < 4$, soit $u_{k+1} < 4$. $P(k+1)$ est vraie.
   - *Conclusion :* Pour tout $n \in \mathbb{N}$, $u_n < 4$.
2. $u_{n+1} - u_n = \dfrac{1}{2}u_n + 2 - u_n = 2 - \dfrac{1}{2}u_n = \dfrac{1}{2}(4 - u_n) > 0$ car $u_n < 4$. Donc $(u_n)$ est strictement croissante. Comme elle est croissante et majorée par $4$, elle **converge** vers un réel $\ell$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Toute suite décroissante et minorée par $0$ est :  
A. Divergente  
B. Convergente vers $0$ nécessairement  
C. Convergente vers une limite $\ell \ge 0$  
D. Constante  
*Réponse correcte :* C — *Explication :* Par le théorème de convergence monotone, elle converge vers une limite $\ell \ge 0$ (pas forcément $0$).

**Question 2 :** La suite $u_n = \dfrac{n}{n + 1}$ ($n \in \mathbb{N}$) est bornée entre :  
A. $0$ et $1$  
B. $1$ et $2$  
C. $-1$ et $0$  
D. Elle n'est pas bornée  
*Réponse correcte :* A — *Explication :* Pour tout $n \ge 0$, $0 \le \dfrac{n}{n + 1} < 1$.
