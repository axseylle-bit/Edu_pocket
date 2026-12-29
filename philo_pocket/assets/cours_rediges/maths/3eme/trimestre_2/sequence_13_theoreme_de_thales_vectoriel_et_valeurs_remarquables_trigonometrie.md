# SÉQUENCE 13 : THALÈS VECTORIEL, COLINÉARITÉ ET VALEURS TRIGONOMÉTRIQUES REMARQUABLES

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Valeurs remarquables trigonométrie, Polygones réguliers, Systèmes d'inéquations, Tronc de pyramide (Semaines 16 à 20)  
**Semaine de l'année :** Semaine 16 (Semaine 6 du 2ème Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Énoncer la condition vectorielle de colinéarité** : deux vecteurs $\vec{u}$ et $\vec{v}$ sont colinéaires s'il existe un nombre réel k tel que **u = k × v**.
2. **Exprimer le théorème de Thalès sous forme vectorielle** : si (MN) // (BC) dans un triangle ABC, alors le vecteur $\overrightarrow{AM}$ est colinéaire au vecteur $\overrightarrow{AB}$ (AM = k × AB) et AN = k × AC, avec MN = k × BC.
3. **Démontrer l'alignement de trois points et le parallélisme de deux droites** à l'aide de la colinéarité vectorielle.
4. **Connaître par cœur le tableau des valeurs trigonométriques remarquables** pour les angles de 30°, 45° et 60° :
   - cos(30°) = $\sqrt{3}$ / 2 ; sin(30°) = $\dfrac{1}{2}$ ; tan(30°) = $\sqrt{3}$ / 3
   - cos(45°) = $\sqrt{2}$ / 2 ; sin(45°) = $\sqrt{2}$ / 2 ; tan(45°) = 1
   - cos(60°) = $\dfrac{1}{2}$ ; sin(60°) = $\sqrt{3}$ / 2 ; tan(60°) = $\sqrt{3}$
5. **Démontrer géométriquement ces valeurs** à l'aide d'un triangle équilatéral et d'un demi-carré (triangle rectangle isocèle).
6. **Résoudre des problèmes de navigation aérienne et de triangulation topographique** au Gabon (angle de pente d'approche à l'aéroport d'Oyem, balisage par GPS sur l'estuaire du Komo).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le tracé d'un axe de piste d'atterrissage à Oyem à 30° et un demi-carré de côté 1 pour mesurer la diagonale $\sqrt{2}$. | Calcule les rapports côtés adjacent/hypoténuse sur le demi-carré et sur la moitié d'un triangle équilatéral. | Équerre 30°-60°, demi-carré découpé, ardoise. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre rigoureusement les valeurs de 30°, 45°, 60°. Formalise la relation de colinéarité u = k×v et l'expression vectorielle de Thalès. | Remplit et mémorise le tableau des angles remarquables. Traduit le parallélisme par des égalités de vecteurs colinéaires. | Cahier de cours : tableau trigonométrique encadré, schémas de vecteurs. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Entraîne les élèves à calculer des longueurs exactes avec $\sqrt{2}$ et $\sqrt{3}$ sans calculatrice et à prouver l'alignement de points via des vecteurs. | Calcule les hauteurs et hypoténuses exactes en multipliant par $\sqrt{3}$/2 ou $\sqrt{2}$/2. Justifie que AB et CD sont parallèles via u = k×v. | Fiche de TD niveaux 1 et 2. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet le problème de dimensionnement d'une grue portuaire à Owendo et le mini-quiz PhiloPocket. | Mobilise trigonométrie remarquable et vecteurs pour certifier la flèche de levage. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : GÉOMÉTRIE VECTORIELLE : COLINÉARITÉ ET THALÈS VECTORIEL

