# SÉQUENCE 22 & 23 : DIVISION DANS N (PGCD ET PPCM) ET TRIANGLES RECTANGLES

**Discipline :** Mathématiques  
**Classe :** Cinquième (5ème) – Collège  
**Trimestre :** 3ème Trimestre  
**Palier 5 :** Arithmétique avancée, Géométrie du triangle et Écritures fractionnaires  
**Semaine de l'année :** Semaine 23 (Semaine 1 du 3ème Trimestre)  
**Quota horaire :** 4 heures hebdomadaires — 2 séances de cours de 50 min + 2 séances TD/remédiation de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 5ème sera capable de :
1. Déterminer le PGCD (Plus Grand Commun Diviseur) et le PPCM (Plus Petit Commun Multiple) de deux entiers naturels à l'aide de leur décomposition en produit de facteurs premiers.
2. Résoudre des situations concrètes de répartition équitable (problèmes de partage sans reste via le PGCD) et de synchronisation d'événements périodiques (rencontres cycliques via le PPCM).
3. Définir le triangle rectangle, identifier l'hypoténuse comme le plus long côté opposé à l'angle droit et démontrer que ses deux angles aigus sont complémentaires (leur somme vaut 90°).
4. Énoncer et appliquer la propriété fondamentale du cercle circonscrit à un triangle rectangle : le centre du cercle circonscrit est le milieu de l'hypoténuse, et la médiane issue de l'angle droit mesure la moitié de l'hypoténuse.

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Matériel |
| :--- | :--- | :--- | :--- | :--- |
| **Phase 1 : Mobilisation des prérequis** | 20 minutes | Fait rappeler la décomposition en facteurs premiers (vue au Palier 3) et la définition d'un angle droit (équerre). | Décompose 24 et 36 en facteurs premiers, trace un triangle rectangle et repère l'angle droit. | Ardoise, cahier de brouillon, équerre. |
| **Phase 2 : Acquisition & Institutionnalisation** | 45 minutes | Formalise les méthodes de calcul du PGCD (produit des facteurs communs avec les plus petits exposants) et du PPCM (produit de tous les facteurs avec les plus grands exposants). Démontre la propriété du cercle circonscrit au triangle rectangle. | Note les définitions du PGCD/PPCM et la propriété du triangle rectangle inscrit dans un demi-cercle. Trace le cercle au compas. | Cahier de cours, compas, règle graduée. |
| **Phase 3 : Consolidation & Entraînement** | 40 minutes | Propose des exercices de calculs de PGCD/PPCM et de constructions géométriques de cercles circonscrits. | Résout les exercices d'arithmétique et démontre des égalités de longueurs dans des triangles rectangles. | Fiches de TD PhiloPocket, cahier d'exercices. |
| **Phase 4 : Évaluation & Intégration** | 15 minutes | Administre un test flash de 3 questions (PGCD de deux nombres, angle complémentaire, rayon du cercle circonscrit). | Répond individuellement et auto-évalue sa rigueur. | Fiche de diagnostic flash. |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : ARITHMÉTIQUE – PGCD, PPCM ET APPLICATIONS CONCRÈTES

### 1. Situation-problème introductive (Contexte gabonais)
À la gare ferroviaire d'Owendo, deux rames de transport de fret minéralier de la SETRAG circulent sur la ligne du Transgabonais :
- Le train Minier A effectue un aller-retour complet vers Ndjolé tous les **12 jours**.
- Le train Minier B effectue un aller-retour vers Booué tous les **18 jours**.
Aujourd'hui, 1er octobre, les deux trains partent ensemble de la gare d'Owendo.  
*Dans combien de jours se retrouveront-ils à nouveau simultanément au départ d'Owendo ?*

D'autre part, le chef de gare dispose de **72 gilets de sécurité orange** et de **54 casques de protection**. Il souhaite former le plus grand nombre d'équipes de maintenance identiques contenant chacune le même nombre de gilets et de casques, sans qu'il ne reste aucun équipement.  
*Combien d'équipes au maximum peut-il former ?*

---

