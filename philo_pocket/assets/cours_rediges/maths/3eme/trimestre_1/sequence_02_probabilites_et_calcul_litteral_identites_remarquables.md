# SÉQUENCE 2 : PROBABILITÉS ÉLÉMENTAIRES ET IDENTITÉS REMARQUABLES

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 1er Trimestre  
**Palier 1 :** Statistiques, Probabilités, Calcul littéral, Racines carrées et Triangle rectangle (Semaines 1 à 5)  
**Semaine de l'année :** Semaine 2 (Semaine 2 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Comprendre et utiliser le vocabulaire des probabilités** : expérience aléatoire, issue, événement élémentaire, univers Ω, événement certain (probabilité 1), événement impossible (probabilité 0).
2. **Calculer la probabilité d'un événement dans une situation d'équiprobabilité** : P(A) = nombre d'issues favorables / nombre total d'issues possibles.
3. **Maîtriser et développer les trois identités remarquables fondamentales** :
   - Carré d'une somme : **(a + b)² = $a^{2}$ + 2ab + $b^{2}$**
   - Carré d'une différence : **(a - b)² = $a^{2}$ - 2ab + $b^{2}$**
   - Produit de la somme par la différence : **(a - b)(a + b) = $a^{2}$ - $b^{2}$**
4. **Réduire et ordonner une expression littérale développée** selon les puissances décroissantes de l'inconnue x.
5. **Résoudre des problèmes de tirages au sort et d'optimisation d'aires** en contexte gabonais (loterie de la fête patronale à Lambaréné, agrandissement d'une parcelle maraîchère carrée à Ntoum).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente une urne opaque contenant des jetons de couleurs pour une tombola scolaire à Lambaréné et un puzzle géométrique d'aires (a+b)². | Effectue des tirages, évalue les chances de gagner. Décompose l'aire d'un grand carré de côté (a+b) en 4 morceaux. | Urne et jetons, figures géométriques découpées. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Énonce la loi d'équiprobabilité P(A)=$\dfrac{n}{N}$. Démontre algébriquement et géométriquement les 3 identités remarquables. | Note les définitions, retient les 3 formules par cœur et s'exerce à développer sans se tromper sur le double produit. | Cahier de cours : théorèmes encadrés, formules en couleur. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose une batterie de calculs de probabilités (dés, cartes, urnes) et de développements d'expressions de type (2x + 3)², (3x - 5)², (4x - 7)(4x + 7). | Résout les exercices sur ardoise et cahier, repère les erreurs fréquentes sur le double produit (2ab). | Fiche de TD niveaux 1 et 2. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Propose un problème d'aménagement d'un terrain à Ntoum et un jeu de tirage de billes, puis le mini-quiz PhiloPocket. | Mobilise identités remarquables et probabilités pour résoudre le problème combiné. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket. |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : INTRODUCTION AUX PROBABILITÉS (EXPÉRIENCE ALÉATOIRE ET ÉQUIPROBABILITÉ)

### 1. Situation-problème introductive (Contexte gabonais)
À **Lambaréné**, lors de la kermesse de fin d'année du Lycée d'État Charles Mefane, la coopérative organise une loterie solidaire.
Une urne opaque contient **40 billets** identiques roulés et indiscernables au toucher :
- 8 billets portent le mot « Ordinateur »
- 12 billets portent le mot « Sac de riz 25 kg »
- 20 billets portent la mention « Encouragement (Perdu) »
Un élève tire au hasard un billet dans l'urne.
1. Cette expérience relève-t-elle du hasard ? Comment appelle-t-on une telle expérience en mathématiques ?
2. Quelle est la probabilité que l'élève gagne un ordinateur ?
3. Quelle est la probabilité qu'il gagne un lot (ordinateur ou sac de riz) ? Quelle est la probabilité qu'il perde ?

---

### 2. Cours magistral : Vocabulaire et Calculs de Probabilités

#### A. Expérience aléatoire et Issues
- Une **expérience aléatoire** est une expérience renouvelable dont les résultats possibles sont connus, mais dont l'issue finale dépend entièrement du hasard et ne peut être prévue avec certitude.
- Chaque résultat possible est une **issue** (ou événement élémentaire).
- L'ensemble de toutes les issues possibles s'appelle l'**univers**, noté **Ω**.

#### B. Notion d'Événement
- Un **événement** est un ensemble constitué d'une ou plusieurs issues.
- Un **événement élémentaire** ne contient qu'une seule issue.
- Un **événement impossible** ne contient aucune issue : sa probabilité est **0**.
- Un **événement certain** contient toutes les issues de l'univers : sa probabilité est **1**.

#### C. Calcul de la probabilité en situation d'équiprobabilité
Lorsque toutes les issues ont exactement la **même chance de se produire** (on dit qu'elles sont équiprobables, souvent indiqué par les expressions : "au hasard", "dé non pipé", "billets indiscernables au toucher") :

**Probabilité de l'événement A :**  
**P(A) = Nombre d'issues favorables à A / Nombre total d'issues possibles dans Ω**

*Propriétés fondamentales :*  
1. Pour tout événement A : **0 ≤ P(A) ≤ 1**.
2. La somme des probabilités de toutes les issues élémentaires est égale à **1**.

*Résolution pour la kermesse de Lambaréné :*
- Nombre total de billets N = 40.
- Événement O : « Gagner un ordinateur ». 8 billets favorables :  
  **P(O) = $\dfrac{8}{40}$ = $\dfrac{1}{5}$ = 0,20 (soit 20 %)**.
- Événement G : « Gagner un lot ». Billets gagnants = 8 + 12 = 20 :  
  **P(G) = $\dfrac{20}{40}$ = $\dfrac{1}{2}$ = 0,50 (soit 50 %)**.
- Événement P : « Perdre ». 20 billets perdants :  
  **P(P) = $\dfrac{20}{40}$ = 0,50 (soit 50 %)**.  
  Remarque : P(G) + P(P) = 0,50 + 0,50 = 1.

---

### 3. Astuces PhiloPocket 💡 & Pièges à éviter ⚠️
> 💡 **Astuce PhiloPocket :** Une probabilité s'exprime indifféremment sous forme de fraction simplifiée (ex. $\dfrac{1}{5}$), de nombre décimal (ex. 0,2) ou de pourcentage (ex. 20 %). Si vous trouvez un résultat négatif ou supérieur à 1, votre calcul est obligatoirement faux !  
> ⚠️ **Piège à éviter :** N'oubliez pas de vérifier l'équiprobabilité ! Si un sac contient 2 grosses billes et 10 petites, on ne peut pas appliquer directement P = $\dfrac{1}{2}$ sans préciser que le tirage s'effectue sur chaque bille individuellement.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : CALCUL LITTÉRAL ET LES TROIS IDENTITÉS REMARQUABLES

### 1. Cours magistral : Les Trois Identités Remarquables

#### A. Identité Remarquable n°1 : Le Carré d'une Somme
Pour tous nombres réels a et b :  
**(a + b)² = $a^{2}$ + 2ab + $b^{2}$**

*Démonstration algébrique :*  
(a + b)² = (a + b)(a + b) = a × a + a × b + b × a + b × b = $a^{2}$ + ab + ab + $b^{2}$ = **$a^{2}$ + 2ab + $b^{2}$**.  
Le terme **2ab** est appelé le **double produit**.

*Exemples types de développement :*
1. (x + 5)² = $x^{2}$ + 2 × x × 5 + $5^{2}$ = **$x^{2}$ + 10x + 25**.
2. (3x + 4)² = (3x)² + 2 × (3x) × 4 + $4^{2}$ = **$9x^{2}$ + 24x + 16**.  
   *(Attention : (3x)² = $3^{2}$ × $x^{2}$ = $9x^{2}$ et non pas $3x^{2}$ !)*

#### B. Identité Remarquable n°2 : Le Carré d'une Différence
Pour tous nombres réels a et b :  
**(a - b)² = $a^{2}$ - 2ab + $b^{2}$**

*Démonstration algébrique :*  
(a - b)² = (a - b)(a - b) = a × a - a × b - b × a + (-b) × (-b) = $a^{2}$ - ab - ab + $b^{2}$ = **$a^{2}$ - 2ab + $b^{2}$**.

*Exemples types de développement :*
1. (x - 7)² = $x^{2}$ - 2 × x × 7 + $7^{2}$ = **$x^{2}$ - 14x + 49**.
2. (2x - 3)² = (2x)² - 2 × (2x) × 3 + $3^{2}$ = **$4x^{2}$ - 12x + 9**.
3. (5x - 1)² = (5x)² - 2 × (5x) × 1 + $1^{2}$ = **$25x^{2}$ - 10x + 1**.

#### C. Identité Remarquable n°3 : Produit d'une Somme par une Différence
Pour tous nombres réels a et b :  
**(a - b)(a + b) = $a^{2}$ - $b^{2}$**

*Démonstration algébrique :*  
(a - b)(a + b) = $a^{2}$ + ab - ba - $b^{2}$ = **$a^{2}$ - $b^{2}$** (les termes opposés +ab et -ba s'annulent !).

*Exemples types de développement :*
1. (x - 6)(x + 6) = $x^{2}$ - $6^{2}$ = **$x^{2}$ - 36**.
2. (4x - 5)(4x + 5) = (4x)² - $5^{2}$ = **$16x^{2}$ - 25**.
3. (7 + 2x)(7 - 2x) = $7^{2}$ - (2x)² = **49 - $4x^{2}$**.

#### D. Application au calcul mental rapide
- $101^{2}$ = (100 + 1)² = $100^{2}$ + 2 × 100 × 1 + $1^{2}$ = $10\,000$ + 200 + 1 = **$10\,201$**.
- $99^{2}$ = (100 - 1)² = $100^{2}$ - 2 × 100 × 1 + $1^{2}$ = $10\,000$ - 200 + 1 = **$9\,801$**.
- 52 × 48 = (50 + 2)(50 - 2) = $50^{2}$ - $2^{2}$ = $2\,500$ - 4 = **$2\,496$**.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD) – 3 Niveaux progressifs

### Niveau 1 : Socle & Automatismes (gammes)
1. On lance un dé équilibré à 6 faces numérotées de 1 à 6.  
   Calculer la probabilité des événements suivants :  
   a) A : « Obtenir le chiffre 4 ».  
   b) B : « Obtenir un nombre pair ».  
   c) C : « Obtenir un nombre strictement supérieur à 4 ».  
   d) D : « Obtenir un nombre inférieur ou égal à 6 ».  
