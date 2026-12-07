# SÉQUENCE 11 : ASSOCIATION DES CONDUCTEURS OHMIQUES

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format APC / IPN Gabon)

| MOMENTS DIDACTIQUES | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Mobilisation des prérequis** *(10 min)* | • Pose un problème technique : *« Un réparateur d'appareils électroniques à Libreville a besoin d'une résistance de 150 Ω pour réparer un téléviseur, mais il ne possède dans sa boîte que des résistors de 100 Ω et de 50 Ω. Que peut-il faire ? Et s'il veut une résistance plus petite que celles dont il dispose ? »* | • Proposent d'associer ou de combiner plusieurs résistors ensemble.<br>• Évoquent les montages en série et en dérivation. | **Introduction : La résistance équivalente**<br>• On peut remplacer un groupe de conducteurs ohmiques par un conducteur unique équivalent de résistance **Req**. |
| **2. Recherche & Découverte** *(50 min)* | • **Activité 1 (Association en série) :**<br>- Réalise un circuit avec deux résistors R1 et R2 branchés en série.<br>- Mesure la tension totale U et les tensions partielles U1 et U2.<br>- Applique la loi d'additivité des tensions : U = U1 + U2.<br>- Exprime chaque tension par la loi d'Ohm : Req × I = R1 × I + R2 × I.<br>- Établit la formule : **Req = R1 + R2 + ... + Rn**.<br>- Fait constater : **Req est toujours supérieure à la plus grande des résistances associées**.<br>• **Activité 2 (Association en dérivation / parallèle) :**<br>- Réalise un circuit avec R1 et R2 branchés en dérivation sous la même tension U.<br>- Mesure l'intensité principale I et les intensités dérivées I1 et I2.<br>- Applique la loi des nœuds : I = I1 + I2.<br>- Exprime les intensités : U / Req = U / R1 + U / R2.<br>- Établit la relation générale : **1 / Req = 1 / R1 + 1 / R2**.<br>- Déduit la formule pratique pour deux résistors : **Req = (R1 × R2) / (R1 + R2)**.<br>- Fait constater : **Req est toujours inférieure à la plus petite des résistances associées**.<br>• **Activité 3 (Cas particuliers remarquables) :**<br>- n résistors identiques de valeur R en série : **Req = n × R**.<br>- n résistors identiques de valeur R en dérivation : **Req = R / n**.<br>• **Activité 4 (Applications pratiques) :**<br>- Adaptation des circuits, protection de composants, diviseurs de tension. | • Mesurent à l'ohmmètre les résistances équivalentes de montages en série et en dérivation.<br>• Comparent les valeurs mesurées aux valeurs calculées théoriquement.<br>• Retiennent les deux formules fondamentales : somme simple en série, produit sur somme en dérivation.<br>• Résolvent des exercices de recherche de la résistance équivalente de circuits mixtes. | **I. Association en série**<br>• Les résistors sont traversés par le même courant I.<br>• **Formule : Req = R1 + R2 + ... + Rn**.<br>• Req est plus grande que chaque résistance individuelle.<br>• Si n résistors identiques : **Req = n × R**.<br><br>**II. Association en dérivation (parallèle)**<br>• Soumis à la même tension U.<br>• **Formule : 1 / Req = 1 / R1 + 1 / R2 + ...**<br>• Pour deux résistors :<br>• **Req = (R1 × R2) / (R1 + R2)**.<br>• Req est plus petite que la plus petite des résistances.<br>• Si n résistors identiques : **Req = R / n**.<br><br>**III. Intérêt pratique**<br>• Obtenir une valeur de résistance précise non disponible dans le commerce. |
| **3. Synthèse & Institutionnalisation** *(30 min)* | • Résume les deux comportements dans un tableau synoptique comparatif.<br>• Insiste sur l'astuce de calcul : vérifier systématiquement que Req_série > R_max et que Req_dérivation < R_min. | • Copient le tableau de synthèse et les exemples types d'application dans leur cahier de physique. | **Règle de contrôle :**<br>• En série : la résistance augmente.<br>• En dérivation : la résistance diminue. |
| **4. Évaluation formative** *(30 min)* | • Exercice d'application : calcul de la résistance équivalente de R1 = 30 Ω et R2 = 20 Ω branchés en série, puis branchés en dérivation. | • Calculent Req_série = 30 + 20 = 50 Ω ; Req_der = (30 × 20) / (30 + 20) = 600 / 50 = 12 Ω. | Correction collective au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. La notion de conducteur ohmique équivalent
Dans un circuit électronique, il est fréquent de trouver plusieurs résistors connectés ensemble :
- On appelle **conducteur ohmique équivalent** (de résistance notée **Req** ou **Re**) un conducteur ohmique unique qui, soumis à la même tension globale U, laisserait passer exactement la même intensité totale I que l'ensemble du groupe de résistors qu'il remplace.
- L'étude des associations permet de concevoir des circuits sur mesure, même si l'on ne possède pas la valeur exacte en stock.

