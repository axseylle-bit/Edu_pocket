# SÉQUENCE 23 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE E : PROBABILITÉ CONDITIONNELLE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer une probabilité conditionnelle $P_A(B)$** (probabilité de $B$ sachant $A$).
2. **Lire et exploiter un tableau croisé** ou un **arbre pondéré**.
3. **Appliquer la formule des probabilités totales** sur $\{A ; \overline{A}\}$.

---

## I. Activité préparatoire
Dans un lycée de $150$ élèves de Première : $90$ étudient l'Espagnol (dont $60$ filles) et $60$ étudient l'Allemand (dont $30$ filles).
1. Compléter le tableau croisé des effectifs.
2. On choisit un élève au hasard : quelle est la probabilité que ce soit une fille sachant qu'il étudie l'Espagnol ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Probabilité conditionnelle
Si $P(A) > 0$, la **probabilité de $B$ sachant $A$** est :
$$P_A(B) = \dfrac{P(A \cap B)}{P(A)}$$
On en déduit : $P(A \cap B) = P(A) \times P_A(B)$ et $P_A(\overline{B}) = 1 - P_A(B)$.

### 2. Arbre pondéré et probabilités totales
- Dans un arbre pondéré, la somme des probabilités partant d'un même nœud vaut $1$.
- La probabilité d'un chemin est le **produit** des probabilités de ses branches.
- **Formule des probabilités totales :**
  $$P(B) = P(A) \cdot P_A(B) + P(\overline{A}) \cdot P_{\overline{A}}(B)$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On donne $P(A) = 0{,}3$, $P_A(B) = 0{,}6$ et $P_{\overline{A}}(B) = 0{,}2$. Calculer $P(A \cap B)$ et $P(B)$.  
**Corrigé :**  
$P(A \cap B) = 0{,}3 \times 0{,}6 = 0{,}18$.  
$P(\overline{A}) = 1 - 0{,}3 = 0{,}7$, donc $P(\overline{A} \cap B) = 0{,}7 \times 0{,}2 = 0{,}14$.  
$P(B) = 0{,}18 + 0{,}14 = 0{,}32$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}5$ et $P(A \cap B) = 0{,}15$, alors $P_A(B)$ vaut :  
A. $0{,}075$  
B. $0{,}30$  
C. $0{,}35$  
D. $0{,}65$  
*Réponse correcte :* B — $\dfrac{0{,}15}{0{,}5} = 0{,}30$.

**Question 2 :** $P(A \cap B)$ est égal à :  
A. $P(A) + P_A(B)$  
B. $P(A) \times P_A(B)$  
C. $\dfrac{P(A)}{P_A(B)}$  
D. $P(B) + P(A)$  
*Réponse correcte :* B — Formule des probabilités composées.

**Question 3 :** Si $P_A(B) = 0{,}7$, alors $P_A(\overline{B})$ vaut :  
A. $0{,}7$  
B. $0{,}3$  
C. $1$  
D. $0{,}49$  
*Réponse correcte :* B — $1 - 0{,}7 = 0{,}3$.

**Question 4 :** Dans une classe de $40$ élèves, $25$ sont des filles dont $10$ portent des lunettes. La probabilité de porter des lunettes sachant que c'est une fille est :  
A. $\dfrac{10}{40} = 0{,}25$  
B. $\dfrac{10}{25} = 0{,}40$  
C. $\dfrac{25}{40} = 0{,}625$  
D. $\dfrac{15}{25} = 0{,}60$  
*Réponse correcte :* B — On restreint l'univers aux $25$ filles.

**Question 5 :** Sur un arbre pondéré, la somme des probabilités des branches issues d'un même nœud vaut :  
A. $0$  
B. $1$  
C. $0{,}5$  
D. $2$  
*Réponse correcte :* B — Toujours égale à $1$.

**Question 6 :** La formule des probabilités totales donne $P(B)$ par :  
A. $P(A \cap B) + P(\overline{A} \cap B)$  
B. $P_A(B) + P_{\overline{A}}(B)$  
C. $P(A) \times P(B)$  
D. $P(A) + P(\overline{A})$  
*Réponse correcte :* A — Somme des probabilités des chemins menant à $B$.

**Question 7 :** Si $P(A) = 0{,}4$, $P_A(B) = 0{,}5$ et $P_{\overline{A}}(B) = 0{,}1$, alors $P(B)$ vaut :  
A. $0{,}26$  
B. $0{,}60$  
C. $0{,}20$  
D. $0{,}06$  
*Réponse correcte :* A — $0{,}4 \times 0{,}5 + 0{,}6 \times 0{,}1 = 0{,}20 + 0{,}06 = 0{,}26$.

**Question 8 :** La probabilité d'un chemin complet sur un arbre est :  
A. La somme des probabilités des branches  
B. Le produit des probabilités des branches  
C. La moyenne des probabilités  
D. La différence des probabilités  
*Réponse correcte :* B — On multiplie le long du chemin.
