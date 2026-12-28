# SÉQUENCE 12 : ARITHMÉTIQUE (PGCD, PPCM) ET PROPRIÉTÉ DE THALÈS DANS LE TRIANGLE

**Discipline :** Mathématiques  
**Classe :** Quatrième (4ème) – Collège  
**Trimestre :** 2ème Trimestre  
**Palier 3 :** Triangle rectangle, Arithmétique, Thalès, Trigonométrie, Équations et Translation (Semaines 13 à 17)  
**Semaine de l'année :** Semaine 14 (Semaine 2 du 2ème Trimestre)  
**Quota horaire :** 4 heures hebdomadaires — 2 séances de cours de 50 min + 2 séances TD/remédiation de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'apprenant de 4ème sera capable de :
1. **Déterminer le PGCD et le PPCM** de deux entiers naturels par décomposition en produit de facteurs premiers ou par l'algorithme des soustractions/divisions.
2. **Rendre une fraction irréductible** en divisant numérateur et dénominateur par leur PGCD.
3. **Résoudre des problèmes concrets d'arithmétique** (répartition équitable de lots sans reste, périodicité de rencontres d'horaires de transport gabonais).
4. **Énoncer la propriété de Thalès dans un triangle** découpé par une droite parallèle à l'un de ses côtés.
5. **Écrire les trois rapports égaux de Thalès** : $\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$.
6. **Calculer des longueurs inaccessibles** par produit en croix (hauteur d'un arbre d'Okoumé ou d'un phare côtier à Port-Gentil).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le problème de deux navettes maritimes reliant Libreville à Port-Gentil (l'une part tous les 6 jours, l'autre tous les 8 jours) et la mesure de l'ombre d'un grand arbre. | Recherche les jours de départ simultanés (multiples) et compare les triangles formés par les rayons solaires parallèles. | Calendrier, schémas de triangles semblables, ardoise. |
| **2. Apprentissage systématique** | 1 séance de 50 min | Institutionnalise le PGCD et PPCM, détaille la méthode des facteurs premiers, puis énonce le théorème de Thalès dans le triangle et le rapport des 3 côtés. | Note les définitions, apprend à dresser l'arbre des facteurs premiers, formalise les 3 rapports égaux de Thalès avec rigueur. | Cahier de cours : définitions encadrées, égalité de Thalès mise en valeur. |
| **3. Entraînement / Réinvestissement** | 1 séance de 50 min | Propose des exercices progressifs : calculs de PGCD/PPCM, simplifications de fractions, calculs de longueurs par Thalès. | S'exerce en autonomie puis en binôme, applique le produit en croix pour déterminer la 4ème proportionnelle. | Fiche de TD niveaux 1 et 2. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Propose une situation d'ingénierie forestière à Makokou et un mini-quiz d'auto-évaluation. | Mobilise PGCD pour le conditionnement de caisses de bois et Thalès pour mesurer la hauteur de la canopée. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : ARITHMÉTIQUE DANS N (PGCD, PPCM ET FRACTIONS IRRÉDUCTIBLES)

### 1. Situation-problème introductive (Contexte gabonais)
À la coopérative des planteurs de cacao d'**Oyem** (Woleu-Ntem), le gérant dispose de **120 kg de cacao de première qualité** et de **180 kg de café robusta**.
Il souhaite composer des colis cadeaux identiques contenant chacun le même nombre de sacs de cacao et de sacs de café, en utilisant la totalité de la marchandise sans aucun reste.
- Quel est le nombre maximal de colis identiques qu'il peut constituer ?
- Combien de sacs de cacao et de café contiendra chaque colis ?

---

### 2. Cours magistral : PGCD et PPCM

#### A. Le PGCD (Plus Grand Commun Diviseur)
- **Définition :** Soient a et b deux entiers naturels non nuls. Le **PGCD(a, b)** est le plus grand nombre entier qui divise à la fois a et b.
- **Méthode par décomposition en facteurs premiers :**
  1. Décomposer chaque nombre en produit de facteurs premiers (2, 3, 5, 7, 11...).
  2. Le PGCD est le produit des facteurs premiers **communs**, chacun étant affecté de son **plus petit exposant**.
- *Exemple d'Oyem :* Déterminer PGCD(120, 180).
  - 120 = $2^{3}$ × 3¹ × 5¹
  - 180 = $2^{2}$ × $3^{2}$ × 5¹
  - Facteurs communs avec les plus petits exposants : $2^{2}$ × 3¹ × 5¹ = 4 × 3 × 5 = **60**.
  - **PGCD(120, 180) = 60**.
  - Le gérant peut confectionner au maximum **60 colis** (chacun avec $\dfrac{120}{60}$ = 2 sacs de cacao et $\dfrac{180}{60}$ = 3 sacs de café).

#### B. Application fondamentale : Rendre une fraction irréductible
Pour rendre une fraction irréductible en une seule étape, on divise son numérateur et son dénominateur par leur PGCD :
- $\dfrac{120}{180}$ = (120 ÷ 60) / (180 ÷ 60) = **$\dfrac{2}{3}$**.

#### C. Le PPCM (Plus Petit Commun Multiple)
- **Définition :** Le **PPCM(a, b)** est le plus petit entier naturel non nul qui est multiple à la fois de a et de b.
- **Règle pratique :** C'est le produit de **tous les facteurs premiers** (communs ou non), chacun affecté de son **plus grand exposant**.
- *Exemple :* Déterminer PPCM(12, 18).
  - 12 = $2^{2}$ × 3¹
  - 18 = 2¹ × $3^{2}$
  - Facteurs avec plus grands exposants : $2^{2}$ × $3^{2}$ = 4 × 9 = **36**.
  - **PPCM(12, 18) = 36**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : LA PROPRIÉTÉ DE THALÈS DANS LE TRIANGLE

### 1. Théorème de Thalès (Configuration du triangle)
- **Énoncé officiel :** Soit un triangle ABC.
  Soit M un point du segment [AB] et N un point du segment [AC].
  **Si la droite (MN) est parallèle à la droite (BC)**,
  alors les longueurs des côtés du petit triangle AMN sont proportionnelles aux longueurs des côtés du grand triangle ABC.
- **Égalité des trois rapports :**
  **$\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$**

---

### 2. Modèle de calcul d'une longueur manquante
*Exemple guidé :* Dans le triangle ABC :
- AB = 10 cm, AC = 15 cm, BC = 12 cm.
- M est un point de [AB] tel que AM = 4 cm.
- La parallèle à (BC) passant par M coupe [AC] en N.
Calculer les longueurs AN et MN.

- **Rédaction type :**
  1. **Données :** Dans le triangle ABC, le point M appartient à [AB], le point N appartient à [AC], et les droites (MN) et (BC) sont parallèles.
  2. **Propriété :** D'après le théorème de Thalès, on a l'égalité des rapports :  
     **$\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$**
  3. **Remplacement par les valeurs numériques :**  
     $\dfrac{4}{10}$ = $\dfrac{AN}{15}$ = $\dfrac{MN}{12}$
  4. **Calculs par produit en croix :**  
     - Pour AN : AN = (4 × 15) / 10 = $\dfrac{60}{10}$ = **6 cm**.  
     - Pour MN : MN = (4 × 12) / 10 = $\dfrac{48}{10}$ = **4,8 cm**.

---

### 3. Astuces PhiloPocket 💡 & Pièges à éviter ⚠️

> 💡 **Astuce PhiloPocket : Comment mémoriser le bon ordre des rapports de Thalès ?**
> Pense toujours à : **« Petit triangle sur Grand triangle »** !
> - Numérateurs : côtés du petit triangle AMN (AM, AN, MN).  
> - Dénominateurs : côtés correspondants du grand triangle ABC (AB, AC, BC).  
> Le sommet commun A doit toujours figurer dans les deux premiers rapports !
> 
> ⚠️ **Piège classique : Ne jamais utiliser Thalès sans prouver ou vérifier le parallélisme !**
> L'égalité $\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ n'est valable que si (MN) est rigoureusement parallèle à (BC).

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de Travaux Dirigés (TD) à 3 niveaux

### Niveau 1 : Application directe et automatismes (Socle fondamental)

**Exercice 1 : Calculs de PGCD et simplifications**
1. Décomposer en produits de facteurs premiers les nombres 84 et 126.
2. En déduire PGCD(84, 126).
3. Rendre la fraction $\dfrac{84}{126}$ irréductible.
4. Calculer PPCM(15, 20).

**Exercice 2 : Application directe de Thalès**
Sur la figure ci-contre, les droites (DE) et (BC) sont parallèles :
- AD = 3 cm, AB = 9 cm, AE = 4 cm, BC = 12 cm.
1. Écrire l'égalité des trois rapports de Thalès.
2. Calculer la longueur AC, puis en déduire EC.
3. Calculer la longueur DE.

---

### Niveau 2 : Entraînement et consolidation (Analyse et justification)

**Exercice 3 : Périodicité et rotation des bus à Libreville**
À la gare routière de Libreville, deux lignes de bus suburbains partent ensemble à 6h00 du matin :
- Les bus de la ligne A (vers Ntoum) partent toutes les 45 minutes.
- Les bus de la ligne B (vers Akanda) partent toutes les 30 minutes.
1. Décomposer 45 et 30 en facteurs premiers.
2. Calculer le PPCM de 45 et 30.
3. À quelle heure exacte ces deux bus partiront-ils à nouveau simultanément pour la première fois ?

**Exercice 4 : Calcul de longueurs avec inversion de rapports**
Soit un triangle PQR tel que PQ = 8 cm, PR = 10 cm et QR = 6 cm.
Soit S un point de [PQ] tel que QS = 2 cm. La parallèle à (QR) passant par S coupe [PR] en T.
1. Calculer la longueur PS.
2. Appliquer le théorème de Thalès pour calculer PT et ST.

---

### Niveau 3 : Problème de synthèse en contexte gabonais (Compétence intégrée)

**Exercice 5 : Mesure d'un arbre géant d'Okoumé dans la forêt de la Lopé**
Lors d'une mission botanique dans le Parc National de la Lopé, un écologiste souhaite mesurer la hauteur d'un arbre géant d'Okoumé [AB] vertical sans avoir à grimper à sa cime.
Il plante verticalement dans le sol horizontal un bâton de repère [CD] de 2 mètres de hauteur, à 18 mètres du pied de l'arbre (le point C est à la cime du bâton, D est au sol).
En se couchant au sol au point O, son œil aligne parfaitement le sommet du bâton C et le sommet de l'arbre A :
- La distance entre l'œil O et le pied du bâton D est OD = 3 mètres.
- L'arbre, le bâton et le sol forment deux triangles imbriqués ODC et OBA, avec (CD) // (AB) car tous deux verticaux.
1. Démontrer que la droite (CD) est parallèle à la droite (AB).
2. Calculer la distance totale entre l'observateur O et le pied de l'arbre B.
3. En appliquant la propriété de Thalès, calculer la hauteur totale AB de l'arbre d'Okoumé.

---


## Solutions détaillées des Travaux Dirigés

### Corrigé Niveau 1
**Exercice 1 :** (2 pts)
1. 84 = $2^{2}$ × 3 × 7  
   126 = 2 × $3^{2}$ × 7. (0,5 pt)
2. PGCD(84, 126) = 2¹ × 3¹ × 7¹ = **42**. (0,5 pt)
3. $\dfrac{84}{126}$ = (84 ÷ 42) / (126 ÷ 42) = **$\dfrac{2}{3}$**. (0,5 pt)
4. 15 = 3 × 5 ; 20 = $2^{2}$ × 5. PPCM(15, 20) = $2^{2}$ × 3 × 5 = **60**. (0,5 pt)

**Exercice 2 :** (2 pts)
1. Comme (DE) // (BC), d'après Thalès : $\dfrac{AD}{AB}$ = $\dfrac{AE}{AC}$ = $\dfrac{DE}{BC}$. (0,5 pt)
2. $\dfrac{3}{9}$ = $\dfrac{4}{AC}$ => AC = (9 × 4) / 3 = $\dfrac{36}{3}$ = **12 cm**.  
   EC = AC - AE = 12 - 4 = **8 cm**. (0,75 pt)
3. $\dfrac{3}{9}$ = $\dfrac{DE}{12}$ => DE = (3 × 12) / 9 = $\dfrac{36}{9}$ = **4 cm**. (0,75 pt)

---

### Corrigé Niveau 2
**Exercice 3 :** (2,5 pts)
1. 45 = $3^{2}$ × 5 ; 30 = 2 × 3 × 5. (0,5 pt)
2. PPCM(45, 30) = 2 × $3^{2}$ × 5 = 2 × 9 × 5 = **90 minutes** (soit 1h30). (1 pt)
3. 6h00 + 1h30 = **7h30**. Les deux bus repartiront ensemble à 7h30. (1 pt)

**Exercice 4 :** (2,5 pts)
1. Le point S est sur [PQ], donc PS = PQ - QS = 8 - 2 = **6 cm**. (0,5 pt)
2. (ST) // (QR), d'après Thalès : $\dfrac{PS}{PQ}$ = $\dfrac{PT}{PR}$ = $\dfrac{ST}{QR}$.  
   $\dfrac{6}{8}$ = $\dfrac{PT}{10}$ = $\dfrac{ST}{6}$.  
   - PT = (6 × 10) / 8 = $\dfrac{60}{8}$ = **7,5 cm**. (1 pt)  
   - ST = (6 × 6) / 8 = $\dfrac{36}{8}$ = **4,5 cm**. (1 pt)

---

### Corrigé Niveau 3 (Arbre géant de la Lopé) (3 pts)
1. Le bâton (CD) et l'arbre (AB) sont tous les deux verticaux au sol horizontal, ils sont donc perpendiculaires à la même droite (OB).  
   Propriété : Deux droites perpendiculaires à une même troisième sont parallèles entre elles.  
   Conclusion : **(CD) // (AB)**. (1 pt)
2. La distance OB = OD + DB = 3 m + 18 m = **21 mètres**. (0,5 pt)
3. Dans le triangle OAB, D appartient à [OB], C appartient à [OA], et (CD) // (AB).  
   D'après le théorème de Thalès :  
   $\dfrac{OD}{OB}$ = $\dfrac{OC}{OA}$ = $\dfrac{CD}{AB}$  
   $\dfrac{3}{21}$ = $\dfrac{2}{AB}$  
   AB = (21 × 2) / 3 = $\dfrac{42}{3}$ = **14 mètres**.  
   L'arbre d'Okoumé mesure exactement **14 mètres de haut**. (1,5 pt)

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### ❓ Mini-Quiz PhiloPocket (8 questions interactives QCM)

### Question 1
Quelle est la décomposition en produit de facteurs premiers de 36 ?
- A) 4 × 9
- B) $2^{2}$ × $3^{2}$
- C) $6^{2}$
- D) $2^{3}$ × 3
*Réponse correcte :* **B**  
*Explication :* Les facteurs premiers sont 2 et 3 : $2^{2}$ × $3^{2}$ = 4 × 9 = 36.