2. Développer et réduire à l'aide des identités remarquables :  
   a) A = (x + 6)²  
   b) B = (x - 8)²  
   c) C = (x - 9)(x + 9)  
   d) D = (2x + 3)²  
   e) E = (3x - 5)²  
   f) F = (5x - 2)(5x + 2)  
3. Calculer astucieusement sans calculatrice :  
   a) $102^{2}$  
   b) $98^{2}$  
   c) 31 × 29  

### Niveau 2 : Entraînement & Consolidation (synthèse)
4. Développer, réduire et ordonner les expressions complexes suivantes :  
   a) G = (2x + 1)² + (3x - 2)²  
   b) H = (4x - 3)² - (2x + 5)(2x - 5)  
   c) I = 2(3x - 4)² - 3(x + 2)²  
5. Un sac opaque contient 15 billes rouges, 10 billes vertes et 5 billes jaunes.  
   On extrait au hasard une bille du sac.  
   a) Quel est le nombre total d'issues possibles ?  
   b) Calculer la probabilité de tirer une bille rouge.  
   c) Calculer la probabilité de tirer une bille qui ne soit pas jaune.  

### Niveau 3 : Approfondissement & Contextualisation gabonaise
6. **Problème : Agrandissement d'une plantation de manioc à Ntoum**  
Un planteur de Ntoum possède un champ de forme carrée de côté x (en mètres), avec x > 5.  
Pour augmenter sa production de manioc, il décide d'agrandir son terrain :
- Il augmente la longueur d'un côté de 4 mètres.
- Il augmente la longueur de l'autre côté de 4 mètres.
Le nouveau terrain est ainsi un grand carré de côté (x + 4) mètres.
a) Exprimer l'aire initiale A₁ du champ en fonction de x.  
b) Exprimer l'aire finale A₂ du champ agrandi en fonction de x. Développer et réduire cette expression.  
c) En déduire l'augmentation d'aire S = A₂ - A₁ gagnée par le planteur en fonction de x.  
d) Si le champ initial avait un côté x = 30 mètres, quelle est l'aire supplémentaire gagnée ?  
e) Pour fêter l'agrandissement, le planteur organise un tirage au sort parmi ses 25 ouvriers agricoles : 1 ouvrier gagne une prime de $50\,000$ FCFA, 4 ouvriers gagnent une prime de $20\,000$ FCFA, et les autres reçoivent un pagne souvenir.  
   Quelle est la probabilité qu'un ouvrier pris au hasard gagne une prime d'au moins $20\,000$ FCFA ?

