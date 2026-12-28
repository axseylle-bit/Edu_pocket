# Séquence 23 : Problèmes de Systèmes et Fonctions affines appliquées

**Niveau :** Troisième (3ème)  
**Discipline :** Mathématiques  
**Trimestre :** 3  
**Semaine IPN :** Semaine 28 (Séquences 46 et 47)  
**Domaines :** Algèbre / Organisation et gestion de données / Modélisation  
**Références IPN Gabon :** Programme officiel 2026-2027 – Résolution de problèmes concrets du premier degré à deux inconnues et applications économiques des fonctions affines (choix de forfaits, seuil de rentabilité).

---

## I. Situation-problème contextualisée (Gabon)

Un entrepreneur de Franceville (province du Haut-Ogooué) monte un atelier de sérigraphie et d'impression de pagnes et tee-shirts aux couleurs des Panthères du Gabon pour un grand tournoi sportif national :

1. **Achat de tee-shirts et de casquettes (Système à 2 inconnues) :**
   Il effectue deux commandes auprès d'un grossiste textile de Libreville :
   - Commande 1 : 40 tee-shirts et 30 casquettes pour un montant total de $290\,000$ FCFA.
   - Commande 2 : 25 tee-shirts et 50 casquettes pour un montant total de $275\,000$ FCFA.
   L'entrepreneur souhaite connaître le prix d'achat unitaire d'un tee-shirt et d'une casquette.

2. **Choix du forfait de télécommunication (Fonctions affines) :**
   Pour la gestion de ses commandes en ligne, il compare deux abonnements internet mobile proposés par les opérateurs de téléphonie au Gabon :
   - **Formule A (Sans engagement) :** 0 FCFA d'abonnement fixe, mais 250 FCFA par gigaoctet (Go) consommé.
   - **Formule B (Abonnement pro) :** Abonnement mensuel fixe de $4\,500$ FCFA plus 100 FCFA par gigaoctet consommé.

**Défis posés aux élèves de 3ème :**
- Modéliser la commande textile sous forme d'un système de deux équations à deux inconnues et calculer le prix unitaire d'un tee-shirt et d'une casquette.
- Exprimer le coût mensuel de chaque formule internet sous la forme de fonctions affines f(x) et g(x).
- Déterminer algébriquement et graphiquement le volume de données internet pour lequel les deux formules coûtent exactement le même prix, et conseiller l'entrepreneur selon sa consommation mensuelle estimée à 40 Go.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Modélisation et résolution de problèmes à deux inconnues

Pour résoudre un problème concret à l'aide d'un système de deux équations à deux inconnues, on suit rigoureusement les quatre étapes suivantes :

#### Étape 1 : Choix et identification claire des inconnues
On désigne par des lettres (généralement x et y) les grandeurs cherchées en précisant leurs unités.
*Exemple :* Soit x le prix d'un tee-shirt (en FCFA) et y le prix d'une casquette (en FCFA).

#### Étape 2 : Mise en équations du texte
On traduit chaque phrase ou condition du problème par une égalité mathématique.
- Commande 1 : 40x + 30y = $290\,000$
- Commande 2 : 25x + 50y = $275\,000$

