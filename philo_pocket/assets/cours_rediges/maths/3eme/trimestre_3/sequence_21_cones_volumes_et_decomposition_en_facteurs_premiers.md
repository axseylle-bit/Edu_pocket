# Séquence 21 : Volumes de cônes, Troncs de cônes et Nombres premiers

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 26 (Séquences 42 et 43)  
**Domaines :** Géométrie dans l'espace / Arithmétique & Nombres  
**Références IPN Gabon :** Programme officiel 2026-2027 – Volume du cône de révolution, section plane et tronc de cône (coefficient k, $k^{3}$), et décomposition en produit de facteurs premiers, PGCD et fractions irréductibles.

---

## I. Situation-problème contextualisée (Gabon)

À Mouila (chef-lieu de la province de la Ngounié), une fabrique artisanale de savons et d'huiles de palme conditionne des savons liquides et des baumes traditionnels :

1. **Le flacon conique et son tronc :**
   Le grand récipient de dosage a la forme d'un cône de révolution de sommet S orienté vers le bas, de hauteur totale SO = 30 cm et de rayon de base r = 10 cm.
   Pour fabriquer un entonnoir de sécurité (tronc de cône), on coupe ce récipient par un plan horizontal parallèle à la base à une hauteur SO' = 18 cm du sommet.
   Le maître-savonnier souhaite déterminer le coefficient de réduction k, le volume du petit cône découpé au sommet et le volume exact du tronc de cône restant pour doser l'huile sans débordement.

2. **Le conditionnement en caisses (Arithmétique) :**
   À la fin du mois, la fabrique dispose de 504 savons de toilette à l'huile de palmiste et de 360 flacons de baume antiseptique.
   Le gérant veut expédier l'ensemble de la production vers les dispensaires ruraux de la Ngounié et de la Nyanga dans des colis identiques contenant tous le même nombre de savons et le même nombre de flacons de baume, sans laisser aucun reste.

**Défis posés aux élèves de 3ème :**
- Calculer le volume initial du cône, le rapport de réduction k, et en déduire le volume du tronc de cône.
- Décomposer 504 et 360 en produit de facteurs premiers, déterminer le nombre maximal de colis identiques réalisables (PGCD) et la composition exacte de chaque colis.
- Rendre irréductible la fraction $\dfrac{360}{504}$ en utilisant le PGCD.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Volume du cône de révolution et tronc de cône

#### 1. Volume d'un cône de révolution
Le volume V d'un cône de révolution de rayon de base r et de hauteur h est égal au tiers du volume d'un cylindre de même base et de même hauteur :
**V = ($\dfrac{1}{3}$) × Aire de base × hauteur = ($\dfrac{1}{3}$) × π × $r^{2}$ × h**

*Exemple didactique :*
Pour le cône de dosage de Mouila (r = 10 cm, h = 30 cm) :
V = ($\dfrac{1}{3}$) × π × $10^{2}$ × 30 = ($\dfrac{1}{3}$) × π × 100 × 30 = $1\,000$ × π cm³ ≈ 3 141,6 cm³ (soit environ 3,14 litres).

#### 2. Section plane parallèle à la base : réduction et tronc de cône
Lorsqu'on coupe un cône de révolution de sommet S, de hauteur h = SO et de rayon r = OA par un plan parallèle à sa base passant par O' sur [SO] :
- La section obtenue est un cercle de centre O' et de rayon r' = O'A'.
- Le petit cône de sommet S, de hauteur h' = SO' et de base de rayon r' est une **réduction** du grand cône.
- Le solide compris entre la base du grand cône et le plan de section est appelé **tronc de cône**.

#### 3. Propriétés du rapport de réduction k
Le rapport de réduction est le nombre positif k < 1 tel que :
**k = SO' / SO = r' / r = SA' / SA**

Conséquences fondamentales sur les grandeurs :
1. Les **longueurs** sont multipliées par **k** : h' = k × h et r' = k × r.
2. Les **aires** (bases, surfaces latérales) sont multipliées par **$k^{2}$** : Aire(petite base) = $k^{2}$ × Aire(grande base).
3. Les **volumes** sont multipliés par **$k^{3}$** : **V(petit cône) = $k^{3}$ × V(grand cône)**.

