# SÉQUENCE 8 : PROBABILITÉS (PARTIE B : EXPÉRIENCES À DEUX ÉPREUVES ET ARBRE)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 1er Trimestre  
**Palier 2 :** Probabilités, Triangle rectangle, Calcul littéral, Symétries/Translation, Thalès, Statistiques et Pyramides (Semaines 6 à 10)  
**Semaine de l'année :** Semaine 6 (Semaine 6 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Représenter une expérience aléatoire à deux épreuves** par un **tableau à double entrée** ou un **arbre des possibles**.
2. **Dénombrer toutes les issues possibles** d'une expérience composée (avec ou sans remise).
3. **Calculer la probabilité d'un événement composé** en situation d'équiprobabilité.
4. **Comparer fréquence observée et probabilité théorique** (stabilisation des fréquences).

### Tableau d'organisation didactique (4 phases IPN)
| Phase didactique | Durée | Activités principales |
| :--- | :--- | :--- |
| **1. Découverte** | 50 min | Lancer simultané de deux pièces ou de deux dés lors d'un jeu scolaire à Libreville. |
| **2. Apprentissage** | 50 min | Construction d'arbres de choix et de tableaux à double entrée, calcul de probabilités. |
| **3. Entraînement** | 50 min | Tirages successifs avec remise et sans remise dans des urnes. |
| **4. Évaluation** | 50 min | Exercices types BEPC et Mini-Quiz PhiloPocket (8 questions). |

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Représentation d'une expérience à deux épreuves
Lorsqu'une expérience comporte deux étapes successives :
- **Tableau à double entrée :** Les lignes représentent les issues de la 1ère épreuve et les colonnes celles de la 2e épreuve. Chaque case donne un couple d'issues.
- **Arbre des possibles (ou arbre pondéré) :** Chaque branche correspond à une issue d'une étape.
  - La somme des probabilités des branches issues d'un même nœud vaut **$1$**.
  - La probabilité d'une issue finale (un chemin) est le **produit** des probabilités le long du chemin.

### 2. Avec remise vs sans remise
- **Avec remise :** L'urne retrouve sa composition initiale au 2e tirage (les probabilités restent identiques).
- **Sans remise :** Le nombre total d'objets diminue de $1$ au 2e tirage.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** On lance deux pièces équilibrées (Pile $P$, Face $F$).
1. Lister toutes les issues possibles à l'aide d'un tableau ou d'un arbre.
2. Quelle est la probabilité d'obtenir exactement une fois « Pile » ?  
**Corrigé :**  
1. Issues possibles ($4$ couples équiprobables) : $(P ; P)$, $(P ; F)$, $(F ; P)$, $(F ; F)$.
2. Issues avec exactement un « Pile » : $(P ; F)$ et $(F ; P)$, soit $2$ issues sur $4$ : $P = \dfrac{2}{4} = \dfrac{1}{2} = 0{,}5$.

**Exercice 2 :** Une urne contient $2$ boules blanches et $3$ boules noires. On tire $1$ boule, on **note sa couleur et on la remet**, puis on tire une 2e boule. Calculer la probabilité de tirer deux boules blanches.  
**Corrigé :** À chaque tirage, $P(B) = \dfrac{2}{5}$. Sur l'arbre, le chemin $(B ; B)$ a pour probabilité :
$$P(B ; B) = \dfrac{2}{5} \times \dfrac{2}{5} = \dfrac{4}{25} = 0{,}16$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** On lance deux dés équilibrés à $6$ faces. Combien y a-t-il d'issues possibles (couples) ?  
A. $12$  
B. $36$  
C. $6$  
D. $18$  
*Réponse correcte :* B — $6 \times 6 = 36$ issues dans le tableau à double entrée.

**Question 2 :** Sur un arbre pondéré, la probabilité d'un chemin complet s'obtient en :  
A. Additionnant les probabilités des branches  
B. Multipliant les probabilités des branches  
C. Soustrayant les probabilités  
D. Divisant par $2$  
*Réponse correcte :* B — On multiplie les probabilités le long du chemin.

**Question 3 :** La somme des probabilités des branches partant d'un même nœud vaut toujours :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. $2$  
*Réponse correcte :* C — Toujours égale à $1$.

**Question 4 :** On lance $2$ fois une pièce équilibrée. Quelle est la probabilité d'obtenir deux fois « Face » ?  
A. $\dfrac{1}{2}$  
B. $\dfrac{1}{4}$  
C. $\dfrac{1}{3}$  
D. $\dfrac{3}{4}$  
*Réponse correcte :* B — $\dfrac{1}{2} \times \dfrac{1}{2} = \dfrac{1}{4}$.

**Question 5 :** Une urne contient $3$ boules rouges et $2$ boules vertes. On tire $1$ boule **sans la remettre** (c'était une rouge). Combien reste-t-il de boules pour le 2e tirage ?  
A. $5$  
B. $4$  
C. $3$  
D. $2$  
*Réponse correcte :* B — Sans remise, il reste $5 - 1 = 4$ boules ($2$ rouges et $2$ vertes).

**Question 6 :** On lance deux dés équilibrés à $6$ faces. Quelle est la probabilité d'obtenir un double ($1$ et $1$, $2$ et $2$, ..., $6$ et $6$) ?  
A. $\dfrac{1}{36}$  
B. $\dfrac{6}{36} = \dfrac{1}{6}$  
C. $\dfrac{1}{12}$  
D. $\dfrac{1}{2}$  
*Réponse correcte :* B — $6$ doubles favorables sur $36$ couples.

**Question 7 :** Si un élève répète $1\,000$ fois le lancer d'une pièce équilibrée, la fréquence d'apparition de « Pile » se rapproche de :  
A. $0$  
B. $0{,}5$  
C. $1$  
D. $0{,}25$  
*Réponse correcte :* B — La fréquence se stabilise autour de la probabilité théorique $0{,}5$.

**Question 8 :** Avec $3$ entrées et $4$ plats, combien de menus (Entrée + Plat) peut-on composer ?  
A. $7$  
B. $12$  
C. $1$  
D. $6$  
*Réponse correcte :* B — $3 \times 4 = 12$ menus.