#### Étape 3 : Résolution algébrique du système
On résout le système par substitution ou combinaison linéaire.
Simplifions d'abord les équations en divisant par 10 :
{ 4x + 3y = $29\,000$   (E1)
{ 2,5x + 5y = $27\,500$ (ou en divisant par 25 : x + 2y = $11\,000$) (E2)

À partir de (E2) simplifiée : x = $11\,000$ - 2y.
Substituons dans (E1) :
4($11\,000$ - 2y) + 3y = $29\,000$
$44\,000$ - 8y + 3y = $29\,000$
-5y = $29\,000$ - $44\,000$ = -$15\,000$
y = -$15\,000$ / (-5) = $3\,000$ FCFA.

Calcul de x :
x = $11\,000$ - 2($3\,000$) = $11\,000$ - $6\,000$ = $5\,000$ FCFA.

#### Étape 4 : Vérification et conclusion contextualisée
- 40 × $5\,000$ + 30 × $3\,000$ = $200\,000$ + $90\,000$ = $290\,000$ FCFA (exact).
- 25 × $5\,000$ + 50 × $3\,000$ = $125\,000$ + $150\,000$ = $275\,000$ FCFA (exact).
Conclusion : Un tee-shirt coûte **$5\,000$ FCFA** et une casquette coûte **$3\,000$ FCFA**.

---

### B. Fonctions affines appliquées à l'économie et seuil de rentabilité

#### 1. Modélisation par des fonctions
- Une situation à coût proportionnel sans montant initial se modélise par une **fonction linéaire** : **f(x) = ax**. Sa représentation graphique est une droite passant par l'origine O(0 ; 0).
- Une situation comprenant un montant fixe (abonnement, droit d'inscription, prise en charge) et un coût unitaire proportionnel se modélise par une **fonction affine** : **g(x) = ax + b**. Sa représentation graphique est une droite coupant l'axe des ordonnées au point (0 ; b).

#### 2. Détermination du seuil de rentabilité
Le seuil de rentabilité est la valeur de x pour laquelle deux offres ont exactement le même coût :
**f(x) = g(x)**  c'est-à-dire :
250x = 100x + $4\,500$
250x - 100x = $4\,500$
150x = $4\,500$  =>  **x = $\dfrac{4\,500}{150}$ = 30 Go**.

#### 3. Interprétation graphique et prise de décision
- Pour une consommation **inférieure à 30 Go** : la droite de la Formule A est en dessous de celle de la Formule B, donc la Formule A est la moins chère.
- Pour une consommation **supérieure à 30 Go** : la droite de la Formule B passe en dessous de celle de la Formule A, donc la Formule B devient plus avantageuse.
Pour l'entrepreneur de Franceville consommant 40 Go :
Formule A : 250 × 40 = $10\,000$ FCFA.
Formule B : $4\,500$ + 100 × 40 = $8\,500$ FCFA.
La Formule B lui fait économiser $1\,500$ FCFA par mois.

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Applications directes du cours (4 points)

#### Exercice 1.1
À la buvette d'un collège de Port-Gentil, 2 jus de bissap et 3 beignets coûtent $1\,300$ FCFA. Un jus de bissap et 4 beignets coûtent $1\,150$ FCFA.
Déterminer le prix d'un jus de bissap et le prix d'un beignet.

#### Exercice 1.2
Soient f(x) = 150x et g(x) = 80x + 1 400.
1. Calculer f(10) et g(10).
2. Résoudre l'équation f(x) = g(x).

---

### Niveau 2 : Entraînement et géométrie algébrique (6 points)

#### Exercice 2.1 : Problème géométrique avec périmètres
Un terrain rectangulaire à Oyem a un demi-périmètre égal à 68 mètres.
Si on augmente sa longueur de 5 mètres et qu'on diminue sa largeur de 3 mètres, son aire diminue de 11 m².
1. Écrire le système d'équations vérifié par la longueur L et la largeur l du terrain.
2. Déterminer les dimensions initiales de ce terrain.

#### Exercice 2.2 : Tarifs de photocopie
Un imprimeur de Libreville propose deux tarifs pour les livrets scolaires :
- Tarif 1 : 35 FCFA la page sans abonnement.
- Tarif 2 : Carte annuelle de $3\,000$ FCFA, puis 20 FCFA la page.
1. Exprimer le prix payé $P_1$(x) et $P_2$(x) en fonction du nombre de pages x.
2. À partir de combien de pages le Tarif 2 devient-il plus rentable que le Tarif 1 ?

---

### Niveau 3 : Approfondissement et modélisation complexe (10 points)

#### Exercice 3.1 : Transport fluvial de marchandises sur l'Ogooué
Une coopérative de Lambaréné transporte des régimes de bananes et des sacs de manioc par pirogue à moteur vers Port-Gentil.
- Une pirogue peut transporter au maximum une charge totale de $1\,200$ kg.
- Un régime de bananes pèse en moyenne 25 kg et rapporte un bénéfice net de $2\,000$ FCFA.
- Un sac de manioc pèse 40 kg et rapporte un bénéfice net de $3\,500$ FCFA.

1. Lors du voyage aller du lundi, la pirogue est chargée au maximum ($1\,200$ kg) avec un total de 36 colis (régimes de bananes et sacs de manioc combinés).
   a) Poser le système d'équations correspondant à ce chargement.
   b) Calculer le nombre de régimes de bananes et le nombre de sacs de manioc transportés.
   c) Calculer le bénéfice net total généré par ce voyage.