### 2. Cours magistral : PGCD et PPCM par les Facteurs Premiers

#### A. Le PGCD (Plus Grand Commun Diviseur)
- **Définition :** Le PGCD de deux entiers naturels a et b est le plus grand nombre entier qui divise à la fois a et b. On le note **PGCD(a, b)**.
- **Règle de calcul pratique :**  
  Pour calculer le PGCD de deux nombres :  
  1. On décompose chaque nombre en produit de facteurs premiers.  
  2. On multiplie uniquement les **facteurs premiers communs**, chacun étant affecté de son **plus petit exposant**.

*Exemple pour 72 et 54 :*  
- 72 = 2 × 36 = 2 × 2 × 18 = 2 × 2 × 2 × 9 = **$2^{3}$ × $3^{2}$**  
- 54 = 2 × 27 = 2 × 3 × 9 = 2 × 3 × 3 × 3 = **2¹ × $3^{3}$**  
Facteurs communs : 2 et 3.  
Plus petit exposant pour 2 : 1 (soit 2¹).  
Plus petit exposant pour 3 : 2 (soit $3^{2}$).  
**PGCD(72, 54) = 2¹ × $3^{2}$ = 2 × 9 = 18**.  
Le chef de gare peut former au maximum **18 équipes identiques**.  
Chaque équipe recevra : 72 ÷ 18 = 4 gilets et 54 ÷ 18 = 3 casques.

#### B. Le PPCM (Plus Petit Commun Multiple)
- **Définition :** Le PPCM de deux entiers non nuls a et b est le plus petit entier naturel non nul qui est un multiple à la fois de a et de b. On le note **PPCM(a, b)**.
- **Règle de calcul pratique :**  
  Pour calculer le PPCM de deux nombres :  
  1. On décompose chaque nombre en produit de facteurs premiers.  
  2. On multiplie **tous les facteurs premiers** (communs et non communs), chacun étant affecté de son **plus grand exposant**.

*Exemple pour 12 et 18 :*  
- 12 = $2^{2}$ × 3¹  
- 18 = 2¹ × $3^{2}$  
Tous les facteurs : 2 et 3.  
Plus grand exposant pour 2 : 2 (soit $2^{2}$ = 4).  
Plus grand exposant pour 3 : 2 (soit $3^{2}$ = 9).  
**PPCM(12, 18) = $2^{2}$ × $3^{2}$ = 4 × 9 = 36**.  
Les deux trains miniers se retrouveront au départ dans exactement **36 jours** !

---

### 3. Astuces PhiloPocket 💡 & Pièges à éviter ⚠️

> 💡 **L'Astuce PhiloPocket : Comment mémoriser PGCD vs PPCM ?**  
> - **PGCD :** C'est un **Diviseur**, donc le résultat est **plus petit** ou égal aux nombres de départ. On prend les facteurs communs avec le *plus petit* exposant ! (Problèmes de découpage, de partage équitable, de sachets identiques).  
> - **PPCM :** C'est un **Multiple**, donc le résultat est **plus grand** ou égal aux nombres de départ. On prend tous les facteurs avec le *plus grand* exposant ! (Problèmes de feux clignotants, de coïncidences d'horaires, de tours de piste).

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : GÉOMÉTRIE – LE TRIANGLE RECTANGLE ET SON CERCLE CIRCONSCRIT

### 1. Vocabulaire et Propriétés angulaires du Triangle Rectangle
- Soit un triangle ABC rectangle en A :  
  - Le sommet A est le sommet de l'angle droit (90°).  
  - Les côtés [AB] et [AC] sont les côtés de l'angle droit.  
  - Le côté **[BC]**, opposé à l'angle droit, est appelé l'**hypoténuse**. C'est le côté le plus long du triangle.
- **Propriété des angles :**  
  Dans un triangle rectangle, la somme des deux angles aigus est égale à **90°**. On dit que les angles aigus sont **complémentaires**.  
  *Exemple :* Si ang(B) = 35°, alors ang(C) = 90° - 35° = 55°.

