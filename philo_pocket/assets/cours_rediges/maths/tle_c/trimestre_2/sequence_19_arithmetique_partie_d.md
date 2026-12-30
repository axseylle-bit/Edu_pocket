# SÉQUENCE 19 : ARITHMÉTIQUE (PARTIE D : NOMBRES PREMIERS ET DÉCOMPOSITION)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition et les propriétés des nombres premiers** (infinité des nombres premiers, test de primalité jusqu'à $\sqrt{n}$).
2. **Appliquer le théorème fondamental de l'arithmétique** (existence et unicité de la décomposition en facteurs premiers dans $\mathbb{N}^{*}$).
3. **Déterminer le nombre et la somme des diviseurs** d'un entier à partir de sa décomposition.

---

## I. Activité préparatoire
1. Décomposer $360$ en produit de facteurs premiers.
2. En déduire le nombre exact de diviseurs positifs de $360$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Nombres premiers
- Un entier $p \ge 2$ est **premier** s'il admet exactement deux diviseurs positifs : $1$ et $p$.
- **Test de primalité :** Si $n \ge 2$ n'est pas premier, il admet au moins un diviseur premier $p \le \sqrt{n}$.
- **Infinité :** L'ensemble des nombres premiers est infini (démonstration d'Euclide).
- **Lemme d'Euclide :** Si un nombre premier $p$ divise un produit $ab$, alors $p \mid a$ ou $p \mid b$.

### B. Décomposition en facteurs premiers
**Théorème fondamental :** Tout entier naturel $n \ge 2$ s'écrit de manière **unique** (à l'ordre des facteurs près) sous la forme :
$$n = p_1^{\alpha_1} \, p_2^{\alpha_2} \cdots p_k^{\alpha_k}$$
où $p_1 < p_2 < \dots < p_k$ sont des nombres premiers et $\alpha_i \in \mathbb{N}^{*}$.
- **Diviseurs :** $d \mid n \Longleftrightarrow d = p_1^{\beta_1} \cdots p_k^{\beta_k}$ avec $0 \le \beta_i \le \alpha_i$.
- **Nombre de diviseurs positifs de $n$ :**
  $$N(n) = (\alpha_1 + 1)(\alpha_2 + 1)\cdots(\alpha_k + 1)$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Primalité et diviseurs
1. Tester si $197$ est un nombre premier.
2. Déterminer le plus petit entier naturel $n$ possédant exactement $6$ diviseurs positifs.

**Corrigé :**
1. $\sqrt{197} \approx 14{,}03$. Les nombres premiers $\le 14$ sont $2, 3, 5, 7, 11, 13$. Aucun ne divise $197$ ($197 = 7 \times 28 + 1 = 11 \times 17 + 10 = 13 \times 15 + 2$). Donc **$197$ est premier**.
2. $N(n) = 6 = 6 \times 1$ ou $3 \times 2$ :
   - Forme $p^{5}$ : le plus petit est $2^{5} = 32$.
   - Forme $p_1^{2} p_2^{1}$ : le plus petit est $2^{2} \times 3^{1} = 12$.
   Donc le plus petit entier ayant $6$ diviseurs positifs est **$12$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Combien de diviseurs positifs possède $72 = 2^{3} \times 3^{2}$ ?  
A. $6$  
B. $12$  
C. $8$  
D. $24$  
*Réponse correcte :* B — *Explication :* $(3 + 1)(2 + 1) = 4 \times 3 = 12$.

**Question 2 :** L'entier $1$ est-il un nombre premier ?  
A. Oui  
B. Non, car il n'a qu'un seul diviseur positif  
C. Oui, s'il est dans $\mathbb{Z}$  
D. Cela dépend de la base  
*Réponse correcte :* B — *Explication :* Un nombre premier a exactement deux diviseurs positifs distincts.