#### 4. Calcul du volume du tronc de cône
Le volume du tronc de cône s'obtient par soustraction :
**V(tronc) = V(grand cône) - V(petit cône) = V(grand cône) × (1 - $k^{3}$)**

*Exemple numérique :*
SO = 30 cm, SO' = 18 cm.
k = $\dfrac{18}{30}$ = $\dfrac{3}{5}$ = 0,6.
$k^{3}$ = 0,$6^{3}$ = 0,216.
V(petit cône) = 0,216 × $1\,000$π = 216π cm³.
V(tronc) = $1\,000$π - 216π = 784π cm³ ≈ $2\,463$ cm³.

---

### B. Arithmétique : Facteurs premiers, PGCD et fractions irréductibles

#### 1. Nombres premiers
Un nombre entier naturel est dit **premier** s'il possède exactement deux diviseurs distincts : 1 et lui-même.
- Les dix premiers nombres premiers sont : 2, 3, 5, 7, 11, 13, 17, 19, 23, 29.
- Remarque : 0 et 1 ne sont pas des nombres premiers. 2 est le seul nombre premier pair.

#### 2. Théorème fondamental de l'arithmétique
Tout nombre entier naturel supérieur ou égal à 2 se décompose de manière unique (à l'ordre des facteurs près) en un **produit de facteurs premiers**.

*Méthode pratique de décomposition :*
On divise successivement par les nombres premiers (2, puis 3, puis 5, 7, 11...) jusqu'à obtenir un quotient égal à 1.

*Exemple de 504 et 360 :*
- 504 = 2 × 252 = $2^{2}$ × 126 = $2^{3}$ × 63 = $2^{3}$ × $3^{2}$ × 7.
- 360 = 2 × 180 = $2^{2}$ × 90 = $2^{3}$ × 45 = $2^{3}$ × $3^{2}$ × 5.

#### 3. PGCD (Plus Grand Commun Diviseur)
Le PGCD de deux entiers naturels a et b, noté PGCD(a ; b), est le plus grand entier qui divise à la fois a et b.

*Règle par décomposition en facteurs premiers :*
Le PGCD est le produit de tous les **facteurs premiers communs** aux deux nombres, affectés chacun du **plus petit exposant** avec lequel ils apparaissent.

Pour 504 = $2^{3}$ × $3^{2}$ × 7 et 360 = $2^{3}$ × $3^{2}$ × 5 :
Facteurs communs : 2 (plus petit exposant : 3) et 3 (plus petit exposant : 2).
Le facteur 5 n'est présent que dans 360, et 7 que dans 504.
Donc : **PGCD(504 ; 360) = $2^{3}$ × $3^{2}$ = 8 × 9 = 72**.

#### 4. Application aux fractions irréductibles
Une fraction est dite **irréductible** si son numérateur et son dénominateur n'ont aucun diviseur commun autre que 1 (ils sont dits "premiers entre eux").
Pour rendre une fraction $\dfrac{a}{b}$ irréductible en une seule étape, on divise son numérateur et son dénominateur par leur PGCD :
$\dfrac{360}{504}$ = (360 ÷ 72) / (504 ÷ 72) = **$\dfrac{5}{7}$**.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
Calculer le volume exact (en fonction de π), puis la valeur arrondie au cm³ près, d'un cône de révolution de rayon r = 6 cm et de hauteur h = 10 cm.

#### Exercice 1.2
1. Décomposer en produit de facteurs premiers les nombres 84 et 126.
2. Calculer PGCD(84 ; 126).
3. Rendre la fraction $\dfrac{84}{126}$ irréductible.

---

### Niveau 2 : Entraînement et maîtrise (6 points)

#### Exercice 2.1 : Tronc de cône
On coupe un cône de hauteur h = 20 cm et de volume V = 600 cm³ par un plan parallèle à la base situé à 8 cm du sommet.
1. Calculer le coefficient de réduction k.
2. Calculer le volume du petit cône ainsi obtenu.
3. Calculer le volume du tronc de cône restant.

#### Exercice 2.2 : Algorithme d'Euclide
1. Utiliser l'algorithme des divisions successives (Euclide) pour calculer PGCD(693 ; 315).
2. Vérifier le résultat obtenu par la méthode de décomposition en facteurs premiers.

---

### Niveau 3 : Approfondissement et modélisation type BEPC (10 points)

#### Exercice 3.1 : Le problème complet de la savonnerie de Mouila
La coopérative agricole de Mouila produit de l'huile de palme raffinée et utilise un réservoir de stockage de forme conique.
- Le grand réservoir a un rayon R = 1,5 mètre et une hauteur H = 3 mètres.
- Un capteur électronique déclenche une alarme lorsque l'huile atteint une hauteur de h' = 1,8 mètre à partir du sommet (orienté vers le bas).

1. Calculer le volume total du réservoir conique en m³ (arrondir au millième près).
2. Déterminer le coefficient de réduction k correspondant au niveau de l'alarme.
3. Calculer le volume d'huile présent dans le réservoir lorsque l'alarme se déclenche.
4. Pour l'emballage, le savonnier dispose de $1\,176$ savons carrés et 784 savons ovales.
   a) Quel est le nombre maximal de cartons identiques qu'il peut préparer ?
   b) Combien chaque carton contiendra-t-il de savons carrés et de savons ovales ?

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
V = ($\dfrac{1}{3}$) × π × $r^{2}$ × h = ($\dfrac{1}{3}$) × π × $6^{2}$ × 10 = ($\dfrac{1}{3}$) × π × 36 × 10 = 120π cm³.
Valeur approchée (avec π ≈ 3,14159) :
V ≈ 120 × 3,14159 ≈ **377 cm³**.

