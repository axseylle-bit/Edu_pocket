# SÉQUENCE 19 : PROBABILITÉ (PARTIE C : CALCULS DES PROBABILITÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Calculer la probabilité d'un événement en situation d'équiprobabilité** : $P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$.
2. **Appliquer les formules de calcul** : $P(\overline{A}) = 1 - P(A)$ et $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
3. **Utiliser un tableau à double entrée ou un arbre** pour calculer des probabilités (y compris conditionnelles simples).

---

## I. Activité préparatoire
Dans une classe de $40$ élèves de Tle A2 à **Libreville**, $25$ aiment la musique ($M$), $20$ aiment la lecture ($L$) et $10$ aiment les deux. On choisit un élève au hasard.
1. Calculer $P(M)$, $P(L)$ et $P(M \cap L)$.
2. En déduire $P(M \cup L)$ et $P(\overline{M \cup L})$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Règles fondamentales de calcul
Pour tous événements $A$ et $B$ de $\Omega$ :
- $0 \le P(A) \le 1$, $P(\varnothing) = 0$, $P(\Omega) = 1$.
- **Événement contraire :** $P(\overline{A}) = 1 - P(A)$.
- **Réunion :** $P(A \cup B) = P(A) + P(B) - P(A \cap B)$ (et si $A \cap B = \varnothing$, $P(A \cup B) = P(A) + P(B)$).

### B. Équiprobabilité et dénombrement
Lorsque toutes les issues ont la même probabilité :
$$P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)} = \dfrac{\text{Nombre de cas favorables}}{\text{Nombre de cas possibles}}$$
On utilise les $p$-listes ($n^p$), les arrangements ($A_n^p$) ou les combinaisons ($\dbinom{n}{p}$) pour calculer $\text{card}(\Omega)$ et $\text{card}(A)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Tableau à double entrée
Un lycée de **Franceville** compte $100$ élèves de Terminale littéraire répartis selon la série (A1 ou A2) et le choix de langue (Espagnol ou Allemand) :

| | Espagnol ($E$) | Allemand ($A$) | Total |
| :--- | :--- | :--- | :--- |
| **Tle A1** | $25$ | $15$ | $40$ |
| **Tle A2** | $40$ | $20$ | $60$ |
| **Total** | $65$ | $35$ | $100$ |

On choisit un élève au hasard. Calculer :
1. La probabilité que l'élève soit en Tle A2.
2. La probabilité qu'il soit en Tle A2 **et** fasse de l'Allemand.
3. La probabilité qu'il soit en Tle A2 **ou** fasse de l'Allemand.

**Corrigé :**
1. $P(\text{A2}) = \dfrac{60}{100} = 0{,}60$.
2. $P(\text{A2} \cap A) = \dfrac{20}{100} = 0{,}20$.
3. $P(\text{A2} \cup A) = P(\text{A2}) + P(A) - P(\text{A2} \cap A) = 0{,}60 + 0{,}35 - 0{,}20 = 0{,}75$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}3$, $P(B) = 0{,}5$ et $P(A \cap B) = 0{,}1$, alors $P(A \cup B)$ vaut :  
A. $0{,}8$  
B. $0{,}7$  
C. $0{,}9$  
D. $0{,}15$  
*Réponse correcte :* B — *Explication :* $0{,}3 + 0{,}5 - 0{,}1 = 0{,}7$.

**Question 2 :** On tire $1$ carte au hasard d'un jeu de $32$ cartes ($4$ as). La probabilité de **ne pas** tirer un as vaut :  
A. $\dfrac{1}{8}$  
B. $\dfrac{7}{8}$  
C. $\dfrac{4}{32}$  
D. $\dfrac{3}{4}$  
*Réponse correcte :* B — *Explication :* $1 - \dfrac{4}{32} = 1 - \dfrac{1}{8} = \dfrac{7}{8}$.