### 2. Association de conducteurs ohmiques en série
Des résistors sont associés en **série** lorsqu'ils sont branchés les uns à la suite des autres, sur une même branche, de façon à être traversés par le **même courant électrique d'intensité I** :
- **Loi physique appliquée** : La loi d'additivité des tensions dans un circuit en série stipule que la tension totale U aux bornes du groupement est égale à la somme des tensions aux bornes de chaque résistor :
  **U = U1 + U2 + ... + Un**
- En remplaçant chaque tension par la Loi d'Ohm (U = Req × I, U1 = R1 × I, U2 = R2 × I) :
  Req × I = (R1 + R2 + ... + Rn) × I

#### Formule de la résistance équivalente en série :
**Req = R1 + R2 + ... + Rn**

- **Propriété essentielle** : La résistance équivalente d'une association en série est égale à la **somme arithmétique** des résistances individuelles.
- **Règle de grandeur** : **Req est toujours strictement supérieure à la plus grande des résistances associées** (Req > R_max).
- **Cas particulier de n résistors identiques de résistance R en série :**
  **Req = n × R**
  *(Exemple : 4 résistors de 25 Ω en série donnent Req = 4 × 25 = 100 Ω).*

### 3. Association de conducteurs ohmiques en dérivation (en parallèle)
Des résistors sont associés en **dérivation (en parallèle)** lorsqu'ils sont connectés aux deux mêmes nœuds du circuit, de façon à être tous soumis à la **même tension électrique U** entre leurs bornes :
- **Loi physique appliquée** : La loi des nœuds stipule que l'intensité principale I arrivant au nœud est égale à la somme des intensités dérivées qui traversent chaque branche :
  **I = I1 + I2 + ... + In**
- En remplaçant chaque intensité par son expression issue de la Loi d'Ohm (I = U / Req, I1 = U / R1, I2 = U / R2) :
  U / Req = (U / R1) + (U / R2) + ...

#### Formule générale de l'association en dérivation :
**1 / Req = 1 / R1 + 1 / R2 + ... + 1 / Rn**

L'inverse de la résistance équivalente est égal à la somme des inverses des résistances individuelles.

#### Formule simplifiée pour DEUX résistors en dérivation (à retenir absolument) :
En réduisant au même dénominateur, on obtient la célèbre règle du **« produit sur la somme »** :

**Req = (R1 × R2) / (R1 + R2)**

- **Propriété essentielle** : **La résistance équivalente d'une association en dérivation est toujours strictement inférieure à la plus petite des résistances associées** (Req < R_min).
- **Cas particulier de n résistors identiques de résistance R en dérivation :**
  **Req = R / n**
  *(Exemple : 3 résistors de 60 Ω branchés en dérivation donnent Req = 60 / 3 = 20 Ω).*

### 4. Tableau comparatif synoptique

| CARACTÉRISTIQUES | MONTAGE EN SÉRIE | MONTAGE EN DÉRIVATION |
| :--- | :--- | :--- |
| **Disposition** | À la suite les uns des autres | En branches parallèles entre 2 nœuds |
| **Grandeur commune** | Même intensité **I** | Même tension **U** |
| **Loi fondamentale** | Additivité des tensions : U = U1 + U2 | Loi des nœuds : I = I1 + I2 |
| **Formule de Req** | **Req = R1 + R2** | **Req = (R1 × R2) / (R1 + R2)** |
| **Cas de n résistors identiques** | **Req = n × R** | **Req = R / n** |
| **Évolution de la résistance** | Elle **augmente** (Req > R_max) | Elle **diminue** (Req < R_min) |

