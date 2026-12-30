# SÉQUENCE 24 : PROBABILITÉ (PARTIE D : TD CALCUL DES PROBABILITÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Modéliser une expérience aléatoire** par un arbre de choix, un tableau à double entrée ou une formule de dénombrement.
2. **Calculer la probabilité d'événements composés** ($A \cap B$, $A \cup B$, $\overline{A}$, « au moins un »).

---

## I. Activité préparatoire
On lance deux fois de suite une pièce équilibrée (Pile $P$ ou Face $F$).
1. Construire l'arbre des issues possibles. Quel est $\text{card}(\Omega)$ ?
2. Quelle est la probabilité d'obtenir « au moins une fois Face » ?

---

## II. Points de méthode

- **« Au moins un » :** passer presque toujours par l'événement contraire :
  $$P(\text{au moins un}) = 1 - P(\text{aucun})$$
- **Tirages simultanés :** utiliser les combinaisons $\dbinom{n}{p}$ pour $\text{card}(\Omega)$ et $\text{card}(A)$.
- **Tirages successifs avec remise :** utiliser $n^p$ ; **sans remise :** utiliser $A_n^p$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Tirage simultané dans une urne
Une urne contient $4$ boules blanches et $6$ boules noires indiscernables au toucher. On tire simultanément $3$ boules.
1. Combien y a-t-il de tirages possibles ?
2. Calculer la probabilité des événements :
   - $A$ : « Obtenir $3$ boules de même couleur » ;
   - $B$ : « Obtenir au moins une boule blanche ».

**Corrigé :**
1. $\text{card}(\Omega) = \dbinom{10}{3} = \dfrac{10 \times 9 \times 8}{6} = 120$.
2. - $A$ : « $3$ blanches ou $3$ noires » :
     $\text{card}(A) = \dbinom{4}{3} + \dbinom{6}{3} = 4 + 20 = 24$, d'où $P(A) = \dfrac{24}{120} = \dfrac{1}{5} = 0{,}2$.
   - $\overline{B}$ : « Aucune boule blanche » (donc $3$ boules noires) :
     $P(\overline{B}) = \dfrac{\dbinom{6}{3}}{120} = \dfrac{20}{120} = \dfrac{1}{6}$, d'où $P(B) = 1 - \dfrac{1}{6} = \dfrac{5}{6}$.

### Exercice 2 : Tirages successifs sans remise
Dans une boîte de $5$ stylos dont $2$ défectueux, on tire successivement et sans remise $2$ stylos. Calculer la probabilité d'obtenir exactement $1$ stylo défectueux.

**Corrigé :**
$\text{card}(\Omega) = A_5^2 = 5 \times 4 = 20$.
Cas favorables (Défectueux puis Bon, ou Bon puis Défectueux) : $2 \times 3 + 3 \times 2 = 12$.
Donc $P = \dfrac{12}{20} = \dfrac{3}{5} = 0{,}6$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** On lance $3$ fois une pièce équilibrée. La probabilité d'obtenir au moins une fois Pile est :  
A. $\dfrac{1}{8}$  
B. $\dfrac{7}{8}$  
C. $\dfrac{3}{8}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — *Explication :* $1 - P(\text{3 fois Face}) = 1 - \left(\dfrac{1}{2}\right)^{3} = 1 - \dfrac{1}{8} = \dfrac{7}{8}$.

**Question 2 :** Dans un sac de $3$ billes rouges et $2$ billes bleues, on tire simultanément $2$ billes. La probabilité qu'elles soient toutes les deux rouges est :  
A. $\dfrac{3}{10}$  
B. $\dfrac{3}{5}$  
C. $\dfrac{9}{25}$  
D. $\dfrac{1}{10}$  
*Réponse correcte :* A — *Explication :* $\dfrac{\dbinom{3}{2}}{\dbinom{5}{2}} = \dfrac{3}{10}$.
