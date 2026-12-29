# SÉQUENCE 5 : PROBABILITÉS COMPOSÉES ET RÉCIPROQUE DU THÉORÈME DE PYTHAGORE

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 1er Trimestre  
**Palier 2 :** Probabilités, Réciproque de Pythagore, Équations/Inéquations, Translations, Thalès, Statistiques et Pyramides (Semaines 6 à 10)  
**Semaine de l'année :** Semaine 6 (Semaine 6 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Comprendre et utiliser la notion d'événement contraire** : pour tout événement A, son contraire noté Ā vérifie P(Ā) = 1 - P(A).
2. **Construire et exploiter un arbre pondéré de probabilités** pour modéliser une expérience aléatoire à deux épreuves successives indépendantes.
3. **Calculer la probabilité d'une issue composée** en multipliant les probabilités rencontrées le long du chemin sur l'arbre pondéré.
4. **Énoncer avec précision la réciproque du théorème de Pythagore** : dans un triangle ABC, si le carré du plus grand côté est égal à la somme des carrés des deux autres côtés ($BC^{2}$ = $AB^{2}$ + $AC^{2}$), alors le triangle ABC est rectangle en A.
5. **Démontrer qu'un triangle n'est pas rectangle** en utilisant la contraposée du théorème de Pythagore ($BC^{2}$ ≠ $AB^{2}$ + $AC^{2}$).
6. **Résoudre des situations d'expertise industrielle et de maçonnerie** au Gabon (règle des maçons 3-4-5 pour l'équerre d'un bâtiment à Mouila, contrôle qualité de fûts d'huile de palme à Mouila-Bifoun).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le contrôle d'orthogonalité d'une fondation de maison à Mouila (technique du 3-4-5) et un tirage successif avec remise dans une boîte de craies bicolores. | Mesure et compare les carrés des longueurs. Trace un schéma en arbre pour dénombrer les tirages consécutifs. | Corde à nœuds, équerre, jetons bicolores, ardoise. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre la réciproque de Pythagore et formalise la règle de rédaction en 3 étapes. Expose les règles de calcul sur l'arbre de probabilités (somme des branches issues d'un nœud = 1, produit sur un chemin). | Rédige rigoureusement les démonstrations de perpendicularité. Complète les arbres pondérés et applique P(Ā) = 1 - P(A). | Cahier de cours : modèle de rédaction type BEPC, schémas d'arbres. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose une batterie d'exercices : triangles donnés par 3 mesures entières ou avec radicaux (ex: 3$\sqrt{2}$, $\sqrt{14}$, 4), tirages de pièces de monnaie ou de boules. | Teste l'égalité de Pythagore membre à membre sans anticiper l'égalité. Calcule les probabilités composées. | Fiche de TD niveaux 1 et 2. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet l'évaluation du pontage d'une barge fluviale sur la Ngounié et le mini-quiz PhiloPocket. | Mobilise réciproque de Pythagore et arbre de probabilités pour valider la sécurité du franchissement. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : GÉOMÉTRIE : LA RÉCIPROQUE DU THÉORÈME DE PYTHAGORE ET SA CONTRAPOSÉE

### 1. Situation-problème introductive (Contexte gabonais)
À **Mouila**, un maître-maçon construit les fondations d'un dispensaire de santé.
Pour s'assurer que l'angle entre le mur nord et le mur est est parfaitement droit (90°), il plante trois piquets A, B et C :
- De A à B, le long du mur nord, il mesure exactement AB = 4,8 m.
- De A à C, le long du mur est, il mesure exactement AC = 3,6 m.
- En tendant un ruban d'acier en diagonale de B à C, il lit BC = 6,0 m.
1. Quel est le côté le plus long de ce triangle de piquets ?
2. Calculer séparément le carré de BC d'une part, et la somme $AB^{2}$ + $AC^{2}$ d'autre part.
3. Les deux résultats sont-ils égaux ? Que peut-on conclure sur l'angle $\widehat{BAC}$ et la perpendicularité des deux murs ?

---

### 2. Cours magistral et protocole de rédaction officiel BEPC

#### A. Énoncé de la réciproque du théorème de Pythagore
Dans un triangle ABC, si le carré de la longueur du plus long côté est égal à la somme des carrés des longueurs des deux autres côtés, alors ce triangle est un **triangle rectangle**.
L'angle droit est situé au sommet opposé au plus long côté (qui devient l'hypoténuse).

#### B. Protocole de rédaction rigoureux en 3 étapes (Exigence IPN Gabon)
Pour prouver qu'un triangle ABC est rectangle :
1. **Étape 1 :** Identifier le plus grand côté et calculer son carré de façon **isolée** :  
   $BC^{2}$ = $6^{2}$ = **36**.
