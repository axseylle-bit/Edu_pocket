# SÉQUENCE 6 : PROBABILITÉ (ÉQUIPROBABILITÉ)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 5 (Semaine 5 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir une expérience aléatoire, l'univers $\Omega$ et un événement** (certain, impossible, élémentaire, contraire $\overline{A}$, réunion $A \cup B$, intersection $A \cap B$).
2. **Calculer la probabilité d'un événement en situation d'équiprobabilité** par la formule $P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)}$.
3. **Appliquer les propriétés des probabilités** : $0 \le P(A) \le 1$, $P(\overline{A}) = 1 - P(A)$ et $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.

---

## I. Activité préparatoire
Lors d'une tombola au lycée de **Mouila**, une urne contient $20$ billets indiscernables au toucher : $8$ billets rouges, $7$ billets verts et $5$ billets jaunes. On tire un billet au hasard.
1. Combien y a-t-il d'issues possibles ? Ont-elles toutes la même chance d'être obtenues ?
2. Quelle est la probabilité d'obtenir un billet vert ? Un billet qui ne soit pas rouge ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Expérience aléatoire, univers et événements
- Une **expérience aléatoire** est une expérience dont on connaît l'ensemble des issues possibles sans pouvoir prévoir avec certitude celle qui se réalisera.
- L'**univers**, noté $\Omega$, est l'ensemble de toutes les issues possibles.
- Un **événement** $A$ est une partie de $\Omega$ ($A \subset \Omega$).
  - *Événement élémentaire :* singleton $\{\omega\}$.
  - *Événement certain :* $\Omega$ ($P(\Omega) = 1$).
  - *Événement impossible :* $\varnothing$ ($P(\varnothing) = 0$).
  - *Événement contraire ($\overline{A}$) :* ensemble des issues de $\Omega$ qui ne réalisent pas $A$.

#### B. Modèle d'équiprobabilité
Lorsque toutes les issues élémentaires d'un univers fini $\Omega$ ont la **même probabilité** $\dfrac{1}{\text{card}(\Omega)}$, on dit qu'il y a **équiprobabilité**. Pour tout événement $A \subset \Omega$ :
$$P(A) = \dfrac{\text{card}(A)}{\text{card}(\Omega)} = \dfrac{\text{Nombre de cas favorables}}{\text{Nombre de cas possibles}}$$

#### C. Propriétés fondamentales
Pour tous événements $A$ et $B$ de $\Omega$ :
1. $0 \le P(A) \le 1$.
2. $P(\overline{A}) = 1 - P(A)$.
3. $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.
4. Si $A$ et $B$ sont **incompatibles** ($A \cap B = \varnothing$), alors $P(A \cup B) = P(A) + P(B)$.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Lancer d'un dé équilibré
On lance un dé équilibré à $6$ faces numérotées de $1$ à $6$. On considère :
- $A$ : « Obtenir un nombre pair » ;
- $B$ : « Obtenir un multiple de $3$ ».
1. Déterminer $P(A)$, $P(B)$ et $P(A \cap B)$.
2. En déduire $P(A \cup B)$ et $P(\overline{A})$.

### Niveau 2 : Lancer de deux dés (Tableau à double entrée)
On lance deux dés cubiques équilibrés (un rouge et un vert) et on note la somme $S$ des deux faces obtenues.
1. Quel est le cardinal de l'univers $\Omega$ ?
2. Calculer la probabilité des événements :
   - $E_1$ : « $S = 7$ » ;
   - $E_2$ : « $S \ge 10$ » ;
   - $E_3$ : « $S < 10$ ».

### Niveau 3 : Enquête scolaire (Tableau d'effectifs)
Dans un lycée de **Lambaréné**, $120$ élèves de 2nde S sont répartis selon leur option (Informatique ou Arts) et leur sexe :
- $45$ filles font Informatique et $25$ filles font Arts ;
- $35$ garçons font Informatique et $15$ garçons font Arts.
On choisit un élève au hasard. Calculer la probabilité qu'il :
1. Soit une fille ($F$) ;
2. Fasse Informatique ($I$) ;
3. Soit une fille faisant Informatique ($F \cap I$) ;
4. Soit une fille ou fasse Informatique ($F \cup I$).

---

## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. $\Omega = \{1 ; 2 ; 3 ; 4 ; 5 ; 6\}$, $\text{card}(\Omega) = 6$. $A = \{2 ; 4 ; 6\} \Rightarrow P(A) = \dfrac{3}{6} = \dfrac{1}{2}$. $B = \{3 ; 6\} \Rightarrow P(B) = \dfrac{2}{6} = \dfrac{1}{3}$. $A \cap B = \{6\} \Rightarrow P(A \cap B) = \dfrac{1}{6}$.
2. $P(A \cup B) = \dfrac{1}{2} + \dfrac{1}{3} - \dfrac{1}{6} = \dfrac{4}{6} = \dfrac{2}{3}$. $P(\overline{A}) = 1 - \dfrac{1}{2} = \dfrac{1}{2}$.

