# SÉQUENCE 7 : CALCUL NUMÉRIQUE, FRACTIONS, PUISSANCES ET THÉORÈME DE THALÈS

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 1er Trimestre  
**Palier 2 :** Probabilités, Réciproque de Pythagore, Équations/Inéquations, Translations, Thalès, Statistiques et Pyramides (Semaines 6 à 10)  
**Semaine de l'année :** Semaine 8 (Semaine 8 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Calculer le PGCD (Plus Grand Commun Diviseur)** de deux entiers naturels par l'algorithme des soustractions successives ou l'algorithme d'Euclide (divisions euclidiennes successives).
2. **Rendre une fraction irréductible** en divisant le numérateur et le dénominateur par leur PGCD.
3. **Maîtriser les règles de calcul sur les puissances entières relatives** : $a^{n}$ × $a^{p}$ = $a^{n+p}$, $a^{n}$ / $a^{p}$ = $a^{n-p}$, $(a^{n})^{p}$ = $a^{n×p}$, et donner l'**écriture scientifique** d'un nombre (a × $10^{p}$ avec 1 ≤ a < 10).
4. **Énoncer et appliquer le théorème direct de Thalès** dans un triangle pour calculer des longueurs inconnues lorsque deux droites sont parallèles.
5. **Utiliser la configuration de Thalès dite « papillon »** (droites sécantes en un sommet commun) en respectant l'ordre des rapports de proportionnalité.
6. **Résoudre des problèmes d'arpentage et de topographie forestière** au Gabon (largeur infranchissable du fleuve Ogooué à Booué, calcul de la hauteur d'un château d'eau à Franceville).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le calcul de la largeur du fleuve Ogooué à Booué par visée optique avec des jalons et la simplification de grands nombres de fèves de cacao. | Modélise le problème par deux triangles emboîtés aux côtés parallèles. Cherche les diviseurs communs de deux grands entiers. | Ardoise, schéma topographique, calculatrice. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre l'algorithme d'Euclide pour le PGCD et formalise le théorème de Thalès en 2 configurations (triangles emboîtés et papillon). | Note la méthode d'Euclide en tableau (dividende, diviseur, reste). Rédige l'égalité des trois rapports de Thalès. | Cahier de cours : théorèmes encadrés, tableaux de divisions. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose des simplifications de fractions par le PGCD, des calculs de puissances et la résolution d'équations de Thalès avec produits en croix. | Calcule les longueurs manquantes au millimètre près en utilisant le produit en croix. Écrit des nombres en notation scientifique. | Fiche de TD niveaux 1 et 2. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet la vérification de conformité de rampes métalliques pour grumiers à Lastourville et le mini-quiz PhiloPocket. | Mobilise Thalès et calculs de puissances pour valider les dimensions industrielles. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : ARITHMÉTIQUE ET CALCUL NUMÉRIQUE : PGCD, FRACTIONS ET PUISSANCES

### 1. Situation-problème introductive (Contexte gabonais)
À **Franceville**, une coopérative agricole conditionne des sacs d'arachides et de maïs pour les commerçants du marché Poto-Poto.
Elle dispose de **840 kg** d'arachides et de **$1\,176$ kg** de maïs.
Le gérant veut préparer le plus grand nombre possible de cartons identiques contenant chacun le même nombre entier de kilos d'arachides et de maïs, sans qu'il ne reste rien.
1. Que représente le nombre maximal de cartons pour les nombres 840 et $1\,176$ ?
2. Utiliser l'algorithme d'Euclide pour calculer le PGCD de 840 et 1 176.
3. Déterminer la composition exacte de chaque carton et rendre la fraction $\dfrac{840}{1\,176}$ irréductible.

---

### 2. Cours magistral et règles opératoires

