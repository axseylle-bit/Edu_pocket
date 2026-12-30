# SÉQUENCE 2 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE A)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Utiliser le vocabulaire ensembliste** : réunion, intersection, complémentaire, produit cartésien.
2. **Calculer le cardinal** d'une réunion $\text{Card}(A \cup B)$, d'un produit cartésien $\text{Card}(A \times B)$ et de $\text{Card}(A^{p})$.
3. **Calculer la factorielle $n!$** d'un entier naturel.

---

## I. Activité préparatoire
Dans un lycée de Libreville, une classe de 1ère A1 compte $35$ élèves : $20$ suivent l'option Anglais renforcé, $12$ suivent l'option Espagnol, et $5$ suivent les deux options.
1. Combien d'élèves suivent au moins l'une de ces deux options ?
2. Combien d'élèves ne suivent aucune de ces deux options ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Cardinal d'un ensemble fini et réunion
Le **cardinal** d'un ensemble fini $E$, noté $\text{Card}(E)$, est le nombre d'éléments de $E$.
- **Complémentaire :** $\text{Card}(\overline{A}) = \text{Card}(E) - \text{Card}(A)$.
- **Réunion de deux ensembles :**
  $$\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B) - \text{Card}(A \cap B)$$
  Si $A$ et $B$ sont **disjoints** ($A \cap B = \emptyset$), alors $\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B)$.

### 2. Produit cartésien et puissances d'un ensemble
- **Produit cartésien :** $\text{Card}(A \times B) = \text{Card}(A) \times \text{Card}(B)$.
- **Puissance $p$-ième :** $\text{Card}(A^{p}) = [\text{Card}(A)]^{p}$ (nombre de $p$-uplets formés avec des éléments de $A$, avec répétition possible).

### 3. Factorielle d'un entier naturel
Pour tout entier $n \ge 1$, on appelle **factorielle $n$**, notée $n!$, le produit :
$$n! = n \times (n - 1) \times \dots \times 2 \times 1$$
Par convention, **$0! = 1$**.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On dispose de $4$ chemises et $3$ pantalons. Combien de tenues différentes (chemise + pantalon) peut-on former ?  
**Corrigé :** C'est le cardinal du produit cartésien : $\text{Card}(C \times P) = 4 \times 3 = 12$ tenues.

**Exercice 2 :** Calculer $4!$, $6!$ et simplifier $\dfrac{7!}{5!}$.  
**Corrigé :**  
$4! = 4 \times 3 \times 2 \times 1 = 24$.  
$6! = 6 \times 5 \times 4! = 30 \times 24 = 720$.  
$\dfrac{7!}{5!} = \dfrac{7 \times 6 \times 5!}{5!} = 7 \times 6 = 42$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\text{Card}(A) = 15$, $\text{Card}(B) = 10$ et $\text{Card}(A \cap B) = 4$, alors $\text{Card}(A \cup B)$ vaut :  
A. $25$  
B. $29$  
C. $21$  
D. $11$  
*Réponse correcte :* C — $15 + 10 - 4 = 21$.

**Question 2 :** Si $A$ et $B$ sont disjoints avec $\text{Card}(A) = 8$ et $\text{Card}(B) = 7$, alors $\text{Card}(A \cup B)$ vaut :  
A. $56$  
B. $15$  
C. $1$  
D. $14$  
*Réponse correcte :* B — $A \cap B = \emptyset \Rightarrow 8 + 7 = 15$.

**Question 3 :** Si $\text{Card}(A) = 5$ et $\text{Card}(B) = 4$, que vaut $\text{Card}(A \times B)$ ?  
A. $9$  
B. $20$  
C. $5^{4}$  
D. $1$  
*Réponse correcte :* B — $5 \times 4 = 20$.

**Question 4 :** Si $E = \{a, b, c\}$, que vaut $\text{Card}(E^{3})$ ?  
A. $9$  
B. $6$  
C. $27$  
D. $8$  
*Réponse correcte :* C — $3^{3} = 27$.

**Question 5 :** Que vaut $5!$ ?  
A. $15$  
B. $25$  
C. $120$  
D. $60$  
*Réponse correcte :* C — $5 \times 4 \times 3 \times 2 \times 1 = 120$.

**Question 6 :** Que vaut $0!$ ?  
A. $0$  
B. $1$  
C. $-1$  
D. N'existe pas  
*Réponse correcte :* B — Par convention, $0! = 1$.

**Question 7 :** Dans un ensemble $E$ de cardinal $40$, si $\text{Card}(A) = 16$, alors $\text{Card}(\overline{A})$ vaut :  
A. $16$  
B. $24$  
C. $56$  
D. $20$  
*Réponse correcte :* B — $40 - 16 = 24$.

**Question 8 :** Que vaut $\dfrac{8!}{6!}$ ?  
A. $\dfrac{4}{3}$  
B. $56$  
C. $8$  
D. $48$  
*Réponse correcte :* B — $8 \times 7 = 56$.