### Solution 1.2
1. Décompositions :
   84 = 2 × 42 = $2^{2}$ × 21 = **$2^{2}$ × 3 × 7**.
   126 = 2 × 63 = 2 × $3^{2}$ × 7 = **2 × $3^{2}$ × 7**.
2. Facteurs communs avec les plus petits exposants :
   2¹ × 3¹ × 7¹ = 2 × 3 × 7 = **42**.
   Donc **PGCD(84 ; 126) = 42**.
3. Fraction irréductible :
   $\dfrac{84}{126}$ = (84 ÷ 42) / (126 ÷ 42) = **$\dfrac{2}{3}$**.

### Solution 2.1
1. k = h' / h = $\dfrac{8}{20}$ = $\dfrac{2}{5}$ = **0,4**.
2. V(petit cône) = $k^{3}$ × V = (0,4)³ × 600 = 0,064 × 600 = **38,4 cm³**.
3. V(tronc) = V - V(petit cône) = 600 - 38,4 = **561,6 cm³**.

### Solution 2.2
1. Algorithme d'Euclide pour 693 et 315 :
   693 = 315 × 2 + 63
   315 = 63 × 5 + 0
   Le dernier reste non nul est 63, donc **PGCD(693 ; 315) = 63**.
2. Décomposition :
   693 = $3^{2}$ × 7 × 11
   315 = $3^{2}$ × 5 × 7
   Facteurs communs : $3^{2}$ × 7 = 9 × 7 = 63. Le résultat est confirmé !

### Solution 3.1
1. Volume total :
   V = ($\dfrac{1}{3}$) × π × $R^{2}$ × H = ($\dfrac{1}{3}$) × π × (1,5)² × 3 = π × 2,25 ≈ **7,069 m³**.
2. k = h' / H = $\dfrac{1{,}8}{3}$ = **0,6** (ou $\dfrac{3}{5}$).
3. Volume d'huile à l'alarme :
   $V_{alarme}$ = $k^{3}$ × V = (0,6)³ × 7,0686 = 0,216 × 7,0686 ≈ **1,527 m³** (soit environ $1\,527$ litres).