### Question 2
Quel est le PGCD de 24 et 36 ?
- A) 6
- B) 12
- C) 72
- D) 4
*Réponse correcte :* **B**  
*Explication :* 24 = $2^{3}$ × 3 et 36 = $2^{2}$ × $3^{2}$. Facteurs communs avec plus petits exposants : $2^{2}$ × 3 = 12.

### Question 3
Quel est le PPCM de 6 et 8 ?
- A) 2
- B) 24
- C) 48
- D) 14
*Réponse correcte :* **B**  
*Explication :* Multiples de 6 : 6, 12, 18, 24, 30... Multiples de 8 : 8, 16, 24, 32... Le premier commun est 24.

### Question 4
Que permet d'obtenir immédiatement la division du numérateur et du dénominateur d'une fraction par leur PGCD ?
- A) Une fraction décimale
- B) La fraction irréductible
- C) L'inverse de la fraction
- D) Un nombre négatif
*Réponse correcte :* **B**  
*Explication :* En simplifiant par le PGCD, on élimine tous les diviseurs communs, ce qui donne la fraction irréductible.

### Question 5
Quelle condition géométrique est INDISPENSABLE pour appliquer les rapports de Thalès $\dfrac{AM}{AB}$ = $\dfrac{AN}{AC}$ = $\dfrac{MN}{BC}$ ?
- A) Un angle droit
- B) Que les droites (MN) et (BC) soient parallèles
- C) Que le triangle soit isocèle
- D) Que M soit le milieu de [AB]
*Réponse correcte :* **B**  
*Explication :* Le parallélisme des droites (MN) et (BC) est la condition nécessaire et suffisante du théorème de Thalès.