2. Étude comparée du carburant :
   Pour le trajet, le transporteur a le choix entre deux motorisations :
   - Moteur Classique : consommation de 15 litres par heure sans entretien préalable.
   - Moteur Éco-Performant : révision de $18\,000$ FCFA, mais consommation réduite à 9 litres par heure.
   Sachant que le litre de carburant pirogue coûte 600 FCFA :
   a) Exprimer le coût total C1(t) et C2(t) pour t heures de navigation.
   b) Déterminer le nombre d'heures de navigation à partir duquel le moteur Éco-Performant est rentabilisé.

---

## Solutions détaillées des Travaux Dirigés

### Solution 1.1
Soit x le prix du jus de bissap et y le prix d'un beignet :
{ 2x + 3y = $1\,300$  (E1)
{ x + 4y = $1\,150$   (E2)
De (E2), x = $1\,150$ - 4y.
Dans (E1) : 2($1\,150$ - 4y) + 3y = $1\,300$
$2\,300$ - 8y + 3y = $1\,300$
-5y = $1\,300$ - $2\,300$ = -$1\,000$  =>  y = 200 FCFA.
Puis x = $1\,150$ - 4(200) = $1\,150$ - 800 = 350 FCFA.
Un jus de bissap coûte **350 FCFA** et un beignet coûte **200 FCFA**.

### Solution 1.2
1. f(10) = 150 × 10 = **$1\,500$**.
   g(10) = 80 × 10 + $1\,400$ = 800 + $1\,400$ = **$2\,200$**.
2. 150x = 80x + $1\,400$
   70x = $1\,400$  =>  **x = 20**.

### Solution 2.1
1. Soit L la longueur et l la largeur :
   Demi-périmètre : L + l = 68.
   Nouvelle aire : (L + 5)(l - 3) = L × l - 11
   L × l - 3L + 5l - 15 = L × l - 11
   -3L + 5l = 15 - 11 = 4.
   Le système est :
   { L + l = 68
   { -3L + 5l = 4
2. De la première équation : L = 68 - l.
   Dans la deuxième : -3(68 - l) + 5l = 4
   -204 + 3l + 5l = 4
   8l = 208  =>  l = 26 mètres.
   Puis L = 68 - 26 = 42 mètres.
   La longueur initiale est **42 m** et la largeur initiale est **26 m**.

### Solution 2.2
1. $P_1$(x) = **35x** et $P_2$(x) = **20x + $3\,000$**.
2. Seuil : 35x = 20x + $3\,000$  =>  15x = $3\,000$  =>  x = 200 pages.
   À partir de **201 pages**, le Tarif 2 devient strictement plus économique.

### Solution 3.1
1. a) Soit x le nombre de régimes de bananes et y le nombre de sacs de manioc :
      { x + y = 36          (Nombre total de colis)
      { 25x + 40y = $1\,200$   (Masse totale en kg)
   b) De x + y = 36, on tire x = 36 - y.
      25(36 - y) + 40y = $1\,200$
      900 - 25y + 40y = $1\,200$
      15y = 300  =>  **y = 20 sacs de manioc**.
      x = 36 - 20 = **16 régimes de bananes**.
   c) Bénéfice net :
      B = 16 × $2\,000$ + 20 × $3\,500$ = $32\,000$ + $70\,000$ = **$102\,000$ FCFA**.

2. a) Coût horaire en carburant :
      Moteur Classique : 15 L × 600 FCFA = $9\,000$ FCFA/heure.
      Donc **C1(t) = $9\,000$t**.
      Moteur Éco : 9 L × 600 FCFA = $5\,400$ FCFA/heure.
      Donc **C2(t) = $5\,400$t + $18\,000$**.
   b) Seuil de rentabilité :
      $9\,000$t = $5\,400$t + $18\,000$
      $3\,600$t = $18\,000$  =>  **t = $\dfrac{18\,000}{3\,600}$ = 5 heures**.
      À partir de **5 heures de navigation**, le moteur Éco-Performant devient plus rentable.

---

## IV. Évaluation formative & QCM interactif (8 questions)

**Question 1 :**  
La première étape essentielle pour résoudre un problème mathématique par un système d'équations est :  
- A) Calculer le discriminant delta.  
- B) Choisir et définir précisément les inconnues et leurs unités.  
- C) Tracer une parabole.  
- D) Écrire immédiatement la réponse finale.  
*Réponse correcte :* B  
*Explication :* Identifier clairement ce que représentent les variables inconnues (par exemple x le prix unitaire d'un objet en FCFA) est le point de départ indispensable de toute modélisation.

**Question 2 :**  
Un éleveur de Mouila a des poules et des moutons. Il compte 20 têtes et 56 pattes. Combien a-t-il de moutons ?  
- A) 6 moutons  
- B) 8 moutons  
- C) 10 moutons  
- D) 12 moutons  
*Réponse correcte :* B  
*Explication :* Soit p les poules (2 pattes) et m les moutons (4 pattes) : p + m = 20 et 2p + 4m = 56. De p = 20 - m : 2(20 - m) + 4m = 56 => 40 + 2m = 56 => 2m = 16 => m = 8.