```
                  B
                  | \
                  |   \
                  |     \  Hypoténuse [BC]
                  |       \
                  A________C
                 Angle droit en A (90°)
```

---

### 2. Le Cercle Circonscrit à un Triangle Rectangle

> **Théorème fondamental du cercle circonscrit :**  
> Si un triangle ABC est rectangle en A, alors son cercle circonscrit a pour **centre le milieu O de son hypoténuse [BC]** et pour **diamètre l'hypoténuse [BC]**.  
> Le rayon du cercle circonscrit vaut : **R = $\dfrac{BC}{2}$**.

```
                         B
                       /   \
                     /   O   \  (O est le milieu de [BC])
                   /     |     \
                 A-------+-------C
                 OA = OB = OC = R
```

> **Propriété de la médiane :**  
> Dans un triangle ABC rectangle en A, la médiane issue du sommet de l'angle droit [AO] mesure la moitié de l'hypoténuse :  
> **OA = $\dfrac{BC}{2}$ = OB = OC**.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de Travaux Dirigés (TD) à 3 niveaux

### Niveau 1 : Application directe et automatismes (Socle fondamental)

**Exercice $1{,}1$ : Décompositions et PGCD / PPCM**  
1. Écrire la décomposition en produit de facteurs premiers de :  
   a) 40  
   b) 60  
2. En déduire :  
   a) PGCD(40, 60)  
   b) PPCM(40, 60)  

**Exercice $1{,}2$ : Angles dans un triangle rectangle**  
Soit EFG un triangle rectangle en E.  
1. Quel est le nom de l'hypoténuse ?  
2. Si l'angle ang(EFG) mesure 42°, calculer la mesure de l'angle ang(EGF).  

**Exercice $1{,}3$ : Cercle circonscrit**  
Soit IJK un triangle rectangle en I tel que l'hypoténuse JK = 8 cm.  
1. Où se situe le centre O du cercle circonscrit au triangle IJK ?  
2. Quel est le rayon de ce cercle circonscrit ?  
3. Que vaut la longueur du segment [OI] ? Justifier.  

---

### Niveau 2 : Entraînement et consolidation (Analyse et justification)

**Exercice $2{,}1$ : Rendre une fraction irréductible via le PGCD**  
On considère la fraction $\dfrac{168}{264}$.  
1. Décomposer 168 et 264 en facteurs premiers.  
2. Calculer PGCD(168, 264).  
3. Simplifier la fraction $\dfrac{168}{264}$ en une seule étape pour obtenir la fraction irréductible.  

**Exercice $2{,}2$ : Propriété réciproque du cercle**  
Soit un cercle de centre O et de diamètre [AB] mesurant 10 cm. Soit M un point quelconque du cercle distinct de A et B.  
1. Quelle est la longueur OM ?  
2. Quelle est la nature du triangle ABM ? Justifier par une propriété du cours.  

---

### Niveau 3 : Problème de synthèse en contexte gabonais (Compétence intégrée)

**Problème : Aménagement d'un ponton maritime à Port-Gentil**  
Dans la zone portuaire de Port-Gentil, une entreprise d'ingénierie côtière installe un ponton d'amarrage triangulaire sécurisé pour vedettes rapides.  
Le ponton est matérialisé par un triangle ABC rectangle en A.  
Les deux côtés de quai mesurent AB = 30 mètres et AC = 40 mètres. L'hypoténuse [BC] mesure exactement 50 mètres.  

1. **Partie Géométrique : La balise centrale**  
   Les ingénieurs installent une bouée lumineuse de repérage en un point O situé exactement au milieu du côté [BC].  
   a) Justifier que le point O est le centre du cercle circonscrit au triangle ABC.  
   b) Calculer le rayon de ce cercle de sécurité.  
   c) Démontrer que la distance entre la bouée O et le sommet A de l'angle droit est exactement de 25 mètres.  
   d) Si l'angle ang(ABC) mesure 53°, quelle est la mesure de l'angle ang(ACB) ?  