---


## Solutions détaillées des Travaux Dirigés

### Exercice 1 (4 points)
Univers Ω = {1 ; 2 ; 3 ; 4 ; 5 ; 6}, soit N = 6 issues équiprobables.  
a) P(A) = **$\dfrac{1}{6}$** (1 pt)  
b) Nombres pairs = {2 ; 4 ; 6} => P(B) = $\dfrac{3}{6}$ = **$\dfrac{1}{2}$ = 0,5** (1 pt)  
c) Strictement supérieur à 4 = {5 ; 6} => P(C) = $\dfrac{2}{6}$ = **$\dfrac{1}{3}$** (1 pt)  
d) Inférieur ou égal à 6 = événement certain => P(D) = $\dfrac{6}{6}$ = **1** (1 pt)

### Exercice 2 (3 points)
a) A = $x^{2}$ + 12x + 36 (0,5 pt)  
b) B = $x^{2}$ - 16x + 64 (0,5 pt)  
c) C = $x^{2}$ - 81 (0,5 pt)  
d) D = $4x^{2}$ + 12x + 9 (0,5 pt)  
e) E = $9x^{2}$ - 30x + 25 (0,5 pt)  
f) F = $25x^{2}$ - 4 (0,5 pt)

### Exercice 3 (3 points)
a) $102^{2}$ = (100 + 2)² = $10\,000$ + 400 + 4 = **$10\,404$** (1 pt)  
b) $98^{2}$ = (100 - 2)² = $10\,000$ - 400 + 4 = **$9\,604$** (1 pt)  
c) 31 × 29 = (30 + 1)(30 - 1) = $30^{2}$ - $1^{2}$ = 900 - 1 = **899** (1 pt)