**Question 3 :**  
Quelle est la représentation graphique de la fonction affine f(x) = 300x + $2\,000$ ?  
- A) Une droite passant par l'origine O(0 ; 0).  
- B) Une droite coupant l'axe des ordonnées en y = $2\,000$ avec une pente de 300.  
- C) Une parabole orientée vers le haut.  
- D) Un cercle de centre (0 ; $2\,000$).  
*Réponse correcte :* B  
*Explication :* Une fonction affine y = ax + b a pour courbe une droite. L'ordonnée à l'origine est b = $2\,000$ et le coefficient directeur est a = 300.

**Question 4 :**  
Le coût d'un abonnement est f(x) = 150x + $1\,200$ et un autre est g(x) = 250x. Pour quelle valeur de x les deux abonnements sont-ils équivalents ?  
- A) x = 6  
- B) x = 8  
- C) x = 12  
- D) x = 15  
*Réponse correcte :* C  
*Explication :* 250x = 150x + $1\,200$ => 100x = $1\,200$ => x = 12.

**Question 5 :**  
Si le coût fixe d'une salle des fêtes à Moanda est de $50\,000$ FCFA et le traiteur coûte $3\,500$ FCFA par invité, quelle fonction modélise la dépense totale pour n invités ?  
- A) C(n) = $53\,500$n  
- B) C(n) = $3\,500$n + $50\,000$  
- C) C(n) = $50\,000$n + $3\,500$  
- D) C(n) = $\dfrac{n}{3\,500}$ + $50\,000$  
*Réponse correcte :* B  
*Explication :* La dépense totale est la somme de la part variable proportionnelle aux invités ($3\,500$n) et de la part fixe ($50\,000$).

**Question 6 :**  
Dans un repère, que représente l'abscisse du point d'intersection de deux fonctions de coût C1(x) et C2(x) ?  
- A) Le montant maximal des dépenses.  
- B) Le seuil de rentabilité où les deux coûts sont identiques.  
- C) La remise commerciale accordée.  
- D) Le taux de taxe sur la valeur ajoutée.  
*Réponse correcte :* B  
*Explication :* Au point d'intersection, C1(x) = C2(x). L'abscisse de ce point indique la quantité exacte pour laquelle les deux tarifs sont égaux (seuil d'indifférence ou de rentabilité).

**Question 7 :**  
La somme de deux nombres vaut 45 et leur différence vaut 15. Quels sont ces deux nombres ?  
- A) 25 et 20  
- B) 30 et 15  
- C) 35 et 10  
- D) 28 et 17  
*Réponse correcte :* B  
*Explication :* { x + y = 45 ; x - y = 15 }. En additionnant : 2x = 60 => x = 30. Puis y = 30 - 15 = 15.

**Question 8 :**  
Un tarif A propose 80 FCFA la minute de communication et un tarif B propose 50 FCFA la minute avec 900 FCFA d'abonnement. À partir de combien de minutes le tarif B est-il moins cher ?  
- A) 20 minutes  
- B) 30 minutes  
- C) 31 minutes  
- D) 45 minutes  
*Réponse correcte :* C  
*Explication :* 80x = 50x + 900 => 30x = 900 => x = 30 minutes. Le tarif B devient strictement moins cher dès la 31ème minute.