---

---

## III. Travaux Dirigés progressifs & Exercices d'entraînement — [Palier Essentiel]

### QCM interactif

**1. Lorsque deux conducteurs ohmiques de résistances R1 = 40 Ω et R2 = 60 Ω sont branchés en SÉRIE, la résistance équivalente vaut :**
- [ ] A) 24 Ω
- [ ] B) 50 Ω
- [x] C) 100 Ω
- [ ] D) 2 400 Ω
*Explication : En série, les résistances s'additionnent simplement : Req = R1 + R2 = 40 + 60 = 100 Ω.*

**2. Lorsque deux conducteurs ohmiques de résistances R1 = 30 Ω et R2 = 60 Ω sont branchés en DÉRIVATION, la résistance équivalente vaut :**
- [ ] A) 90 Ω
- [ ] B) 45 Ω
- [x] C) 20 Ω
- [ ] D) 15 Ω
*Explication : Formule produit sur somme : Req = (30 × 60) / (30 + 60) = 1 800 / 90 = 20 Ω.*

**3. Si l'on branche en dérivation cinq résistors identiques ayant chacun une résistance R = 100 Ω, quelle est la résistance équivalente ?**
- [ ] A) 500 Ω
- [ ] B) 100 Ω
- [x] C) 20 Ω
- [ ] D) 5 Ω
*Explication : Pour n résistors identiques en dérivation : Req = R / n = 100 / 5 = 20 Ω.*

**4. Si l'on branche en série quatre résistors identiques ayant chacun une résistance R = 25 Ω, la résistance équivalente est de :**
- [ ] A) 6,25 Ω
- [ ] B) 25 Ω
- [ ] C) 50 Ω
- [x] D) 100 Ω
*Explication : Pour n résistors identiques en série : Req = n × R = 4 × 25 = 100 Ω.*

**5. Dans un montage en dérivation, la résistance équivalente est toujours :**
- [ ] A) Plus grande que la plus grande des résistances
- [ ] B) Égale à la moyenne des résistances
- [x] C) Plus petite que la plus petite des résistances
- [ ] D) Nulle
*Explication : Ajouter une branche en dérivation offre un chemin supplémentaire aux électrons, ce qui abaisse toujours la résistance globale.*

**6. Deux résistors sont branchés en série dans un circuit. Si le courant qui traverse le premier vaut 0,5 A, quel courant traverse le second ?**
- [ ] A) 0,25 A
- [x] B) 0,5 A
- [ ] C) 1,0 A
- [ ] D) 0 A
*Explication : Dans un circuit en série sans dérivation, l'intensité du courant est identique en tout point du circuit.*

**7. Quelle formule permet de calculer directement la résistance équivalente de deux résistors R1 et R2 en dérivation ?**
- [ ] A) Req = R1 + R2
- [ ] B) Req = (R1 + R2) / (R1 × R2)
- [x] C) Req = (R1 × R2) / (R1 + R2)
- [ ] D) Req = R1 × R2
*Explication : C'est la relation fondamentale obtenue en réduisant 1/Req = 1/R1 + 1/R2 au même dénominateur.*

**8. Si l'on dispose de résistors de 10 Ω, comment en associer pour obtenir une résistance équivalente de 15 Ω ?**
- [ ] A) Trois résistors en série
- [ ] B) Deux résistors en dérivation
- [x] C) Un résistor de 10 Ω en série avec deux résistors de 10 Ω en dérivation
- [ ] D) Impossible avec ces composants
*Explication : Deux résistors de 10 Ω en dérivation donnent 10 / 2 = 5 Ω. En y ajoutant en série un troisième résistor de 10 Ω, on obtient 5 + 10 = 15 Ω.*


## Solutions détaillées des Travaux Dirigés

Résolutions pas-à-pas et grilles de vérification méthodologiques des exercices d'application.

