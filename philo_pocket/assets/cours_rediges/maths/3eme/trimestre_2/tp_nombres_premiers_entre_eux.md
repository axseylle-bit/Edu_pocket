# TP : RECHERCHE DE NOMBRES PREMIERS ENTRE EUX (MÉTHODE DES SOUSTRACTIONS ET DIVISIONS SUCCESSIVES)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 3 :** Symétries/Translation, Nombres réels, Thalès, Racines carrées, Calcul numérique, Pyramide et Intervalles (Semaine 1)  
**Quota horaire :** Travaux Pratiques APC (norme IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées du TP
À l'issue de ce TP, l'élève de 3ème sera capable de :
1. **Déterminer le PGCD de deux entiers naturels** par la **méthode des soustractions successives**.
2. **Déterminer le PGCD de deux entiers naturels** par la **méthode des divisions successives** (algorithme d'Euclide).
3. **Vérifier si deux nombres entiers sont premiers entre eux** ($\text{PGCD}(a ; b) = 1$) et rendre une fraction irréductible.

---

## II. Méthodes et Savoirs fondamentaux

### 1. Rappel : Nombres premiers entre eux
Deux entiers naturels non nuls $a$ et $b$ sont **premiers entre eux** lorsque leur plus grand commun diviseur vaut $1$ :
$$\text{PGCD}(a ; b) = 1$$
Dans ce cas, la fraction $\dfrac{a}{b}$ est **irréductible**.

### 2. Méthode des soustractions successives
Propriété : si $a > b > 0$, alors $\text{PGCD}(a ; b) = \text{PGCD}(b ; a - b)$.  
On soustrait le plus petit nombre au plus grand jusqu'à obtenir $0$ ; le dernier résultat non nul est le $\text{PGCD}$.

### 3. Méthode des divisions successives (Algorithme d'Euclide)
Propriété : si $a = bq + r$ avec $0 \le r < b$, alors $\text{PGCD}(a ; b) = \text{PGCD}(b ; r)$.  
On effectue des divisions euclidiennes successives jusqu'à obtenir un reste nul ; le **dernier reste non nul** est le $\text{PGCD}$.

---

## III. Exercices pratiques & Corrigés

**Exercice 1 (Soustractions successives) :** Déterminer si $45$ et $28$ sont premiers entre eux.  
**Corrigé :**
- $45 - 28 = 17$
- $28 - 17 = 11$
- $17 - 11 = 6$
- $11 - 6 = 5$
- $6 - 5 = 1$
- $5 - 1 = 4 \rightarrow 4 - 1 = 3 \rightarrow 3 - 1 = 2 \rightarrow 2 - 1 = 1 \rightarrow 1 - 1 = 0$.  
Le dernier résultat non nul est $1$, donc $\text{PGCD}(45 ; 28) = 1$ : **$45$ et $28$ sont premiers entre eux**.

**Exercice 2 (Divisions successives) :** Calculer $\text{PGCD}(252 ; 198)$, puis dire s'ils sont premiers entre eux.  
**Corrigé :**
- $252 = 198 \times 1 + 54$
- $198 = 54 \times 3 + 36$
- $54 = 36 \times 1 + 18$
- $36 = 18 \times 2 + 0$.  
Le dernier reste non nul est $18$, donc $\text{PGCD}(252 ; 198) = 18 \neq 1$. Ces deux nombres ne sont **pas** premiers entre eux.

---

## IV. Situation d'Intégration APC (Type BEPC)

Un menuisier de Libreville dispose de deux planches mesurant $154\text{ cm}$ et $105\text{ cm}$. Il souhaite les découper en morceaux égaux les plus longs possibles, de longueur entière en centimètres, sans aucune perte.  
1. Calculer $\text{PGCD}(154 ; 105)$ par la méthode des divisions successives.  
2. Les nombres $154$ et $105$ sont-ils premiers entre eux ?  
3. Quelle sera la longueur de chaque morceau et combien de morceaux obtiendra-t-il au total ?

**Éléments de correction :**  
1. $154 = 105 \times 1 + 49$ ; $105 = 49 \times 2 + 7$ ; $49 = 7 \times 7 + 0 \implies \text{PGCD}(154 ; 105) = 7$.  
2. Non, car $\text{PGCD}(154 ; 105) = 7 \neq 1$.  
3. Longueur de chaque morceau : $7\text{ cm}$. Nombre total : $\dfrac{154}{7} + \dfrac{105}{7} = 22 + 15 = 37$ morceaux.