2. **Étape 2 :** Calculer la somme des carrés des deux autres côtés de façon **isolée** :  
   $AB^{2}$ + $AC^{2}$ = 4,$8^{2}$ + 3,$6^{2}$ = 23,04 + 12,96 = **36**.
3. **Étape 3 :** Constater l'égalité et conclure en citant le théorème :  
   On constate que **$BC^{2}$ = $AB^{2}$ + $AC^{2}$**.  
   Donc, d'après la **réciproque du théorème de Pythagore**, le triangle ABC est rectangle en A.

#### C. Démontrer qu'un triangle n'est pas rectangle (Contraposée)
Si, après calculs isolés, le carré du plus grand côté **n'est pas égal** à la somme des carrés des deux autres côtés :
- *Exemple :* Triangle RST avec RS = 5 cm, ST = 7 cm et RT = 8 cm.
  - Le plus grand côté est [RT] : $RT^{2}$ = $8^{2}$ = **64**.
  - Somme des deux autres carrés : $RS^{2}$ + $ST^{2}$ = $5^{2}$ + $7^{2}$ = 25 + 49 = **74**.
  - Comme 64 ≠ 74, on a **$RT^{2}$ ≠ $RS^{2}$ + $ST^{2}$**.
  - Si le triangle était rectangle, l'égalité de Pythagore serait vérifiée. Comme elle ne l'est pas, le triangle RST **n'est pas rectangle** (contraposée de Pythagore).

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : PROBABILITÉS COMPOSÉES ET ARBRES PONDÉRÉS

### 1. Situation-problème introductive (Contexte gabonais)
À l'usine de conditionnement d'huile de palme de **Kango**, un contrôle qualité automatique inspecte les bouteilles produites :
- 95 % des bouteilles ont un niveau de remplissage conforme (événement C) et 5 % sont non conformes (événement C̄).
- Parmi les bouteilles conformes, 98 % ont un bouchon hermétique parfait (événement B).
- Parmi les bouteilles non conformes, 40 % ont néanmoins un bouchon hermétique (événement B).
1. Quelle est la probabilité qu'une bouteille tirée au hasard soit non conforme en remplissage (P(C̄)) ?
2. Comment modéliser cette suite de deux étapes successives par un arbre de probabilités ?
3. Quelle est la probabilité qu'une bouteille soit à la fois conforme en remplissage et munie d'un bouchon parfait ?

---

### 2. Cours magistral : Arbres et calculs de probabilités

#### A. Événement contraire
- Soit A un événement d'un univers Ω. L'**événement contraire** de A, noté **Ā** (ou non-A), est composé de toutes les issues de Ω qui ne réalisent pas A.
- **Propriété fondamentale :**
  **P(Ā) = 1 - P(A)**  ou  **P(A) + P(Ā) = 1**
  *Exemple :* Si la probabilité qu'il pleuve à Lambaréné aujourd'hui est P(P) = 0,35, alors la probabilité qu'il ne pleuve pas est P(P̄) = 1 - 0,35 = 0,65.

#### B. Expérience aléatoire à deux épreuves et arbre pondéré
Un **arbre de probabilités** (ou arbre pondéré) est un schéma représentant tous les chemins possibles d'une suite d'épreuves aléatoires :
- Chaque embranchement représente une issue d'une épreuve.
- Sur chaque branche, on inscrit la probabilité correspondante.

#### C. Les deux règles fondamentales de calcul sur un arbre
1. **Règle 1 (Somme à chaque nœud) :**
   La somme des probabilités affectées aux branches issues d'un même nœud est toujours égale à **1**.
