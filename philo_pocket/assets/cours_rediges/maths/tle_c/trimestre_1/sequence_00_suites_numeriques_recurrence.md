# SÉQUENCE 0 : SUITES NUMÉRIQUES ET RÉCURRENCE

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 1 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser les modes de génération**, le sens de variation, la minoration/majoration et la représentation graphique d'une suite.
2. **Manipuler les notations $\sum_{k=0}^{n} u_k$ et $\prod_{k=1}^{n} u_k$** ainsi que les sommes télescopiques et les suites arithmétiques et géométriques.
3. **Rédiger rigoureusement une démonstration par récurrence** (simple, double ou forte).

---

## I. Activité préparatoire
Calculer $P_n = \prod_{k=1}^{n} \left(1 + \dfrac{1}{k}\right)$ pour $n = 1, 2, 3, 4$, conjecturer une formule simple en fonction de $n$, puis la démontrer par récurrence.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Notations $\sum$ et $\prod$, suites arithmétiques et géométriques
- **Somme et produit :** $\sum_{k=p}^{n} u_k = u_p + \dots + u_n$ ; $\prod_{k=p}^{n} u_k = u_p \times \dots \times u_n$ (en particulier $n! = \prod_{k=1}^{n} k$).
- **Télescopage :** $\sum_{k=p}^{n} (u_{k+1} - u_k) = u_{n+1} - u_p$, et $\prod_{k=p}^{n} \dfrac{v_{k+1}}{v_k} = \dfrac{v_{n+1}}{v_p}$.
- **Suites arithmétiques ($u_{n+1} = u_n + r$) :** $u_n = u_p + (n - p)r$, $\sum_{k=p}^{n} u_k = (n - p + 1)\dfrac{u_p + u_n}{2}$.
- **Suites géométriques ($v_{n+1} = q v_n$) :** $v_n = v_p q^{n-p}$, $\sum_{k=p}^{n} v_k = v_p \dfrac{1 - q^{n-p+1}}{1 - q}$ ($q \neq 1$).

### B. Principe de récurrence
Pour démontrer $\forall n \ge n_0,\; P(n)$ :
1. **Initialisation :** vérifier $P(n_0)$ (ou $P(n_0)$ et $P(n_0 + 1)$ pour une récurrence à deux pas).
2. **Hérédité :** montrer que si $P(k)$ est vraie pour un entier $k \ge n_0$ (ou pour tous $n_0 \le j \le k$ en récurrence forte), alors $P(k + 1)$ est vraie.
3. **Conclusion.**

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Somme, produit et récurrence
1. Simplifier $S_n = \sum_{k=1}^{n} \dfrac{1}{k(k + 1)}$ en remarquant que $\dfrac{1}{k(k + 1)} = \dfrac{1}{k} - \dfrac{1}{k + 1}$.
2. Démontrer par récurrence que pour tout $n \ge 4$, $2^{n} \ge n^{2}$.

**Corrigé :**
1. Par télescopage :
   $$S_n = \sum_{k=1}^{n} \left(\dfrac{1}{k} - \dfrac{1}{k + 1}\right) = 1 - \dfrac{1}{n + 1} = \dfrac{n}{n + 1}$$
2. *Initialisation ($n = 4$) :* $2^{4} = 16 \ge 4^{2} = 16$.
   *Hérédité :* Supposons $2^{k} \ge k^{2}$ pour un $k \ge 4$. Alors $2^{k+1} = 2 \cdot 2^{k} \ge 2k^{2}$.
   Or $2k^{2} - (k + 1)^{2} = k^{2} - 2k - 1 = (k - 1)^{2} - 2 \ge 3^{2} - 2 = 7 > 0$ pour $k \ge 4$, donc $2k^{2} \ge (k + 1)^{2}$, soit $2^{k+1} \ge (k + 1)^{2}$.
   *Conclusion :* Pour tout $n \ge 4$, $2^{n} \ge n^{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\prod_{k=2}^{5} \dfrac{k}{k - 1}$ ?  
A. $4$  
B. $5$  
C. $\dfrac{5}{2}$  
D. $120$  
*Réponse correcte :* B — *Explication :* Produit télescopique : $\dfrac{2}{1} \times \dfrac{3}{2} \times \dfrac{4}{3} \times \dfrac{5}{4} = 5$.

**Question 2 :** La somme $\sum_{k=1}^{n} (2k - 1)$ des $n$ premiers impairs vaut :  
A. $n(n + 1)$  
B. $n^{2}$  
C. $2n^{2}$  
D. $n^{2} + 1$  
*Réponse correcte :* B — *Explication :* Suite arithmétique de $n$ termes : $n \times \dfrac{1 + (2n - 1)}{2} = n^{2}$.