### Question 6
Dans un triangle ABC, M est sur [AB] et N sur [AC] avec (MN) // (BC). Si AM = 2 cm, AB = 6 cm et BC = 15 cm, que vaut MN ?
- A) 5 cm
- B) 7,5 cm
- C) 10 cm
- D) 30 cm
*Réponse correcte :* **A**  
*Explication :* Rapport : $\dfrac{AM}{AB}$ = $\dfrac{MN}{BC}$ => $\dfrac{2}{6}$ = $\dfrac{MN}{15}$ => MN = (2 × 15) / 6 = $\dfrac{30}{6}$ = 5 cm.

### Question 7
Si $\dfrac{AM}{AB}$ = $\dfrac{1}{3}$, que peut-on dire des longueurs des côtés du triangle AMN par rapport à ABC ?
- A) Elles sont trois fois plus grandes
- B) Elles sont divisées par 3 (réduction de rapport $\dfrac{1}{3}$)
- C) Elles sont égales
- D) On ne peut pas savoir
*Réponse correcte :* **B**  
*Explication :* Le triangle AMN est une réduction du triangle ABC de rapport k = $\dfrac{1}{3}$.

### Question 8
Deux entiers sont dits premiers entre eux si :
- A) Ils sont tous les deux pairs
- B) Leur PGCD est égal à 1
- C) Leur somme est un nombre premier
- D) Ils se terminent par 7
*Réponse correcte :* **B**  
*Explication :* Par définition, deux entiers n'ayant aucun autre diviseur commun que 1 ont pour PGCD 1 et sont appelés premiers entre eux.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.