2. **Règle 2 (Produit le long d'un chemin) :**
   La probabilité de l'issue associée à un chemin complet est égale au **produit** des probabilités inscrites sur les branches de ce chemin.
   *Exemple :* Si on lance une pièce équilibrée deux fois de suite :
   P(Pile puis Pile) = ($\dfrac{1}{2}$) × ($\dfrac{1}{2}$) = $\dfrac{1}{4}$ = 0,25.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Applications immédiates
1. Soit un triangle KLM dont les mesures sont : KL = 9 cm, LM = 12 cm et KM = 15 cm.
   Démontrer que KLM est un triangle rectangle et préciser le sommet de l'angle droit.
2. Soit un triangle DEF avec DE = 7 cm, EF = 8 cm et DF = 11 cm. Le triangle DEF est-il rectangle ? Justifier.
3. Dans une boîte se trouvent 12 stylos bleus et 8 stylos noirs. On tire un stylo au hasard.
   a. Quelle est la probabilité d'obtenir un stylo bleu ?
   b. En utilisant la formule de l'événement contraire, calculer la probabilité d'obtenir un stylo qui n'est pas bleu.

### Niveau 2 : Expérience à deux épreuves et triangles avec radicaux
1. Un sac contient 3 billes rouges et 2 billes vertes. On tire successivement deux billes en remettant la première bille tirée dans le sac avant le second tirage (tirage avec remise).
   a. Construire l'arbre pondéré complet de cette expérience à deux épreuves.
   b. Calculer la probabilité de tirer deux billes rouges (R ; R).
   c. Calculer la probabilité de tirer deux billes de couleurs différentes.
2. Soit un triangle ABC tel que AB = 2$\sqrt{5}$ cm, AC = 4 cm et BC = 6 cm.
   Le triangle ABC est-il rectangle ?

### Niveau 3 : Problème de navigation côtière et télécommunications
Au large de **Port-Gentil**, une plate-forme pétrolière P communique par radio avec deux balises côtières A et B.
Sur la carte maritime du SHOM :
- PA = 24 km
- PB = 32 km
- AB = 40 km
1. Prouver que les trois points A, B et P forment un triangle rectangle en P.
2. Les communications radio entre P et la terre subissent des interférences selon deux étapes :
   - Étape 1 : Le signal traverse la zone orageuse côtière avec une probabilité de réussite de 0,9.
   - Étape 2 : Si le signal traverse la zone orageuse, le récepteur à terre le décode correctement avec une probabilité de 0,95.
   Si le signal ne traverse pas la zone, le décodage échoue à coup sûr (probabilité 0).
   a. Dresser l'arbre pondéré modélisant la transmission du signal.
   b. Calculer la probabilité que le message radio soit parfaitement transmis et décodé.
   c. En déduire la probabilité que la transmission échoue.

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. Le plus long côté est KM = 15 cm.
   - KM² = $15^{2}$ = 225.
   - $KL^{2}$ + $LM^{2}$ = $9^{2}$ + $12^{2}$ = 81 + 144 = 225.
   On constate que KM² = $KL^{2}$ + $LM^{2}$.
   D'après la réciproque du théorème de Pythagore, le triangle KLM est rectangle en L.
2. Le plus grand côté est DF = 11 cm.
   - $DF^{2}$ = $11^{2}$ = 121.
   - $DE^{2}$ + $EF^{2}$ = $7^{2}$ + $8^{2}$ = 49 + 64 = 113.
   Comme 121 ≠ 113, $DF^{2}$ ≠ $DE^{2}$ + $EF^{2}$.
   Le triangle DEF n'est pas rectangle.
3. 
   a. Effectif total = 12 + 8 = 20 stylos. P(Bleu) = $\dfrac{12}{20}$ = $\dfrac{3}{5}$ = 0,6.
   b. P(Non-Bleu) = 1 - P(Bleu) = 1 - 0,6 = 0,4 (ou $\dfrac{8}{20}$ = $\dfrac{2}{5}$).

### Niveau 2
1. 
   a. Total de billes = 3 + 2 = 5.
      - P(R) = $\dfrac{3}{5}$ = 0,6 et P(V) = $\dfrac{2}{5}$ = 0,4 à chaque tirage (avec remise).
      - L'arbre a 4 branches terminales : (R;R), (R;V), (V;R), (V;V).
   b. P(R ; R) = ($\dfrac{3}{5}$) × ($\dfrac{3}{5}$) = $\dfrac{9}{25}$ = 0,36.
   c. Les issues de couleurs différentes sont (R ; V) et (V ; R) :
      P(R ; V) = ($\dfrac{3}{5}$) × ($\dfrac{2}{5}$) = $\dfrac{6}{25}$ = 0,24.
      P(V ; R) = ($\dfrac{2}{5}$) × ($\dfrac{3}{5}$) = $\dfrac{6}{25}$ = 0,24.
      P(Différentes) = $\dfrac{6}{25}$ + $\dfrac{6}{25}$ = $\dfrac{12}{25}$ = 0,48.
2. Le plus grand côté est BC = 6 cm.
   - $BC^{2}$ = $6^{2}$ = 36.
   - $AB^{2}$ + $AC^{2}$ = (2$\sqrt{5}$)² + $4^{2}$ = (4 × 5) + 16 = 20 + 16 = 36.
   Comme $BC^{2}$ = $AB^{2}$ + $AC^{2}$, d'après la réciproque du théorème de Pythagore, ABC est un triangle rectangle en A.

### Niveau 3
1. Le plus grand côté est AB = 40 km.
   - $AB^{2}$ = $40^{2}$ = 1 600.
   - $PA^{2}$ + $PB^{2}$ = $24^{2}$ + $32^{2}$ = 576 + $1\,024$ = 1 600.
   On constate que $AB^{2}$ = $PA^{2}$ + $PB^{2}$. D'après la réciproque du théorème de Pythagore, le triangle APB est rectangle en P.
2. 
   a. Arbre pondéré :
      - Nœud 1 : Traversée réussie T (0,9) ou Échec T̄ (0,1).
      - Depuis T : Décodé D (0,95) ou Non-décodé D̄ (0,05).
      - Depuis T̄ : Échec direct (probabilité 1 de non-décodage).
   b. P(Réussite complète) = P(T) × P(D) = 0,9 × 0,95 = 0,855 (soit 85,5 %).
   c. Événement contraire : P(Échec) = 1 - P(Réussite complète) = 1 - 0,855 = 0,145 (soit 14,5 %).

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Si les côtés d'un triangle mesurent 6 cm, 8 cm et 10 cm, quelle est la nature de ce triangle ?  
A. Triangle quelconque  
B. Triangle rectangle  
C. Triangle isocèle  
D. Triangle équilatéral  
*Réponse correcte :* B  
*Explication :* $10^{2}$ = 100 et $6^{2}$ + $8^{2}$ = 36 + 64 = 100. Comme $10^{2}$ = $6^{2}$ + $8^{2}$, le triangle est rectangle.

**Question 2 :** Si la probabilité d'un événement A est 0,73, quelle est la probabilité de son événement contraire Ā ?  
A. 0,73  
B. 0,37  
C. 0,27  
D. -0,27  
*Réponse correcte :* C  
*Explication :* P(Ā) = 1 - P(A) = 1 - 0,73 = 0,27.

**Question 3 :** Dans un arbre de probabilités, comment calcule-t-on la probabilité de l'événement associé à un chemin complet ?  
A. En faisant la somme des probabilités du chemin  
B. En faisant le produit des probabilités du chemin  
C. En prenant la moyenne des probabilités  
D. En soustrayant la plus petite de la plus grande  
*Réponse correcte :* B  
*Explication :* D'après la règle du produit, la probabilité d'un chemin complet est le produit des probabilités portées par chaque branche de ce chemin.

**Question 4 :** Pour prouver qu'un triangle n'est pas rectangle, quelle propriété utilise-t-on ?  
A. La réciproque de Thalès  
B. La réciproque de Pythagore  
C. La contraposée du théorème de Pythagore  
D. La symétrie centrale  
*Réponse correcte :* C  
*Explication :* Lorsque le carré du plus grand côté est différent de la somme des deux autres carrés, on utilise la contraposée de Pythagore pour affirmer que le triangle n'est pas rectangle.

**Question 5 :** On tire deux fois de suite avec remise une carte d'un jeu où P(Cœur) = 0,25. Quelle est la probabilité d'obtenir deux Cœurs consécutifs ?  
A. 0,50  
B. 0,25  
C. 0,0625  
D. 0,125  
*Réponse correcte :* C  
*Explication :* P(Cœur puis Cœur) = 0,25 × 0,25 = 0,0625 (soit $\dfrac{1}{16}$).

**Question 6 :** Soit un triangle de côtés 5 cm, 12 cm et 14 cm. Quelle égalité permet de savoir s'il est rectangle ?  
A. $14^{2}$ = 196 et $5^{2}$ + $12^{2}$ = 169  
B. $14^{2}$ = 169 et $5^{2}$ + $12^{2}$ = 196  
C. 14 + 12 = 26 et $5^{2}$ = 25  
D. $12^{2}$ = 144 et 5 × 14 = 70  
*Réponse correcte :* A  
*Explication :* $14^{2}$ = 196 et $5^{2}$ + $12^{2}$ = 25 + 144 = 169. Comme 196 ≠ 169, le triangle n'est pas rectangle.

**Question 7 :** Quelle est la somme des probabilités des branches issues d'un même nœud dans un arbre pondéré ?  
A. 0  
B. Toujours 1  
C. 0,5  
D. Dépend du nombre de branches  
*Réponse correcte :* B  
*Explication :* Les événements issus d'un même nœud forment une partition des issues possibles, leur somme vaut toujours exactement 1.

**Question 8 :** Un triangle ABC a pour côtés AB = $\sqrt{7}$ cm, AC = 3 cm et BC = 4 cm. Est-il rectangle ?  
A. Non, car $\sqrt{7}$ n'est pas entier  
B. Oui, rectangle en A  
C. Oui, rectangle en B  
D. Oui, rectangle en C  
*Réponse correcte :* B  
*Explication :* Le plus grand côté est BC = 4 ($4^{2}$ = 16). $AB^{2}$ + $AC^{2}$ = ($\sqrt{7}$)² + $3^{2}$ = 7 + 9 = 16. Donc $BC^{2}$ = $AB^{2}$ + $AC^{2}$ : le triangle est rectangle en A.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.