### Exercice 4 (4 points)
a) G = ($4x^{2}$ + 4x + 1) + ($9x^{2}$ - 12x + 4) = **$13x^{2}$ - 8x + 5** (1,5 pt)  
b) H = ($16x^{2}$ - 24x + 9) - ($4x^{2}$ - 25) = $16x^{2}$ - 24x + 9 - $4x^{2}$ + 25 = **$12x^{2}$ - 24x + 34** (1,5 pt)  
c) I = 2($9x^{2}$ - 24x + 16) - 3($x^{2}$ + 4x + 4) = $18x^{2}$ - 48x + 32 - $3x^{2}$ - 12x - 12 = **$15x^{2}$ - 60x + 20** (1 pt)

### Exercice 5 (2 points)
a) Total N = 15 + 10 + 5 = **30 billes**. (0,5 pt)  
b) P(Rouge) = $\dfrac{15}{30}$ = **$\dfrac{1}{2}$ = 0,5**. (0,75 pt)  
c) Billes non jaunes = 15 + 10 = 25 billes => P(Non jaune) = $\dfrac{25}{30}$ = **$\dfrac{5}{6}$**. (0,75 pt)

### Exercice 6 (4 points)
a) Aire initiale : A₁ = **$x^{2}$ m²**. (0,5 pt)  
b) Aire finale : A₂ = (x + 4)² = **$x^{2}$ + 8x + 16 m²**. (1 pt)  
c) Augmentation d'aire : S = A₂ - A₁ = ($x^{2}$ + 8x + 16) - $x^{2}$ = **8x + 16 m²**. (1 pt)  
d) Pour x = 30 m : S = 8 × 30 + 16 = 240 + 16 = **256 m²**. (0,75 pt)  
e) Ouvriers gagnant ≥ $20\,000$ FCFA : 1 + 4 = 5 ouvriers sur 25.  
   P = $\dfrac{5}{25}$ = **$\dfrac{1}{5}$ = 0,20 (soit 20 %)**. (0,75 pt)

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### ❓ Mini-Quiz interactif PhiloPocket (8 QCM)