---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### Contexte
Dans l'atelier de maintenance électronique du lycée technique de Libreville, des élèves de 3ème fabriquent un boîtier d'alimentation régulée pour un capteur environnemental qui doit être déployé dans la forêt de la Mondah.
Le circuit d'entrée nécessite impérativement une résistance équivalente globale **Req_cible = 40 Ω**.
Dans son tiroir de composants, l'élève Nze ne dispose que d'un lot de résistors standards identiques ayant tous une résistance **R = 60 Ω** et d'un lot de résistors de **R' = 20 Ω**.
Nze propose d'associer un résistor de 60 Ω avec deux résistors de 20 Ω. Son camarade Ondo n'est pas d'accord sur la façon de les assembler et propose un autre montage.

### Consignes / Travail demandé
1. Calcule la résistance équivalente R_serie obtenue si l'on branche en série un résistor R1 = 60 Ω et un résistor R2 = 20 Ω. Ce montage convient-il à l'objectif de 40 Ω ?
2. Calcule la résistance équivalente R_der obtenue si l'on branche en dérivation deux résistors R1 = 60 Ω et R2 = 30 Ω.
3. Propose deux montages différents permettant d'obtenir exactement la résistance requise Req_cible = 40 Ω :
   - **Montage 1 :** en utilisant uniquement des résistors de 60 Ω et de 20 Ω.
   - **Montage 2 :** en utilisant un montage mixte (association série et dérivation).
4. Pour le montage retenu délivrant Req = 40 Ω, alimenté sous une tension continue constante **U = 12 V**, calcule :
   - L'intensité totale I_totale débitée par l'alimentation.
   - La puissance électrique totale consommée par le groupement.

### Barème de notation critérié (20 points)

| CRITÈRES | INDICATEURS OBSERVABLES | PONDÉRATION |
| :--- | :--- | :--- |
| **C1. Pertinence de la production** | • Maîtrise des formules d'association en série (somme) et en dérivation (produit sur somme).<br>• Mobilisation de la Loi d'Ohm (I = U / Req) et de la puissance (P = U × I).<br>• Conception logique de circuits équivalents. | **5 points**<br>(2 pts formules association, 2 pts lois d'Ohm/puissance, 1 pt logique montage) |
| **C2. Utilisation correcte des outils de la discipline** | • Calcul montage série :<br>- R_serie = 60 + 20 = **80 Ω** (ne convient pas car 80 Ω ≠ 40 Ω).<br>• Calcul montage dérivation :<br>- R_der = (60 × 30) / (60 + 30) = 1 800 / 90 = **20 Ω**.<br>• Solutions pour obtenir 40 Ω :<br>- *Solution A (Série) :* Deux résistors de 20 Ω en série : Req = 20 + 20 = **40 Ω**.<br>- *Solution B (Mixte) :* Deux résistors de 60 Ω en dérivation (Req1 = 60 / 2 = 30 Ω) branchés en série avec un résistor de 10 Ω (ou deux de 20 en dérivation) ; ou encore : deux résistors de 60 Ω en dérivation donnant 30 Ω, plus un diviseur adapté.<br>- *Solution C (Mixte très élégante) :* Trois résistors de 60 Ω : deux en série (120 Ω) en parallèle avec un de 60 Ω → Req = (120 × 60) / (120 + 60) = 7 200 / 180 = **40 Ω** !<br>• Calculs électriques sous U = 12 V (avec Req = 40 Ω) :<br>- I_totale = U / Req = 12 V / 40 Ω = **0,3 A** (300 mA).<br>- Puissance totale : P_totale = U × I = 12 V × 0,3 A = **3,6 W** (ou P = U² / Req = 144 / 40 = 3,6 W). | **8 points**<br>(1 pt R_serie, 1 pt R_der, 3 pts conception valide pour 40 Ω, 3 pts calculs I et P) |
| **C3. Cohérence du raisonnement** | • Justification théorique rigoureuse : en série, la résistance augmente (80 Ω > 40 Ω), alors qu'en dérivation elle diminue ; pour atteindre 40 Ω, il fallait combiner astucieusement les deux effets.<br>• Vérification des valeurs limites et respect strict des conditions du cahier des charges. | **4 points**<br>(2 pts justification théorique, 2 pts vérification cohérence) |
| **C4. Critère de perfectionnement** | • Dessin technique propre et soigné des schémas de circuits avec symboles normalisés, rigueur des unités physiques (Ω, V, A, W). | **3 points** |

---