### Niveau 2
1. $\text{card}(\Omega) = 6 \times 6 = 36$.
2. - $S = 7$ pour $(1 ; 6), (2 ; 5), (3 ; 4), (4 ; 3), (5 ; 2), (6 ; 1)$ : $6$ issues $\Rightarrow P(E_1) = \dfrac{6}{36} = \dfrac{1}{6}$.
   - $S \ge 10$ pour $(4 ; 6), (5 ; 5), (6 ; 4), (5 ; 6), (6 ; 5), (6 ; 6)$ : $6$ issues $\Rightarrow P(E_2) = \dfrac{6}{36} = \dfrac{1}{6}$.
   - $E_3 = \overline{E_2} \Rightarrow P(E_3) = 1 - \dfrac{1}{6} = \dfrac{5}{6}$.

### Niveau 3
1. $F$ compte $45 + 25 = 70$ filles $\Rightarrow P(F) = \dfrac{70}{120} = \dfrac{7}{12}$.
2. $I$ compte $45 + 35 = 80$ élèves $\Rightarrow P(I) = \dfrac{80}{120} = \dfrac{2}{3}$.
3. $P(F \cap I) = \dfrac{45}{120} = \dfrac{3}{8}$.
4. $P(F \cup I) = \dfrac{70}{120} + \dfrac{80}{120} - \dfrac{45}{120} = \dfrac{105}{120} = \dfrac{7}{8}$.

---

## IV. Évaluation Sommative & Mini-Quiz (8 questions)

**Question 1 :** En situation d'équiprobabilité, la probabilité d'un événement $A$ est donnée par :  
A. $\dfrac{\text{card}(\Omega)}{\text{card}(A)}$  
B. $\dfrac{\text{card}(A)}{\text{card}(\Omega)}$  
C. $\text{card}(\Omega) - \text{card}(A)$  
D. $\text{card}(A) \times \text{card}(\Omega)$  
*Réponse correcte :* B  
*Explication :* Rapport du nombre d'issues favorables sur le nombre total d'issues.

**Question 2 :** Si $P(A) = 0{,}35$, que vaut $P(\overline{A})$ ?  
A. $0{,}35$  
B. $-0{,}35$  
C. $0{,}65$  
D. $1{,}35$  
*Réponse correcte :* C  
*Explication :* $P(\overline{A}) = 1 - 0{,}35 = 0{,}65$.

**Question 3 :** Si $A$ et $B$ sont incompatibles avec $P(A) = 0{,}2$ et $P(B) = 0{,}5$, alors $P(A \cup B)$ vaut :  
A. $0{,}1$  
B. $0{,}3$  
C. $0{,}7$  
D. $1$  
*Réponse correcte :* C  
*Explication :* $P(A \cap B) = 0$, donc $P(A \cup B) = 0{,}2 + 0{,}5 = 0{,}7$.

**Question 4 :** Laquelle de ces valeurs ne peut PAS être une probabilité ?  
A. $0$  
B. $1$  
C. $\dfrac{3}{4}$  
D. $1{,}05$  
*Réponse correcte :* D  
*Explication :* Une probabilité est toujours comprise entre $0$ et $1$.

**Question 5 :** On tire une carte au hasard dans un jeu de $32$ cartes. La probabilité de tirer un roi est :  
A. $\dfrac{1}{32}$  
B. $\dfrac{4}{32} = \dfrac{1}{8}$  
C. $\dfrac{8}{32} = \dfrac{1}{4}$  
D. $\dfrac{1}{16}$  
*Réponse correcte :* B  
*Explication :* Il y a $4$ rois sur $32$ cartes.

**Question 6 :** Si $P(A) = 0{,}6$, $P(B) = 0{,}5$ et $P(A \cap B) = 0{,}2$, que vaut $P(A \cup B)$ ?  
A. $1{,}1$  
B. $0{,}9$  
C. $0{,}7$  
D. $0{,}3$  
*Réponse correcte :* B  
*Explication :* $0{,}6 + 0{,}5 - 0{,}2 = 0{,}9$.

**Question 7 :** On lance un dé équilibré à $6$ faces. La probabilité d'obtenir un nombre strictement supérieur à $6$ est :  
A. $\dfrac{1}{6}$  
B. $1$  
C. $0$  
D. $\dfrac{5}{6}$  
*Réponse correcte :* C  
*Explication :* C'est l'événement impossible $\varnothing$.

**Question 8 :** Dans une urne contenant $3$ boules blanches et $7$ boules noires indiscernables, la probabilité de tirer une boule blanche est :  
A. $\dfrac{3}{7}$  
B. $\dfrac{7}{10}$  
C. $0{,}3$  
D. $0{,}7$  
*Réponse correcte :* C  
*Explication :* $\dfrac{3}{3 + 7} = \dfrac{3}{10} = 0{,}3$.