2. **Partie Arithmétique : Signalisation et Ravitaillement**  
   a) La balise de la bouée O émet un éclat lumineux vert toutes les **15 secondes**, tandis que le phare du port émet un éclat blanc toutes les **25 secondes**.  
   À 20h00, les deux feux s'allument exactement au même instant.  
   Après combien de secondes clignoteront-ils à nouveau ensemble ? Exprimer ce délai en minutes et secondes.  
   b) Pour sécuriser l'embarcadère, le contremaître dispose de **180 mètres de chaîne d'acier** et de **120 bouées flottantes**.  
   Il veut assembler un maximum de tronçons de sécurité identiques sans qu'il ne reste aucun maillon ni aucune bouée.  
   - Déterminer le nombre maximal de tronçons identiques réalisables à l'aide du PGCD.  
   - Quelle sera la composition de chaque tronçon ?  

---


## Solutions détaillées des Travaux Dirigés

### Corrigé Niveau 1
- **Exercice $1{,}1$ :**  
  1. 40 = 2 × 2 × 2 × 5 = **$2^{3}$ × 5** ; 60 = 2 × 2 × 3 × 5 = **$2^{2}$ × 3 × 5**. (1 pt)  
  2. a) PGCD(40, 60) = $2^{2}$ × 5 = 4 × 5 = **20**. (1 pt)  
     b) PPCM(40, 60) = $2^{3}$ × 3 × 5 = 8 × 3 × 5 = **120**. (1 pt)  

- **Exercice $1{,}2$ :**  
  1. L'hypoténuse est le côté opposé à l'angle droit en E, soit le segment **[FG]**. (0,5 pt)  
  2. Les angles aigus sont complémentaires : ang(EGF) = 90° - 42° = **48°**. (1 pt)  

- **Exercice $1{,}3$ :**  
  1. Le centre O est le **milieu de l'hypoténuse [JK]**. (0,5 pt)  
  2. Rayon = $\dfrac{JK}{2}$ = $\dfrac{8}{2}$ = **4 cm**. (0,5 pt)  
  3. [OI] est la médiane issue de l'angle droit, donc OI = $\dfrac{JK}{2}$ = **4 cm** (ou I appartient au cercle de centre O et de rayon 4 cm). (1 pt)  

---

### Corrigé Niveau 2
- **Exercice $2{,}1$ :**  
  1. 168 = $2^{3}$ × 3 × 7 ; 264 = $2^{3}$ × 3 × 11. (1 pt)  
  2. PGCD(168, 264) = $2^{3}$ × 3 = 8 × 3 = **24**. (1 pt)  
  3. En divisant par 24 : $\dfrac{168}{264}$ = (168 ÷ 24) / (264 ÷ 24) = **$\dfrac{7}{11}$**. La fraction $\dfrac{7}{11}$ est irréductible. (1 pt)  

- **Exercice $2{,}2$ :**  
  1. O étant le centre du cercle et M un point du cercle, OM est un rayon : OM = $\dfrac{10}{2}$ = **5 cm**. (1 pt)  
  2. Le triangle ABM est inscrit dans le cercle de diamètre l'un de ses côtés [AB]. Par conséquent, le triangle ABM est **rectangle en M**. (1 pt)  

---

### Corrigé Niveau 3 (Ponton de Port-Gentil)
1. **Partie Géométrique :**  
   a) ABC étant un triangle rectangle en A, son cercle circonscrit a pour diamètre son hypoténuse [BC] et pour centre le milieu O de cette hypoténuse. (1 pt)  
   b) Rayon R = $\dfrac{BC}{2}$ = $\dfrac{50}{2}$ = **25 mètres**. (1 pt)  
   c) Le point A est situé sur le cercle circonscrit, donc la distance OA est un rayon du cercle : OA = R = **25 mètres** (propriété de la médiane de l'angle droit). (1,5 pt)  
   d) ang(ACB) = 90° - 53° = **37°**. (1 pt)  

