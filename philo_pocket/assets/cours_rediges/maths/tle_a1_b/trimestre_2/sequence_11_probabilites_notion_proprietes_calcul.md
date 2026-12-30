# SÉQUENCE 11 : PROBABILITÉS (NOTION, PROPRIÉTÉS, CALCUL)

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 4 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A1 & B doit être capable de :
1. **Définir une loi de probabilité** sur un univers fini $\Omega$ (cas non équiprobable et cas équiprobable).
2. **Appliquer les propriétés fondamentales** : $0 \le P(A) \le 1$, $P(\overline{A}) = 1 - P(A)$, $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
3. **Calculer des probabilités** en combinant dénombrement (arrangements, permutations, $p$-listes) et équiprobabilité.

---

## I. Activité préparatoire
Un dé pipé à $6$ faces est tel que les faces $1$, $2$, $3$, $4$, $5$ ont chacune la même probabilité $p$, et la face $6$ a une probabilité double ($2p$).
1. Sachant que la somme des probabilités des issues vaut $1$, déterminer $p$.
2. En déduire la probabilité d'obtenir un nombre pair.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Loi de probabilité sur un univers fini
Soit $\Omega = \{\omega_1 ; \omega_2 ; \dots ; \omega_n\}$ un univers fini. Définir une **loi de probabilité** $P$ sur $\Omega$, c'est associer à chaque issue $\omega_i$ un réel $p_i = P(\{\omega_i\})$ tel que :
$$0 \le p_i \le 1 \qquad \text{et} \qquad \sum_{i=1}^{n} p_i = p_1 + p_2 + \dots + p_n = 1$$
La probabilité d'un événement $A$ est la somme des probabilités des issues qui le composent.

### B. Propriétés de calcul des probabilités
Pour tous événements $A$ et $B$ de $\Omega$ :
- $P(\varnothing) = 0$ et $P(\Omega) = 1$ ;
- $0 \le P(A) \le 1$ ;
- **Événement contraire :** $P(\overline{A}) = 1 - P(A)$ ;
- **Réunion :** $P(A \cup B) = P(A) + P(B) - P(A \cap B)$. Si $A$ et $B$ sont **incompatibles** ($A \cap B = \varnothing$), alors $P(A \cup B) = P(A) + P(B)$.

### C. Cas d'équiprobabilité
Si toutes les issues ont la même probabilité $\dfrac{1}{\text{card}(\Omega)}$, alors pour tout événement $A$ :
$$P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Réunion et événement contraire
Dans un lycée de **Port-Gentil**, une enquête montre que $60\,\%$ des élèves pratiquent le sport ($S$), $45\,\%$ pratiquent la musique ($M$) et $25\,\%$ pratiquent les deux. On choisit un élève au hasard.
1. Calculer $P(S \cup M)$, probabilité que l'élève pratique au moins l'une des deux activités.
2. En déduire la probabilité qu'il ne pratique ni sport ni musique.

**Corrigé :**
On donne $P(S) = 0{,}60$, $P(M) = 0{,}45$ et $P(S \cap M) = 0{,}25$.
1. $P(S \cup M) = P(S) + P(M) - P(S \cap M) = 0{,}60 + 0{,}45 - 0{,}25 = 0{,}80$.
2. L'événement « ni sport ni musique » est $\overline{S \cup M}$, donc :
   $$P(\overline{S \cup M}) = 1 - P(S \cup M) = 1 - 0{,}80 = 0{,}20$$

### Exercice 2 : Tirages successifs sans remise
Une urne contient $4$ boules rouges et $3$ boules vertes. On tire successivement et sans remise $2$ boules. Quelle est la probabilité d'obtenir $2$ boules de couleurs différentes ?

**Corrigé :**
Nombre de cas possibles : $A_7^2 = 7 \times 6 = 42$.
Cas favorables (Rouge puis Verte, ou Verte puis Rouge) : $4 \times 3 + 3 \times 4 = 24$.
Donc $P = \dfrac{24}{42} = \dfrac{4}{7}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}4$, $P(B) = 0{,}5$ et $A \cap B = \varnothing$, alors $P(A \cup B)$ vaut :  
A. $0{,}2$  
B. $0{,}9$  
C. $0{,}1$  
D. $1$  
*Réponse correcte :* B — *Explication :* Événements incompatibles : $P(A \cup B) = 0{,}4 + 0{,}5 = 0{,}9$.

**Question 2 :** Si $P(\overline{A}) = 0{,}35$, alors $P(A)$ vaut :  
A. $0{,}35$  
B. $0{,}65$  
C. $0{,}75$  
D. $1{,}35$  
*Réponse correcte :* B — *Explication :* $P(A) = 1 - 0{,}35 = 0{,}65$.