### 1. Situation-problème introductive (Contexte gabonais)
Au port d'**Owendo**, une grue sur rails déplace un conteneur du point A vers le point B selon un vecteur déplacement $\overrightarrow{AB}$.
Sur un rail parallèle de maintenance, un chariot technique se déplace du point C vers le point D selon le vecteur $\overrightarrow{CD}$ :
- Le déplacement CD a exactement la même direction que AB, le même sens, mais sa longueur est deux fois et demie plus grande (CD = 2,5 × AB).
1. Comment écrire la relation liant le vecteur $\overrightarrow{CD}$ au vecteur $\overrightarrow{AB}$ ?
2. Les deux vecteurs sont-ils colinéaires ?
3. Si un troisième point E est tel que le vecteur $\overrightarrow{AE}$ = 3 × AB, que peut-on affirmer sur les points A, B et E ?

---

### 2. Cours magistral : La colinéarité vectorielle

#### A. Définition de la colinéarité
Deux vecteurs non nuls **u** et **v** sont dits **colinéaires** s'ils ont la **même direction** (c'est-à-dire si leurs droites supports sont parallèles ou confondues) :
Cela équivaut à dire qu'il existe un nombre réel non nul **k** tel que :
**v = k × u**.
- Si **k > 0** : u et v ont la même direction et le **même sens**.
- Si **k < 0** : u et v ont la même direction mais des **sens opposés**.
- *Convention :* Le vecteur nul $\vec{0}$ est colinéaire à tout vecteur du plan.

#### B. Applications fondamentales de la colinéarité
1. **Caractérisation du parallélisme :**
   Les droites (AB) et (CD) sont parallèles si et seulement si les vecteurs **$\overrightarrow{AB}$** et **$\overrightarrow{CD}$** sont **colinéaires**.