2. **Partie Arithmétique :**  
   a) 15 = 3 × 5 et 25 = $5^{2}$.  
      PPCM(15, 25) = 3 × $5^{2}$ = 3 × 25 = **75 secondes**.  
      Les deux feux clignoteront à nouveau ensemble après 75 s, soit **1 minute et 15 secondes** (à 20h01min15s). (1,5 pt)  
   b) 180 = $2^{2}$ × $3^{2}$ × 5 ; 120 = $2^{3}$ × 3 × 5.  
      PGCD(180, 120) = $2^{2}$ × 3 × 5 = 4 × 3 × 5 = **60**.  
      Le contremaître peut former au maximum **60 tronçons identiques**.  
      Chaque tronçon contiendra : 180 ÷ 60 = **3 mètres de chaîne** et 120 ÷ 60 = **2 bouées**. (2 pts)  

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### ❓ Mini-Quiz PhiloPocket (8 questions interactives QCM)

### Question 1
Quel est le PGCD de 24 et 36 ?  
- A) 6  
- B) 12  
- C) 72  
- D) 4  
> **Réponse : B**  
> *Explication :* 24 = $2^{3}$ × 3 et 36 = $2^{2}$ × $3^{2}$. PGCD = $2^{2}$ × 3 = 12.

---

### Question 2
Quel est le PPCM de 6 et 8 ?  
- A) 48  
- B) 2  
- C) 24  
- D) 14  
> **Réponse : C**  
> *Explication :* 6 = 2 × 3 et 8 = $2^{3}$. PPCM = $2^{3}$ × 3 = 8 × 3 = 24.

---

### Question 3
Dans un triangle rectangle, comment appelle-t-on le côté situé en face de l'angle droit ?  
- A) La médiatrice  
- B) L'hypoténuse  
- C) La hauteur  
- D) La diagonale  
> **Réponse : B**  
> *Explication :* L'hypoténuse est le côté opposé à l'angle droit et c'est le plus long côté du triangle rectangle.

---

### Question 4
Si un triangle est rectangle en B et que l'angle en A mesure 62°, quelle est la mesure de l'angle en C ?  
- A) 62°  
- B) 118°  
- C) 28°  
- D) 90°  
> **Réponse : C**  
> *Explication :* Les deux angles aigus sont complémentaires : 90° - 62° = 28°.

---

### Question 5
Où se trouve le centre du cercle circonscrit à un triangle rectangle ?  
- A) À l'intérieur du triangle au centre de gravité  
- B) Au sommet de l'angle droit  
- C) Au milieu de l'hypoténuse  
- D) À l'extérieur du triangle  
> **Réponse : C**  
> *Explication :* D'après le théorème du cercle circonscrit, son centre est exactement le milieu de l'hypoténuse.

---

### Question 6
Si l'hypoténuse d'un triangle rectangle mesure 14 cm, quelle est la longueur de la médiane issue de l'angle droit ?  
- A) 14 cm  
- B) 7 cm  
- C) 28 cm  
- D) On ne peut pas savoir sans les autres côtés  
> **Réponse : B**  
> *Explication :* La médiane issue de l'angle droit est égale au rayon du cercle circonscrit, soit la moitié de l'hypoténuse : $\dfrac{14}{2}$ = 7 cm.

---

### Question 7
Deux feux tricolores clignotent l'un toutes les 4 secondes, l'autre toutes les 6 secondes. Après combien de secondes se déclenchent-ils en même temps ?  
- A) 24 s  
- B) 10 s  
- C) 12 s  
- D) 2 s  
> **Réponse : C**  
> *Explication :* C'est le PPCM de 4 et 6 : multiples de 4 (4, 8, 12...), multiples de 6 (6, 12...). Le plus petit multiple commun est 12 secondes.

---

### Question 8
Si un fleuriste à Libreville a 30 roses et 45 lys, quel est le nombre maximal de bouquets identiques qu'il peut composer ?  
- A) 5 bouquets  
- B) 15 bouquets  
- C) 30 bouquets  
- D) 3 bouquets  
> **Réponse : B**  
> *Explication :* Le PGCD de 30 et 45 est 15 (30 = 15 × 2 et 45 = 15 × 3). Il peut faire 15 bouquets identiques de 2 roses et 3 lys.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.