#### A. Le PGCD de deux entiers naturels
- Deux nombres entiers sont dits **premiers entre eux** lorsque leur seul diviseur commun est 1 (c'est-à-dire PGCD(a, b) = 1).
- **Algorithme d'Euclide (Divisions successives) :**
  Pour trouver PGCD(a, b) avec a > b :
  On effectue la division euclidienne de a par b : a = b × q + r.
  Le PGCD(a, b) est égal au PGCD(b, r). On recommence jusqu'à obtenir un **reste nul**.
  Le PGCD est le **dernier reste non nul**.

*Exemple pratique : PGCD($1\,176$ ; 840)*
- $1\,176$ = 840 × 1 + 336
- 840 = 336 × 2 + 168
- 336 = 168 × 2 + 0
Le dernier reste non nul est 168, donc **PGCD($1\,176$ ; 840) = 168**.

#### B. Fractions irréductibles
Une fraction $\dfrac{a}{b}$ est dite **irréductible** lorsque son numérateur et son dénominateur sont premiers entre eux.
Pour simplifier une fraction au maximum en une seule étape, on divise le numérateur et le dénominateur par leur PGCD :
$\dfrac{840}{1\,176}$ = (840 ÷ 168) / ($1\,176$ ÷ 168) = **$\dfrac{5}{7}$**.

#### C. Puissances et écriture scientifique
Pour tout nombre relatif a non nul et tous entiers relatifs m et n :
1. **$a^{m}$ × $a^{n}$ = $a^{m + n}$**
2. **$a^{m}$ / $a^{n}$ = $a^{m - n}$**
3. **($a^{m}$$)^{n}$ = $a^{m × n}$**
4. **$a^{-n}$ = 1 / $a^{n}$** (avec $a^{0}$ = 1).
- **Écriture scientifique :** C'est l'écriture d'un nombre sous la forme **a × $10^{p}$** où a est un nombre décimal ayant un seul chiffre non nul avant la virgule (1 ≤ a < 10 ou -10 < a ≤ -1) et p est un entier relatif.
  *Exemples :* $45\,600\,000$ = **4,56 × $10^{7}$** ; 0,000 38 = **3,8 × $10^{-4}$**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : GÉOMÉTRIE : LE THÉORÈME DIRECT DE THALÈS

### 1. Situation-problème introductive (Contexte gabonais)
À **Booué**, les agents des Travaux Publics doivent mesurer la largeur d'un bras du fleuve Ogooué entre deux rives A et B.
Ne pouvant traverser directement à la nage, le géomètre plante des piquets :
- Les points A, C et E sont alignés sur la berge ouest.
- Les points B, C et D sont alignés de part et d'autre d'un arbre remarquable C.
- Les lignes de visée (AB) et (DE) sont rigoureusement parallèles ((AB) // (DE)).
Le géomètre mesure au sol : CD = 18 m, CB = 45 m et DE = 24 m.
1. Identifier la configuration géométrique : s'agit-il de triangles emboîtés ou de la configuration papillon ?
2. Écrire l'égalité des rapports de longueurs reliant les côtés.
3. Calculer la largeur exacte AB du bras du fleuve.

---

### 2. Cours magistral : Le théorème de Thalès

#### A. Énoncé du théorème direct de Thalès
Soient (d) et (d') deux droites sécantes en un point A.
Soient B et M deux points de (d), distincts de A.
Soient C et N deux points de (d'), distincts de A.
Si les droites **(BC) et (MN) sont parallèles**, alors les longueurs des côtés du triangle ABC sont proportionnelles à celles du triangle AMN :
**$\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$**.

#### B. Les deux configurations classiques
1. **Configuration 1 : Triangles emboîtés**
   M appartient au segment [AB] et N au segment [AC]. Le triangle AMN est une réduction (ou un agrandissement) du triangle ABC.
2. **Configuration 2 : Configuration papillon (ou croisée)**
   A est situé entre B et M sur (d), et A est situé entre C et N sur (d').
   Les triangles ABC et AMN sont opposés par le sommet A.
   L'égalité des rapports reste rigoureusement identique :
   **$\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$**.

#### C. Méthode de calcul d'une longueur manquante (Produit en croix)
Dans une égalité de rapports $\dfrac{a}{b}$ = $\dfrac{c}{d}$, le produit en croix donne **a × d = b × c**, d'où l'inconnue se déduit immédiatement.
*Exemple :* Si $\dfrac{AM}{6}$ = $\dfrac{3}{5}$, alors AM = (6 × 3) / 5 = $\dfrac{18}{5}$ = 3,6 cm.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs directs et automatismes
1. Calculer le PGCD de 315 et 210 par l'algorithme d'Euclide. En déduire la forme irréductible de la fraction $\dfrac{210}{315}$.
2. Écrire sous forme d'une seule puissance d'un entier :
   A = $2^{3}$ × 2⁵  
   B = 5⁷ / 5⁴  
   C = ($3^{2}$)⁴  
   D = $10^{-3}$ × 10⁸ / $10^{2}$
3. Donner l'écriture scientifique des nombres : X = $74\,500\,000$ et Y = 0,000 052.
4. Soit un triangle ABC avec AB = 8 cm, AC = 10 cm et BC = 12 cm. Un point M est sur [AB] avec AM = 3 cm. La droite parallèle à (BC) passant par M coupe [AC] en N.
   Calculer les longueurs AN et MN.

### Niveau 2 : Configuration papillon et puissances combinées
1. Dans la figure ci-contre, les droites (AB) et (CD) se coupent en O. Les droites (AC) et (BD) sont parallèles ((AC) // (BD)).
   On donne : OA = 5 cm, OB = 7,5 cm, OC = 4 cm et BD = 6 cm.
   a. Justifier l'égalité des rapports de Thalès.
   b. Calculer la longueur OD.
   c. Calculer la longueur AC.
2. On donne : K = (3 × $10^{2}$ × 1,2 × $10^{-5}$) / (15 × $10^{-2}$).
   a. Donner l'écriture décimale de K.
   b. Donner l'écriture scientifique de K.

### Niveau 3 : Problème d'arpentage et de téléphérique minier
À **Moanda**, la Comilog installe un câble transporteur de manganèse reliant une station de chargement S à une station de distribution D.
Le câble franchit une vallée au-dessus d'une colline surmontée d'un pylône intermédiaire vertical [HP] de hauteur 30 m.
- Le pylône [SD] est modélisé par l'hypoténuse d'un grand triangle rectangle SAD où la hauteur totale AD = 90 m.
- La distance horizontale au sol entre la station S et le pied H du pylône est SH = 80 m.
- Les pylônes étant verticaux, ils sont perpendiculaires au sol horizontal, donc (HP) // (AD).
1. Prouver que les droites (HP) et (AD) sont parallèles.
2. Écrire les rapports de Thalès dans le triangle SAD.
3. Calculer la distance horizontale totale SA entre les deux stations.
4. En déduire la distance HA séparant le pylône de la colline de la station d'arrivée D.
5. Calculer la longueur exacte du câble [SP] puis celle du câble total [SD].

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. Algorithme d'Euclide pour 315 et 210 :
   - 315 = 210 × 1 + 105
   - 210 = 105 × 2 + 0
   Dernier reste non nul = 105, donc PGCD(315 ; 210) = 105.
   Fraction irréductible : $\dfrac{210}{315}$ = (210 ÷ 105) / (315 ÷ 105) = $\dfrac{2}{3}$.
2. 
   - A = $2^{3+5}$ = 2⁸.
   - B = $5^{7-4}$ = $5^{3}$.
   - C = $3^{2×4}$ = 3⁸.
   - D = $10^{-3+8}$ / $10^{2}$ = 10⁵ / $10^{2}$ = $10^{5-2}$ = $10^{3}$.
3. X = 7,45 × 10⁷ ; Y = 5,2 × $10^{-5}$.
4. Dans le triangle ABC, M ∈ [AB], N ∈ [AC] et (MN) // (BC).
   D'après le théorème de Thalès : $\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$.
   Soit : $\dfrac{3}{8}$ = $\dfrac{AN}{10}$ = $\dfrac{MN}{12}$.
   - AN = (3 × 10) / 8 = $\dfrac{30}{8}$ = 3,75 cm.
   - MN = (3 × 12) / 8 = $\dfrac{36}{8}$ = 4,5 cm.

### Niveau 2
1. 
   a. Les droites (AB) et (CD) sont sécantes en O et (AC) // (BD).
      D'après le théorème de Thalès (configuration papillon) :
      $\dfrac{OA}{OB}$ = $\dfrac{OC}{OD}$ = $\dfrac{AC}{BD}$.
   b. Calcul de OD :  
      $\dfrac{5}{7}$,5 = $\dfrac{4}{OD}$ => OD = (7,5 × 4) / 5 = $\dfrac{30}{5}$ = 6 cm.
   c. Calcul de AC :  
      $\dfrac{5}{7}$,5 = $\dfrac{AC}{6}$ => AC = (5 × 6) / 7,5 = $\dfrac{30}{7}$,5 = 4 cm.
2. 
   K = (3 × $\dfrac{1{,}2}{15}$) × ($10^{2}$ × $10^{-5}$ / $10^{-2}$) = ($\dfrac{3{,}6}{15}$) × ($10^{-3}$ / $10^{-2}$)  
   K = 0,24 × $10^{-1}$ = 0,024.  
   a. Écriture décimale : K = 0,024.  
   b. Écriture scientifique : K = 2,4 × $10^{-2}$.

### Niveau 3
1. Les droites (HP) et (AD) sont toutes les deux perpendiculaires à la droite horizontale au sol (SA).
   Deux droites perpendiculaires à une même troisième sont parallèles entre elles, donc (HP) // (AD).
2. Dans le triangle SAD, H ∈ [SA], P ∈ [SD] et (HP) // (AD).
   D'après le théorème de Thalès : $\dfrac{SH}{SA}$ = $\dfrac{SP}{SD}$ = $\dfrac{HP}{AD}$.
3. On a SH = 80 m, HP = 30 m et AD = 90 m.
   $\dfrac{80}{SA}$ = $\dfrac{30}{90}$ = $\dfrac{1}{3}$.
   Donc SA = 80 × 3 = 240 m.
4. HA = SA - SH = 240 - 80 = 160 m.
5. Dans le triangle SHP rectangle en H :  
   $SP^{2}$ = $SH^{2}$ + $HP^{2}$ = $80^{2}$ + $30^{2}$ = $6\,400$ + 900 = 7 300, donc SP = $\sqrt{7}$ 300 ≈ 85,44 m.  
   Comme $\dfrac{SP}{SD}$ = $\dfrac{1}{3}$, la longueur totale du câble est SD = 3 × SP = 3$\sqrt{7}$ 300 = 3$\sqrt{100 × 73}$ = 30$\sqrt{73}$ m ≈ 256,32 m.

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quel est le PGCD de 84 et 36 calculé par l'algorithme d'Euclide ?  
A. 6  
B. 12  
C. 18  
D. 4  
*Réponse correcte :* B  
*Explication :* 84 = 36 × 2 + 12 ; 36 = 12 × 3 + 0. Le dernier reste non nul est 12, donc PGCD = 12.

**Question 2 :** Quelle est la forme irréductible de la fraction $\dfrac{36}{84}$ ?  
A. $\dfrac{18}{42}$  
B. $\dfrac{9}{21}$  
C. $\dfrac{3}{7}$  
D. $\dfrac{6}{14}$  
*Réponse correcte :* C  
*Explication :* En divisant numérateur et dénominateur par leur PGCD 12 : $\dfrac{36}{12}$ = 3 et $\dfrac{84}{12}$ = 7, soit $\dfrac{3}{7}$.

**Question 3 :** Quelle est l'écriture scientifique du nombre 0,004 05 ?  
A. 40,5 × $10^{-4}$  
B. 4,05 × $10^{-3}$  
C. 4,05 × $10^{3}$  
D. 405 × $10^{-5}$  
*Réponse correcte :* B  
*Explication :* On décale la virgule de 3 rangs vers la droite pour avoir 4,05 (entre 1 et 10), donc 4,05 × $10^{-3}$.

**Question 4 :** Que vaut l'expression 10⁴ × $10^{-7}$ sous forme d'une seule puissance de 10 ?  
A. $10^{-3}$  
B. $10^{11}$  
C. $10^{-28}$  
D. $10^{3}$  
*Réponse correcte :* A  
*Explication :* 10⁴ × $10^{-7}$ = $10^{4 + (-7)}$ = $10^{-3}$.

**Question 5 :** Dans une configuration de Thalès avec (BC) // (DE), si AB = 4 cm, AD = 10 cm et AC = 6 cm, que vaut AE ?  
A. 12 cm  
B. 15 cm  
C. 20 cm  
D. 8 cm  
*Réponse correcte :* B  
*Explication :* $\dfrac{AB}{AD}$ = $\dfrac{AC}{AE}$ => $\dfrac{4}{10}$ = $\dfrac{6}{AE}$ => AE = (10 × 6) / 4 = $\dfrac{60}{4}$ = 15 cm.

**Question 6 :** Deux nombres dont le PGCD est égal à 1 sont dits :  
A. Nombres pairs  
B. Nombres opposés  
C. Nombres premiers entre eux  
D. Nombres décimaux  
*Réponse correcte :* C  
*Explication :* Par définition, deux entiers sont premiers entre eux lorsque leur plus grand commun diviseur est égal à 1.

**Question 7 :** Que vaut le nombre ($2^{3}$)² ?  
A. 2⁵ = 32  
B. 2⁶ = 64  
C. 2⁹ = 512  
D. 12  
*Réponse correcte :* B  
*Explication :* ($a^{m}$$)^{n}$ = $a^{m×n}$, donc ($2^{3}$)² = $2^{3×2}$ = 2⁶ = 64.

**Question 8 :** Dans le théorème de Thalès, quelle condition géométrique indispensable doit être vérifiée pour écrire l'égalité des rapports ?  
A. Les droites doivent être perpendiculaires  
B. Le triangle doit être isocèle  
C. Deux droites doivent être rigoureusement parallèles  
D. Tous les côtés doivent être entiers  
*Réponse correcte :* C  
*Explication :* Le parallélisme des deux droites coupant les sécantes est la condition essentielle du théorème de Thalès.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.