2. **Caractérisation de l'alignement :**
   Les points A, B et C sont alignés si et seulement si les vecteurs **$\overrightarrow{AB}$** et **$\overrightarrow{AC}$** sont **colinéaires** (c'est-à-dire AC = k × AB).

#### C. Écriture vectorielle du théorème de Thalès
Dans un triangle ABC, si un point M appartient à (AB) et un point N appartient à (AC) tels que **(MN) // (BC)** :
Il existe un nombre réel k tel que :
- **AM = k × AB**
- **AN = k × AC**
- **MN = k × BC**
Le coefficient $k$ est le rapport d'agrandissement ou de réduction qui lie les deux triangles.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : TRIGONOMÉTRIE : LES VALEURS REMARQUABLES (30°, 45°, 60°)

### 1. Situation-problème introductive (Contexte gabonais)
À **Oyem**, les techniciens de l'Aviation Civile étudient l'axe de descente d'une piste inclinée de 30° par rapport à l'horizontale.
Pour des calculs balistiques et de consommation de kérosène, les ingénieurs refusent les arrondis décimaux et exigent la **valeur exacte algébrique** du cosinus et du sinus de 30°.
1. Soit un triangle équilatéral ABC de côté a = 2 unités. Que mesure chacun de ses angles ?
2. On trace la hauteur issue de A qui coupe [BC] en son milieu H. Quelle est la nature du triangle ABH ? Que mesurent les angles $\widehat{BAH}$ et ABH ?
3. Calculer la longueur exacte AH en appliquant Pythagore. En déduire les valeurs exactes de cos(30°), sin(30°) et tan(30°).

---

### 2. Cours magistral et démonstrations des valeurs remarquables

#### A. Démonstration pour 30° et 60° (Demi-triangle équilatéral)
Soit ABC un triangle équilatéral de côté 2. La hauteur [AH] est aussi médiatrice de [BC], donc BH = 1.
Dans le triangle ABH rectangle en H :
- L'angle $\widehat{ABH}$ mesure 60° et l'angle $\widehat{BAH}$ mesure 30°.
- Hypoténuse AB = 2, côté opposé à 30° = BH = 1.
- D'après Pythagore : $AH^{2}$ = $AB^{2}$ - $BH^{2}$ = $2^{2}$ - $1^{2}$ = 4 - 1 = 3 => **AH = $\sqrt{3}$**.
Rapports pour 30° :
- **sin(30°)** = Côté opposé / Hypoténuse = $\dfrac{BH}{AB}$ = **$\dfrac{1}{2}$ = 0,5**.
- **cos(30°)** = Côté adjacent / Hypoténuse = $\dfrac{AH}{AB}$ = **$\sqrt{3}$ / 2**.
- **tan(30°)** = sin(30°) / cos(30°) = ($\dfrac{1}{2}$) / ($\sqrt{3}$/2) = 1 / $\sqrt{3}$ = **$\sqrt{3}$ / 3**.

Rapports pour 60° :
- **cos(60°)** = Côté adjacent / Hypoténuse = $\dfrac{BH}{AB}$ = **$\dfrac{1}{2}$ = 0,5**.
- **sin(60°)** = Côté opposé / Hypoténuse = $\dfrac{AH}{AB}$ = **$\sqrt{3}$ / 2**.
- **tan(60°)** = sin(60°) / cos(60°) = ($\sqrt{3}$/2) / ($\dfrac{1}{2}$) = **$\sqrt{3}$**.

#### B. Démonstration pour 45° (Triangle rectangle isocèle / Demi-carré)
Soit un carré de côté 1. Sa diagonale mesure d = $\sqrt{1^{2} + 1^{2}}$ = $\sqrt{2}$.
Chaque angle aigu du demi-carré mesure 45°.
- **cos(45°)** = 1 / $\sqrt{2}$ = **$\sqrt{2}$ / 2**.
- **sin(45°)** = 1 / $\sqrt{2}$ = **$\sqrt{2}$ / 2**.
- **tan(45°)** = $\dfrac{1}{1}$ = **1**.

#### C. Tableau officiel des valeurs remarquables à retenir par cœur

| Angle α | 0° | 30° | 45° | 60° | 90° |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **sin(α)** | **0** | **$\dfrac{1}{2}$** | **$\sqrt{2}$ / 2** | **$\sqrt{3}$ / 2** | **1** |
| **cos(α)** | **1** | **$\sqrt{3}$ / 2** | **$\sqrt{2}$ / 2** | **$\dfrac{1}{2}$** | **0** |
| **tan(α)** | **0** | **$\sqrt{3}$ / 3** | **1** | **$\sqrt{3}$** | *Non défini* |

*Moyen mnémotechnique pour le sinus :*  
$\sqrt{0}$/2 = 0 ; $\sqrt{1}$/2 = $\dfrac{1}{2}$ ; $\sqrt{2}$/2 ; $\sqrt{3}$/2 ; $\sqrt{4}$/2 = 1. (Et le cosinus se lit en sens inverse !).

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs directs et valeurs exactes
1. Sans utiliser la calculatrice, calculer les valeurs exactes des expressions suivantes :
   A = 2 sin(30°) + 4 cos(60°)  
   B = $\cos^{2}$(45°) + $\sin^{2}$(45°)  
   C = tan(45°) × cos(30°) - sin(60°)
2. Soit un triangle ABC rectangle en A tel que AB = 6 cm et l'angle $\widehat{B}$ mesure 30°.
   Calculer les longueurs exactes de BC et AC.
3. Soient deux vecteurs $\vec{u}$ et $\vec{v}$ tels que v = -3 u.
   Les vecteurs $\vec{u}$ et $\vec{v}$ sont-ils colinéaires ? Ont-ils le même sens ?

### Niveau 2 : Démonstrations et calculs de hauteurs
1. Soit un losange ABCD de centre O dont le côté mesure 8 cm et tel que l'angle $\widehat{BAD}$ mesure 60°.
   a. Quelle est la nature du triangle ABD ?
   b. En déduire la longueur exacte de la diagonale BD.
   c. Calculer la longueur exacte de la diagonale AC en utilisant cos(30°) ou le théorème de Pythagore.
2. Soient trois points A, B, C tels que le vecteur $\overrightarrow{AB}$ = 2 u et le vecteur $\overrightarrow{AC}$ = 5 u (où u est un vecteur non nul).
   Prouver que les points A, B et C sont alignés.

### Niveau 3 : Problème de grue de chantier au port d'Owendo
Une grue de manutention au terminal portuaire d'**Owendo** possède une flèche télescopique [OA] de longueur 20 mètres :
1. Pour lever un colis lourd, la flèche est inclinée d'un angle α = 60° par rapport à l'horizontale.
   a. Calculer la hauteur exacte de l'extrémité A au-dessus du sol horizontal (portée verticale AH).
   b. Calculer la portée horizontale OH de la grue au sol.
2. Pour déposer le conteneur sur le quai, l'opérateur abaisse la flèche à un angle β = 45°.
   Calculer la nouvelle portée horizontale OH' et la nouvelle hauteur AH' de la flèche.
3. Le câble de traction relie le point A à un chariot mobile M sur la flèche tel que le vecteur $\overrightarrow{OM}$ = ($\dfrac{3}{4}$) OA.
   Déterminer la longueur OM du câble déployé.

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. 
   - A = 2 × ($\dfrac{1}{2}$) + 4 × ($\dfrac{1}{2}$) = 1 + 2 = **3**.
   - B = ($\sqrt{2}$ / 2)² + ($\sqrt{2}$ / 2)² = $\dfrac{2}{4}$ + $\dfrac{2}{4}$ = $\dfrac{4}{4}$ = **1** (on retrouve la formule $\cos^{2}$ + $\sin^{2}$ = 1).
   - C = 1 × $\dfrac{\sqrt{3}}{2}$ - $\dfrac{\sqrt{3}}{2}$ = **0**.
2. Dans le triangle ABC rectangle en A :
   - cos(30°) = $\dfrac{AB}{BC}$ => BC = $\dfrac{AB}{\cos(30^\circ)}$ = $\dfrac{6}{\frac{\sqrt{3}}{2}}$ = $\dfrac{12}{\sqrt{3}}$ = $\dfrac{12\sqrt{3}}{3}$ = **4$\sqrt{3}$ cm**.
   - sin(30°) = $\dfrac{AC}{BC}$ => AC = BC × sin(30°) = 4$\sqrt{3}$ × $\dfrac{1}{2}$ = **2$\sqrt{3}$ cm**.
3. Comme $\vec{v}$ = -3 $\vec{u}$ avec -3 ∈ $\mathbb{R}$, $\vec{u}$ et $\vec{v}$ sont **colinéaires**. Comme k = -3 < 0, ils ont des **sens opposés**.

### Niveau 2
1. 
   - a. Le losange a tous ses côtés égaux (AB = AD = 8 cm). Le triangle ABD est isocèle en A avec un angle de 60°. Un triangle isocèle ayant un angle de 60° est **équilatéral**.
   - b. Par conséquent, BD = AB = **8 cm**.
   - c. Les diagonales d'un losange se coupent perpendiculairement en leur milieu O.  
     Dans le triangle AOB rectangle en O : l'angle $\widehat{OAB}$ mesure 60° / 2 = 30° et AB = 8 cm.  
     cos(30°) = $\dfrac{OA}{AB}$ => OA = 8 × ($\sqrt{3}$ / 2) = 4$\sqrt{3}$ cm.  
     La diagonale totale est AC = 2 × OA = 2 × 4$\sqrt{3}$ = **8$\sqrt{3}$ cm**.
2. On a AB = 2 u donc u = ($\dfrac{1}{2}$) AB.  
   Alors AC = 5 u = 5 × ($\dfrac{1}{2}$) AB = ($\dfrac{5}{2}$) AB.  
   Le vecteur $\overrightarrow{AC}$ est colinéaire au vecteur $\overrightarrow{AB}$, et ils ont le point A en commun. Donc les points A, B et C sont **alignés**.

### Niveau 3
1. Flèche à 60° :
   a. Hauteur AH = OA × sin(60°) = 20 × ($\sqrt{3}$ / 2) = **10$\sqrt{3}$ m** (environ 17,32 m).  
   b. Portée horizontale OH = OA × cos(60°) = 20 × ($\dfrac{1}{2}$) = **10 m**.
2. Flèche à 45° :
   - OH' = OA × cos(45°) = 20 × ($\sqrt{2}$ / 2) = **10$\sqrt{2}$ m** (environ 14,14 m).  
   - AH' = OA × sin(45°) = 20 × ($\sqrt{2}$ / 2) = **10$\sqrt{2}$ m**.
3. Comme OM = ($\dfrac{3}{4}$) OA et les vecteurs sont de même sens, la longueur est OM = ($\dfrac{3}{4}$) × 20 = **15 mètres**.

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est la valeur exacte de cos(60°) ?  
A. $\sqrt{3}$ / 2  
B. $\dfrac{1}{2}$  
C. $\sqrt{2}$ / 2  
D. 1  
*Réponse correcte :* B  
*Explication :* cos(60°) = $\dfrac{1}{2}$ = 0,5.

**Question 2 :** Quelle est la valeur exacte de sin(45°) ?  
A. $\dfrac{1}{2}$  
B. $\sqrt{3}$ / 2  
C. $\sqrt{2}$ / 2  
D. 1  
*Réponse correcte :* C  
*Explication :* sin(45°) = cos(45°) = $\sqrt{2}$ / 2.

**Question 3 :** Si deux vecteurs non nuls vérifient u = -2 v, que peut-on dire d'eux ?  
A. Ils sont perpendiculaires  
B. Ils sont colinéaires et de sens opposés  
C. Ils ont la même longueur  
D. Ils sont colinéaires et de même sens  
*Réponse correcte :* B  
*Explication :* Comme k = -2 est négatif, les vecteurs sont colinéaires de sens contraires.

**Question 4 :** Que vaut tan(45°) ?  
A. 0  
B. $\dfrac{1}{2}$  
C. 1  
D. $\sqrt{3}$  
*Réponse correcte :* C  
*Explication :* tan(45°) = sin(45°) / cos(45°) = 1.

**Question 5 :** Si le vecteur $\overrightarrow{AB}$ est colinéaire au vecteur $\overrightarrow{AC}$, que peut-on affirmer ?  
A. ABC est un triangle rectangle  
B. Les points A, B et C sont alignés  
C. Les droites (AB) et (AC) sont sécantes non confondues  
D. AB = AC  
*Réponse correcte :* B  
*Explication :* La colinéarité de deux vecteurs ayant un point commun A prouve l'alignement des points A, B et C.

**Question 6 :** Quelle est la valeur exacte de tan(60°) ?  
A. $\sqrt{3}$ / 3  
B. 1  
C. $\sqrt{3}$  
D. 2  
*Réponse correcte :* C  
*Explication :* tan(60°) = sin(60°) / cos(60°) = ($\sqrt{3}$/2) / ($\dfrac{1}{2}$) = $\sqrt{3}$.

**Question 7 :** Quelle égalité trigonométrique est toujours vérifiée pour tout angle α ?  
A. $\cos^{2}$(α) + $\sin^{2}$(α) = 1  
B. cos(α) + sin(α) = 1  
C. tan(α) = cos(α) / sin(α)  
D. sin(2α) = 2 sin(α)  
*Réponse correcte :* A  
*Explication :* $\cos^{2}$(α) + $\sin^{2}$(α) = 1 est la relation fondamentale de Pythagore en trigonométrie.

**Question 8 :** Si sin(30°) = $\dfrac{1}{2}$, que vaut cos(30°) ?  
A. $\dfrac{1}{2}$  
B. $\sqrt{3}$ / 2  
C. $\sqrt{2}$ / 2  
D. 0  
*Réponse correcte :* B  
*Explication :* D'après le tableau des valeurs remarquables, cos(30°) = $\sqrt{3}$ / 2.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.