4. a) On cherche PGCD(1176 ; 784) :
      $1\,176$ = 784 × 1 + 392
      784 = 392 × 2 + 0
      Le dernier reste non nul est 392.
      On peut préparer au maximum **392 cartons identiques**.
   b) Composition de chaque carton :
      Savons carrés : $1\,176$ ÷ 392 = **3 savons carrés**.
      Savons ovales : 784 ÷ 392 = **2 savons ovales**.

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
Quelle est la formule exacte du volume V d'un cône de révolution de rayon r et de hauteur h ?  
- A) V = π × $r^{2}$ × h  
- B) V = ($\dfrac{1}{3}$) × π × $r^{2}$ × h  
- C) V = ($\dfrac{4}{3}$) × π × $r^{3}$  
- D) V = 2 × π × r × h  
*Réponse correcte :* B  
*Explication :* Le volume d'un cône vaut le tiers de l'aire de sa base circulaire (π$r^{2}$) multipliée par sa hauteur h.

**Question 2 :**  
Si un cône est réduit avec un rapport k = 0,5, par quel facteur son volume est-il multiplié ?  
- A) 0,5  
- B) 0,25  
- C) 0,125  
- D) 0,05  
*Réponse correcte :* C  
*Explication :* Dans une réduction de rapport k, les volumes sont multipliés par $k^{3}$. Ici $k^{3}$ = (0,5)³ = 0,125 (soit $\dfrac{1}{8}$).

**Question 3 :**  
Lequel des nombres suivants est un nombre premier ?  
- A) 27  
- B) 49  
- C) 51  
- D) 43  
*Réponse correcte :* D  
*Explication :* 27 = 3 × 9 ; 49 = 7 × 7 ; 51 = 3 × 17. Le nombre 43 n'est divisible que par 1 et 43, c'est un nombre premier.

**Question 4 :**  
Quelle est la décomposition en produit de facteurs premiers du nombre 180 ?  
- A) $2^{2}$ × $3^{2}$ × 5  
- B) $2^{3}$ × 3 × 5  
- C) 4 × 9 × 5  
- D) 2 × $3^{3}$ × 5  
*Réponse correcte :* A  
*Explication :* 180 = 2 × 90 = $2^{2}$ × 45 = $2^{2}$ × $3^{2}$ × 5. Les facteurs 4 et 9 ne sont pas premiers, ce qui élimine l'option C.

**Question 5 :**  
Quel est le PGCD des nombres 72 et 108 ?  
- A) 18  
- B) 24  
- C) 36  
- D) 72  
*Réponse correcte :* C  
*Explication :* 72 = $2^{3}$ × $3^{2}$ et 108 = $2^{2}$ × $3^{3}$. Les facteurs communs avec les plus petits exposants sont $2^{2}$ × $3^{2}$ = 4 × 9 = 36.

**Question 6 :**  
Quelle est la forme irréductible de la fraction $\dfrac{45}{60}$ ?  
- A) $\dfrac{9}{12}$  
- B) $\dfrac{15}{20}$  
- C) $\dfrac{3}{4}$  
- D) $\dfrac{5}{6}$  
*Réponse correcte :* C  
*Explication :* PGCD(45 ; 60) = 15. En divisant numérateur et dénominateur par 15, on obtient 45÷$\dfrac{15}{60}$÷15 = $\dfrac{3}{4}$.

**Question 7 :**  
Un cône de volume 270 cm³ est sectionné par un plan parallèle à la base au tiers de sa hauteur à partir du sommet (k = $\dfrac{1}{3}$). Quel est le volume du petit cône obtenu ?  
- A) 90 cm³  
- B) 30 cm³  
- C) 10 cm³  
- D) 81 cm³  
*Réponse correcte :* C  
*Explication :* V' = $k^{3}$ × V = ($\dfrac{1}{3}$)³ × 270 = ($\dfrac{1}{27}$) × 270 = 10 cm³.

**Question 8 :**  
Deux nombres a et b sont dits "premiers entre eux" si :  
- A) a et b sont tous les deux des nombres premiers.  
- B) Leur PGCD est égal à 1.  
- C) Leur somme est un nombre premier.  
- D) Leur différence est égale à 1.  
*Réponse correcte :* B  
*Explication :* Par définition mathématique, deux entiers sont premiers entre eux si leur seul diviseur commun est 1, c'est-à-dire PGCD(a ; b) = 1 (par exemple 8 et 9, bien qu'aucun des deux ne soit premier).