**Question 1 :** Quel est le développement correct de l'expression (2x + 5)² ?  
A. $4x^{2}$ + 25  
B. $4x^{2}$ + 10x + 25  
C. $4x^{2}$ + 20x + 25  
D. $2x^{2}$ + 20x + 25  
*Réponse correcte :* C  
*Explication :* (a+b)² = $a^{2}$ + 2ab + $b^{2}$ => (2x)² + 2 × (2x) × 5 + $5^{2}$ = $4x^{2}$ + 20x + 25.

**Question 2 :** Quel est le résultat développé de (3x - 4)² ?  
A. $9x^{2}$ - 16  
B. $9x^{2}$ - 24x + 16  
C. $9x^{2}$ - 12x + 16  
D. $9x^{2}$ + 24x - 16  
*Réponse correcte :* B  
*Explication :* (a-b)² = $a^{2}$ - 2ab + $b^{2}$ => (3x)² - 2 × (3x) × 4 + $4^{2}$ = $9x^{2}$ - 24x + 16.

**Question 3 :** Quelle expression est égale à (7x - 3)(7x + 3) ?  
A. $49x^{2}$ - 9  
B. $49x^{2}$ + 9  
C. $49x^{2}$ - 42x - 9  
D. $14x^{2}$ - 9  
*Réponse correcte :* A  
*Explication :* (a-b)(a+b) = $a^{2}$ - $b^{2}$ => (7x)² - $3^{2}$ = $49x^{2}$ - 9.

**Question 4 :** Dans une expérience aléatoire où toutes les issues sont équiprobables, comment calcule-t-on la probabilité d'un événement A ?  
A. P(A) = Total des issues / Issues favorables  
B. P(A) = Nombre d'issues favorables / Nombre total d'issues  
C. P(A) = Issues favorables × 100  
D. P(A) = 1 - Issues favorables  
*Réponse correcte :* B  
*Explication :* C'est la définition fondamentale de Laplace : P(A) = issues favorables / issues possibles.

**Question 5 :** Une urne contient 4 boules vertes, 6 boules bleues et 10 boules rouges. Quelle est la probabilité de tirer une boule verte ?  
A. $\dfrac{4}{16}$  
B. $\dfrac{4}{20}$ = 0,2  
C. $\dfrac{6}{20}$ = 0,3  
D. $\dfrac{10}{20}$ = 0,5  
*Réponse correcte :* B  
*Explication :* Total des boules = 4 + 6 + 10 = 20. P(Verte) = $\dfrac{4}{20}$ = $\dfrac{1}{5}$ = 0,20.

**Question 6 :** Quelle est la probabilité d'un événement certain ?  
A. 0  
B. 0,5  
C. 1  
D. 100  
*Réponse correcte :* C  
*Explication :* Un événement certain se réalise toujours, sa probabilité vaut exactement 1 (ou 100 %).

**Question 7 :** Quelle est la valeur du calcul mental 51 × 49 en utilisant l'identité remarquable (a+b)(a-b) ?  
A. $2\,499$  
B. $2\,501$  
C. $2\,500$  
D. $2\,490$  
*Réponse correcte :* A  
*Explication :* (50 + 1)(50 - 1) = $50^{2}$ - $1^{2}$ = $2\,500$ - 1 = 2 499.

**Question 8 :** Si on développe -(x - 3)², quelle expression exacte obtient-on ?  
A. -$x^{2}$ - 9  
B. -$x^{2}$ + 6x - 9  
C. -$x^{2}$ - 6x - 9  
D. $x^{2}$ - 6x + 9  
*Réponse correcte :* B  
*Explication :* -(x - 3)² = -($x^{2}$ - 6x + 9) = -$x^{2}$ + 6x - 9 (le signe moins s'applique à tous les termes).


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.