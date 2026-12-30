# SÉQUENCE 9 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE B : P-LISTES, ARRANGEMENTS, COMBINAISONS, BINÔME)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 9 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Dénombrer les $p$-listes, arrangements et permutations** (situations avec ordre).
2. **Dénombrer les combinaisons** $\binom{n}{p}$ (situations sans ordre).
3. **Utiliser le triangle de Pascal** et la **formule du binôme de Newton**.

---

## I. Activité préparatoire
On choisit $3$ élèves parmi $5$ candidats $\{A, B, C, D, E\}$.
1. Combien de bureaux différents (Président, Secrétaire, Trésorier) peut-on former ?
2. Combien de délégations simples de $3$ élèves (sans rôle distinct) peut-on former ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Listes ordonnées et combinaisons ($p$ éléments parmi $n$)
- **$p$-liste (avec ordre, avec répétition) :** $n^{p}$.
- **Arrangement (avec ordre, sans répétition) :** $A_n^{p} = \dfrac{n!}{(n - p)!} = n(n - 1)\cdots(n - p + 1)$.
- **Permutation ($n$ éléments parmi $n$) :** $A_n^{n} = n!$.
- **Combinaison (sans ordre, sans répétition) :**
  $$\binom{n}{p} = C_n^{p} = \dfrac{n!}{p!(n - p)!}$$

### 2. Triangle de Pascal et binôme de Newton
- **Symétrie :** $\binom{n}{p} = \binom{n}{n - p}$.
- **Relation de Pascal :** $\binom{n}{p} = \binom{n - 1}{p - 1} + \binom{n - 1}{p}$.
- **Binôme de Newton :** $(a + b)^{n} = \sum_{k=0}^{n} \binom{n}{k} a^{n - k} b^{k}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer $A_6^{3}$, $\binom{6}{3}$ et développer $(x + 1)^{3}$.  
**Corrigé :**  
$A_6^{3} = 6 \times 5 \times 4 = 120$.  
$\binom{6}{3} = \dfrac{120}{3!} = \dfrac{120}{6} = 20$.  
$(x + 1)^{3} = x^{3} + 3x^{2} + 3x + 1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $A_4^{2}$ ?  
A. $6$  
B. $12$  
C. $16$  
D. $8$  
*Réponse correcte :* B — $4 \times 3 = 12$.

**Question 2 :** Que vaut $\binom{5}{2}$ ?  
A. $20$  
B. $10$  
C. $25$  
D. $5$  
*Réponse correcte :* B — $\dfrac{5 \times 4}{2} = 10$.

**Question 3 :** Combien de mots de $3$ lettres (avec répétitions possibles) peut-on former avec $4$ lettres ?  
A. $12$  
B. $24$  
C. $64$  
D. $4$  
*Réponse correcte :* C — $4^{3} = 64$.

**Question 4 :** De combien de façons $4$ personnes peuvent-elles s'asseoir sur un banc à $4$ places ?  
A. $16$  
B. $24$  
C. $12$  
D. $4$  
*Réponse correcte :* B — $4! = 24$ permutations.

**Question 5 :** D'après la relation de Pascal, $\binom{4}{1} + \binom{4}{2}$ vaut :  
A. $\binom{5}{2}$  
B. $\binom{5}{1}$  
C. $\binom{4}{3}$  
D. $\binom{8}{3}$  
*Réponse correcte :* A — $4 + 6 = 10 = \binom{5}{2}$.

**Question 6 :** Par symétrie, $\binom{8}{6}$ est égal à :  
A. $\binom{8}{2}$  
B. $\binom{6}{2}$  
C. $\binom{8}{1}$  
D. $\binom{2}{8}$  
*Réponse correcte :* A — $\binom{8}{8 - 6} = \binom{8}{2}$.

**Question 7 :** Quel est le développement de $(a + b)^{2}$ ?  
A. $a^{2} + b^{2}$  
B. $a^{2} + 2ab + b^{2}$  
C. $a^{2} + ab + b^{2}$  
D. $2a + 2b$  
*Réponse correcte :* B — Coefficients $1, 2, 1$.

**Question 8 :** Pour choisir simultanément $3$ livres parmi $7$, on calcule :  
A. $7^{3}$  
B. $A_7^{3}$  
C. $\binom{7}{3}$  
D. $3!$  
*Réponse correcte :* C — Choix simultané sans ordre : combinaison.
