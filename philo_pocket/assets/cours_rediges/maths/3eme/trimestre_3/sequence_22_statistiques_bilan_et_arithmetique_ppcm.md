# Séquence 22 : Arithmétique (PPCM) et Bilan de Statistiques

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 27 (Séquences 44 et 45)  
**Domaines :** Arithmétique & Nombres / Organisation et gestion de données (Statistiques)  
**Références IPN Gabon :** Programme officiel 2026-2027 – PPCM et problèmes de périodicité/synchronisation, séries statistiques continues (classes, effectifs cumulés, moyenne pondérée, médiane, étendue et diagrammes).

---

## I. Situation-problème contextualisée (Gabon)

À Makokou (province de l'Ogooué-Ivindo), un centre hospitalier régional et un complexe forestier gèrent deux aspects clés de leurs opérations :

1. **La ronde de surveillance et la navette médicale (Arithmétique - PPCM) :**
   Deux véhicules tout-terrain partent ensemble du centre de Makokou à 6h00 du matin :
   - Le véhicule A effectue une tournée de contrôle sanitaire des postes forestiers qui dure exactement 45 minutes par boucle.
   - Le véhicule B assure une navette de transport des personnels soignants vers l'hôpital de district qui dure exactement 60 minutes par boucle.
   Le chef de parc souhaite savoir au bout de combien de temps les deux véhicules se retrouveront simultanément au point de départ pour la première fois, et à quelle heure exacte cela se produira.

2. **Étude statistique des naissances (Statistiques) :**
   La maternité du centre hospitalier de Makokou a enregistré la masse à la naissance (en kg) de 80 nouveau-nés au cours d'un trimestre. Les données ont été regroupées en classes de masses :
   - Classe [2,0 ; 2,5[ : 8 bébés
   - Classe [2,5 ; 3,0[ : 24 bébés
   - Classe [3,0 ; 3,5[ : 32 bébés
   - Classe [3,5 ; 4,0[ : 12 bébés
   - Classe [4,0 ; 4,5[ : 4 bébés

**Défis posés aux élèves de 3ème :**
- Calculer le PPCM des durées 45 et 60 pour déterminer l'heure de synchronisation des deux véhicules.
- Dresser le tableau complet des effectifs et fréquences cumulés croissants, calculer la masse moyenne des nouveau-nés et déterminer la classe médiane.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Le PPCM (Plus Petit Commun Multiple)

#### 1. Définition
Le **PPCM** de deux entiers naturels non nuls a et b, noté PPCM(a ; b), est le plus petit entier naturel non nul qui est multiple à la fois de a et de b.

#### 2. Détermination par décomposition en facteurs premiers
Pour calculer le PPCM de deux entiers naturels a et b :
1. On décompose chaque nombre en produit de facteurs premiers.
2. Le PPCM est le produit de **tous les facteurs premiers** (communs et non communs) figurant dans les décompositions, affectés chacun de son **plus grand exposant**.

*Exemple didactique (le problème de Makokou) :*
- 45 = 9 × 5 = $3^{2}$ × 5.
- 60 = 4 × 15 = $2^{2}$ × 3 × 5.
Facteurs présents : 2, 3 et 5.
Plus grands exposants respectifs : 2 pour le facteur 2, 2 pour le facteur 3, 1 pour le facteur 5.
**PPCM(45 ; 60) = $2^{2}$ × $3^{2}$ × 5 = 4 × 9 × 5 = 180**.
Les deux véhicules se retrouveront donc après 180 minutes (soit 3 heures), c'est-à-dire à 9h00 du matin.

#### 3. Relation fondamentale entre PGCD et PPCM
Pour tous entiers naturels non nuls a et b :
**PGCD(a ; b) × PPCM(a ; b) = a × b**

*Vérification :*
PGCD(45 ; 60) = 15.
15 × 180 = 2 700.
45 × 60 = 2 700. La propriété est vérifiée !

---

### B. Bilan de Statistiques : Séries continues et caractéristiques

#### 1. Vocabulaire des données groupées en classes
Lorsque le caractère étudié est quantitatif continu (masse, taille, durée), on regroupe les données en intervalles semi-ouverts appelés **classes**, notés [a ; b[.
- L'**amplitude** de la classe [a ; b[ est la différence : **L = b - a**.
- Le **centre** de la classe [a ; b[ est la demi-somme : **c = (a + b) / 2**.

#### 2. Effectifs Cumulés Croissants (ECC) et Fréquences Cumulées (FCC)
- L'**effectif cumulé croissant** d'une valeur ou d'une classe est la somme des effectifs de cette classe et de toutes les classes précédentes.
- La **fréquence** d'une classe est le rapport : f = (effectif / Effectif total).
- La **fréquence cumulée croissante** est la somme des fréquences de la classe et des classes précédentes.

#### 3. Moyenne pondérée d'une série groupée en classes
Pour calculer la moyenne d'une série groupée en classes :
On multiplie le **centre de chaque classe** (ci) par l'**effectif correspondant** (ni), on additionne tous ces produits, puis on divise par l'effectif total N :
**Moyenne = (Σ ni × ci) / N = ($n_1$ × c1 + $n_2$ × c2 + ... + nk × ck) / N**

#### 4. Médiane et Classe médiane
- La **médiane** d'une série statistique est une valeur qui partage la population ordonnée en deux groupes de même effectif : 50% des individus ont une valeur inférieure ou égale à la médiane et 50% ont une valeur supérieure ou égale.
- Pour une série groupée en classes, la **classe médiane** est la première classe dont l'effectif cumulé croissant atteint ou dépasse la moitié de l'effectif total ($\dfrac{N}{2}$).

#### 5. Étendue
L'**étendue** d'une série est la différence entre la plus grande valeur et la plus petite valeur de la série :
**Étendue = Valeur maximale - Valeur minimale**

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
1. Décomposer 24 et 36 en produit de facteurs premiers.
2. En déduire PPCM(24 ; 36).
3. Vérifier que PGCD(24 ; 36) × PPCM(24 ; 36) = 24 × 36.

#### Exercice 1.2
Soit la classe [10 ; 16[ :
1. Déterminer son amplitude.
2. Déterminer son centre.

---

### Niveau 2 : Entraînement et calculs statistiques (6 points)

#### Exercice 2.1 : Problème d'engrenage
Une roue dentée A de 28 dents engrène avec une roue B de 42 dents.
1. Calculer le PPCM de 28 et 42.
2. Combien de tours complets chaque roue doit-elle effectuer avant que les dents initialement en contact ne se retrouvent à nouveau en contact pour la première fois ?

#### Exercice 2.2 : Étude statistique des notes
Les notes obtenues à un devoir de mathématiques par 30 élèves d'une classe de 3ème à Oyem sont résumées ci-dessous :
- Note 8 : 4 élèves
- Note 10 : 8 élèves
- Note 12 : 10 élèves
- Note 15 : 6 élèves
- Note 18 : 2 élèves
1. Déterminer la moyenne pondérée de la classe.
2. Déterminer la note médiane.
3. Déterminer l'étendue des notes.

---

### Niveau 3 : Approfondissement et modélisation complexe (10 points)

#### Exercice 3.1 : Étude complète des naissances à l'hôpital de Makokou
Reprenons les données de la situation-problème des 80 nouveau-nés :
- [2,0 ; 2,5[ : 8 bébés
- [2,5 ; 3,0[ : 24 bébés
- [3,0 ; 3,5[ : 32 bébés
- [3,5 ; 4,0[ : 12 bébés
- [4,0 ; 4,5[ : 4 bébés

1. Recopier et compléter le tableau suivant :
   - Colonne 1 : Classes de masses (en kg)
   - Colonne 2 : Centres de classes ci
   - Colonne 3 : Effectifs ni
   - Colonne 4 : Effectifs cumulés croissants (ECC)
   - Colonne 5 : Produits ni × ci
2. Calculer la masse moyenne d'un nouveau-né dans cette maternité.
3. Déterminer la classe médiane en justifiant clairement votre démarche.
4. Calculer le pourcentage de nouveau-nés ayant une masse strictement inférieure à 3,0 kg.
5. Déterminer l'étendue de cette distribution statistique.

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
1. 24 = $2^{3}$ × 3 et 36 = $2^{2}$ × $3^{2}$.
2. PPCM(24 ; 36) = $2^{3}$ × $3^{2}$ = 8 × 9 = **72**.
3. PGCD(24 ; 36) = $2^{2}$ × 3 = 12.
   PGCD × PPCM = 12 × 72 = 864.
   24 × 36 = 864. La relation est exacte.

### Solution 1.2
1. Amplitude : L = 16 - 10 = **6**.
2. Centre : c = (10 + 16) / 2 = $\dfrac{26}{2}$ = **13**.

### Solution 2.1
1. 28 = $2^{2}$ × 7 et 42 = 2 × 3 × 7.
   PPCM(28 ; 42) = $2^{2}$ × 3 × 7 = 4 × 3 × 7 = **84 dents**.
2. Nombre de tours :
   Roue A : 84 ÷ 28 = **3 tours**.
   Roue B : 84 ÷ 42 = **2 tours**.

### Solution 2.2
1. Moyenne pondérée :
   M = (4×8 + 8×10 + 10×12 + 6×15 + 2×18) / 30
   M = (32 + 80 + 120 + 90 + 36) / 30 = $\dfrac{358}{30}$ ≈ **11,93 / 20**.
2. Médiane :
   Effectif total N = 30. $\dfrac{N}{2}$ = 15.
   Effectifs cumulés :
   - Jusqu'à 8 : 4 élèves
   - Jusqu'à 10 : 4 + 8 = 12 élèves
   - Jusqu'à 12 : 12 + 10 = 22 élèves.
   Le 15ème et le 16ème élève ont tous deux la note 12.
   La note médiane est donc **$\dfrac{12}{20}$**.
3. Étendue : E = 18 - 8 = **10 points**.

### Solution 3.1
1. Tableau statistique complet :
   - Classe [2,0 ; 2,5[ : Centre = 2,25 | ni = 8  | ECC = 8  | ni × ci = 8 × 2,25 = 18,0
   - Classe [2,5 ; 3,0[ : Centre = 2,75 | ni = 24 | ECC = 32 | ni × ci = 24 × 2,75 = 66,0
   - Classe [3,0 ; 3,5[ : Centre = 3,25 | ni = 32 | ECC = 64 | ni × ci = 32 × 3,25 = 104,0
   - Classe [3,5 ; 4,0[ : Centre = 3,75 | ni = 12 | ECC = 76 | ni × ci = 12 × 3,75 = 45,0
   - Classe [4,0 ; 4,5[ : Centre = 4,25 | ni = 4  | ECC = 80 | ni × ci = 4 × 4,25 = 17,0
   - Total : Effectif = 80 | Somme ni × ci = 250,0.

2. Masse moyenne :
   Moyenne = $\dfrac{250{,}0}{80}$ = **3,125 kg** (soit environ 3 kg et 125 g).

3. Classe médiane :
   Effectif total N = 80. La moitié de l'effectif est $\dfrac{N}{2}$ = 40.
   En regardant la colonne des ECC :
   - Pour [2,0 ; 2,5[, ECC = 8 < 40.
   - Pour [2,5 ; 3,0[, ECC = 32 < 40.
   - Pour [3,0 ; 3,5[, ECC = 64 ≥ 40.
   La classe médiane est donc la classe **[3,0 ; 3,5[**.

4. Pourcentage < 3,0 kg :
   Nombre de nouveau-nés concernés : 8 + 24 = 32 bébés.
   Pourcentage = ($\dfrac{32}{80}$) × 100 = **40%**.

5. Étendue :
   Étendue = 4,5 - 2,0 = **2,5 kg**.

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
Quel est le PPCM des nombres 12 et 18 ?  
- A) 6  
- B) 24  
- C) 36  
- D) 72  
*Réponse correcte :* C  
*Explication :* 12 = $2^{2}$ × 3 et 18 = 2 × $3^{2}$. PPCM = $2^{2}$ × $3^{2}$ = 4 × 9 = 36.

**Question 2 :**  
Sachant que PGCD(a ; b) = 6 et a × b = 540, quelle est la valeur de PPCM(a ; b) ?  
- A) 30  
- B) 60  
- C) 90  
- D) 120  
*Réponse correcte :* C  
*Explication :* On utilise la formule PGCD × PPCM = a × b. Donc PPCM = (a × b) / PGCD = $\dfrac{540}{6}$ = 90.

**Question 3 :**  
Dans une série statistique continue, quel est le centre de la classe [15 ; 25[ ?  
- A) 10  
- B) 18  
- C) 20  
- D) 22  
*Réponse correcte :* C  
*Explication :* Le centre est c = (15 + 25) / 2 = $\dfrac{40}{2}$ = 20.

**Question 4 :**  
Si l'effectif total d'une série statistique est N = 50, quel rang de l'effectif cumulé permet d'identifier la classe médiane ?  
- A) 20  
- B) 25  
- C) 30  
- D) 50  
*Réponse correcte :* B  
*Explication :* La médiane sépare la série ordonnée en deux groupes d'égal effectif, correspondant à $\dfrac{N}{2}$ = $\dfrac{50}{2}$ = 25.

**Question 5 :**  
Trois lampes clignotent respectivement toutes les 4 secondes, toutes les 6 secondes et toutes les 8 secondes. Si elles s'allument ensemble, au bout de combien de secondes se rallumeront-elles simultanément ?  
- A) 12 secondes  
- B) 18 secondes  
- C) 24 secondes  
- D) 48 secondes  
*Réponse correcte :* C  
*Explication :* On cherche PPCM(4 ; 6 ; 8). 4 = $2^{2}$, 6 = 2 × 3, 8 = $2^{3}$. Le PPCM est $2^{3}$ × 3 = 8 × 3 = 24 secondes.

**Question 6 :**  
Quelle est l'étendue de la série de données { 3 ; 7 ; 12 ; 15 ; 24 ; 31 } ?  
- A) 15  
- B) 28  
- C) 31  
- D) 34  
*Réponse correcte :* B  
*Explication :* Étendue = Valeur maximale - Valeur minimale = 31 - 3 = 28.

**Question 7 :**  
Si les effectifs cumulés croissants successifs de quatre classes sont 5, 17, 32 et 40, quel est l'effectif de la troisième classe ?  
- A) 12  
- B) 15  
- C) 17  
- D) 32  
*Réponse correcte :* B  
*Explication :* L'effectif d'une classe est la différence entre son ECC et l'ECC précédent : 32 - 17 = 15.

**Question 8 :**  
Un diagramme circulaire représente une population de 120 élèves où 30 d'entre eux pratiquent le football. Quel est l'angle en degrés du secteur circulaire correspondant ?  
- A) 60°  
- B) 75°  
- C) 90°  
- D) 120°  
*Réponse correcte :* C  
*Explication :* La proportion est de $\dfrac{30}{120}$ = $\dfrac{1}{4}$. L'angle correspondant est ($\dfrac{1}{4}$) × 360° = 90°.
