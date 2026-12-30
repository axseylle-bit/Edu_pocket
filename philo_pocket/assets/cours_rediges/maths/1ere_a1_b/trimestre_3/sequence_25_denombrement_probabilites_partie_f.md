# SÉQUENCE 25 : DÉNOMBREMENT ET PROBABILITÉS (PARTIE F : PROBABILITÉ CONDITIONNELLE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 4 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Calculer une probabilité conditionnelle** $P_A(B)$ (probabilité de $B$ sachant $A$).
2. **Exploiter un tableau croisé d'effectifs** ou un **arbre pondéré** pour calculer $P(A \cap B)$ et $P(B)$.
3. **Appliquer la formule des probabilités totales** sur une partition $\{A ; \overline{A}\}$.

---

## I. Activité préparatoire
Dans une entreprise de $200$ salariés à Libreville : $120$ sont des femmes, et parmi elles $30$ travaillent à temps partiel. Parmi les $80$ hommes, $10$ travaillent à temps partiel.
1. Construire le tableau croisé des effectifs ($F$/$H$ et Temps partiel/Temps plein).
2. On choisit un salarié au hasard : quelle est la probabilité qu'il travaille à temps partiel **sachant** que c'est une femme ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition de la probabilité conditionnelle
Soient $A$ et $B$ deux événements tels que $P(A) > 0$.  
La **probabilité de $B$ sachant que $A$ est réalisé**, notée **$P_A(B)$**, est :
$$P_A(B) = \dfrac{P(A \cap B)}{P(A)}$$
On en déduit : $P(A \cap B) = P(A) \times P_A(B)$ et $P_A(\overline{B}) = 1 - P_A(B)$.

### 2. Arbre pondéré et probabilités totales
- Sur un arbre pondéré, les branches de premier niveau portent $P(A)$ et $P(\overline{A})$ ; les branches de second niveau portent $P_A(B)$, $P_A(\overline{B})$, $P_{\overline{A}}(B)$, $P_{\overline{A}}(\overline{B})$.
- La probabilité d'une issue (chemin complet) est le **produit** des probabilités le long du chemin.
- **Formule des probabilités totales :**
  $$P(B) = P(A \cap B) + P(\overline{A} \cap B) = P(A) \cdot P_A(B) + P(\overline{A}) \cdot P_{\overline{A}}(B)$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On donne $P(A) = 0{,}6$, $P_A(B) = 0{,}25$ et $P_{\overline{A}}(B) = 0{,}50$. Calculer $P(A \cap B)$, $P(B)$ et $P_B(A)$.  
**Corrigé :**  
- $P(A \cap B) = 0{,}6 \times 0{,}25 = 0{,}15$.  
- $P(\overline{A}) = 1 - 0{,}6 = 0{,}4$, donc $P(\overline{A} \cap B) = 0{,}4 \times 0{,}50 = 0{,}20$.  
- $P(B) = 0{,}15 + 0{,}20 = 0{,}35$.  
- $P_B(A) = \dfrac{P(A \cap B)}{P(B)} = \dfrac{0{,}15}{0{,}35} = \dfrac{3}{7} \approx 0{,}429$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $P(A) = 0{,}4$ et $P(A \cap B) = 0{,}12$, alors $P_A(B)$ vaut :  
A. $0{,}048$  
B. $0{,}3$  
C. $0{,}28$  
D. $0{,}52$  
*Réponse correcte :* B — $\dfrac{0{,}12}{0{,}4} = 0{,}3$.

**Question 2 :** La formule donnant $P(A \cap B)$ à partir de $P_A(B)$ est :  
A. $P(A) + P_A(B)$  
B. $P(A) \times P_A(B)$  
C. $\dfrac{P(A)}{P_A(B)}$  
D. $P(B) \times P_A(B)$  
*Réponse correcte :* B — $P(A \cap B) = P(A) \times P_A(B)$.

**Question 3 :** Si $P_A(B) = 0{,}8$, alors $P_A(\overline{B})$ vaut :  
A. $0{,}8$  
B. $0{,}2$  
C. $0{,}5$  
D. $1{,}8$  
*Réponse correcte :* B — $1 - 0{,}8 = 0{,}2$.

**Question 4 :** Dans un tableau de $100$ élèves, $60$ sont des filles dont $15$ portent des lunettes. Quelle est la probabilité qu'un élève choisi au hasard porte des lunettes **sachant** que c'est une fille ?  
A. $0{,}15$  
B. $0{,}25$  
C. $0{,}60$  
D. $0{,}40$  
*Réponse correcte :* B — $\dfrac{15}{60} = 0{,}25$.

**Question 5 :** Sur un arbre pondéré, la somme des probabilités des branches partant d'un même nœud vaut :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. $2$  
*Réponse correcte :* C — La somme des issues d'un nœud vaut toujours $1$.

**Question 6 :** D'après la formule des probabilités totales, $P(B)$ vaut :  
A. $P(A \cap B) + P(\overline{A} \cap B)$  
B. $P_A(B) + P_{\overline{A}}(B)$  
C. $P(A) + P(B)$  
D. $P(A) \times P(B)$  
*Réponse correcte :* A — $B$ est la réunion disjointe de $A \cap B$ et $\overline{A} \cap B$.

**Question 7 :** En général, $P_A(B)$ et $P_B(A)$ sont :  
A. Toujours égales  
B. Différentes (sauf cas particulier où $P(A) = P(B)$)  
C. Opposées  
D. Complémentaires (leur somme vaut $1$)  
*Réponse correcte :* B — $\dfrac{P(A \cap B)}{P(A)} \neq \dfrac{P(A \cap B)}{P(B)}$ si $P(A) \neq P(B)$.

**Question 8 :** Si $P(A) = 0{,}5$, $P_A(B) = 0{,}4$ et $P_{\overline{A}}(B) = 0{,}2$, alors $P(B)$ vaut :  
A. $0{,}6$  
B. $0{,}3$  
C. $0{,}2$  
D. $0{,}5$  
*Réponse correcte :* B — $0{,}5 \times 0{,}4 + 0{,}5 \times 0{,}2 = 0{,}2 + 0{,}1 = 0{,}3$.
