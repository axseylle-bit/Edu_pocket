# SÉQUENCE 13 : DIVISION DANS N (PARTIE A) – DIVISEURS ET NOMBRES PREMIERS

**Discipline :** Mathématiques  
**Classe :** Cinquième (5ème) – Collège  
**Trimestre :** 2ème Trimestre  
**Palier 3 :** Géométrie du plan, Nombres entiers et Fractions  
**Quota horaire :** 4 heures hebdomadaires — 2 séances de cours de 50 min + 2 séances TD/remédiation de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

## 🎯 Compétence visée de la séquence
À l'issue de cette séquence, l'élève de 5ème sera capable de :
1. Maîtriser la division euclidienne dans l'ensemble des entiers naturels N et mobiliser les critères de divisibilité (par 2, 3, 4, 5, 9 et 10).
2. Définir rigoureusement un nombre premier et reconnaître les nombres premiers inférieurs à 30.
3. Décomposer un nombre entier naturel en un produit de facteurs premiers et exprimer cette décomposition à l'aide de puissances.

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités du professeur | Activités de l'élève | Traces écrites & Matériel |
| :--- | :--- | :--- | :--- | :--- |
| **Phase 1 : Mobilisation des prérequis** | 15 minutes | Fait rechercher les diviseurs de 12, 15 et 7. | Écrit les divisions exactes : 12 = 1 × 12 = 2 × 6 = 3 × 4. Constate que 7 n'a que deux diviseurs. | Tableau, cahier de brouillon. |
| **Phase 2 : Acquisition & Institutionnalisation** | 50 minutes | Définit un nombre premier (exactement 2 diviseurs : 1 et lui-même). Établit le crible d'Ératosthène jusqu'à 30. Enseigne la méthode des divisions successives pour décomposer en facteurs premiers. | Note la définition, retient pourquoi 1 n'est pas premier, pratique la décomposition en colonne avec les puissances. | Cahier de cours, règles de décomposition. |
| **Phase 3 : Consolidation & Entraînement** | 35 minutes | Propose des nombres à décomposer : 60, 84, 180, 200. | Décompose pas à pas, écrit sous forme $a^{2}$ × $b^{3}$ × ... | Fiche de TD, ardoise. |
| **Phase 4 : Évaluation & Intégration** | 20 minutes | Soumet un problème de conditionnement équitable de régimes de bananes et sacs de cacao à Oyem. | Utilise la décomposition en facteurs premiers pour trouver tous les partages possibles sans reste. | Cahier de devoir. |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : MULTIPLES, DIVISEURS ET CRITÈRES DE DIVISIBILITÉ

### 1. Rappel : La division euclidienne
Effectuer la division euclidienne d'un entier naturel **a** (le dividende) par un entier naturel non nul **b** (le diviseur), c'est trouver deux entiers naturels uniques **q** (le quotient) et **r** (le reste) tels que :
> **a = b × q + r** avec **r < b**

* Lorsque le reste est nul (**r = 0**), on a : **a = b × q**.
* On dit alors indifféremment que :
  * **a est un multiple de b**.
  * **b est un diviseur de a**.
  * **a est divisible par b**.

---

### 2. Les critères de divisibilité officiels
Pour savoir si un nombre entier est divisible par un autre sans effectuer la division posée :
1. **Par 2 :** Son dernier chiffre (chiffre des unités) est pair : **0, 2, 4, 6 ou 8**.
2. **Par 5 :** Son dernier chiffre est **0 ou 5**.
3. **Par 10 :** Son dernier chiffre est **0**.
4. **Par 4 :** Le nombre formé par ses **deux derniers chiffres** est un multiple de 4 (ex: $3\,524$ est divisible par 4 car 24 = 4 × 6).
5. **Par 3 :** La **somme de tous ses chiffres** est un multiple de 3 (ex: 471 car 4 + 7 + 1 = 12 et 12 est dans la table de 3).
6. **Par 9 :** La **somme de tous ses chiffres** est un multiple de 9 (ex: $5\,832$ car 5 + 8 + 3 + 2 = 18 et 18 = 9 × 2).

---

### 3. Recherche méthodique de tous les diviseurs d'un entier
Pour trouver tous les diviseurs d'un nombre entier, on cherche tous les produits de deux entiers naturels égaux à ce nombre, en testant les entiers dans l'ordre croissant : 1, 2, 3, 4, 5...

#### Exemple résolu : Trouver tous les diviseurs de 36 :
* 36 = 1 × 36
* 36 = 2 × 18
* 36 = 3 × 12
* 36 = 4 × 9
* 36 n'est pas divisible par 5 (ne finit ni par 0 ni par 5)
* 36 = 6 × 6
* La liste ordonnée des diviseurs de 36 est : **1 ; 2 ; 3 ; 4 ; 6 ; 9 ; 12 ; 18 ; 36** (9 diviseurs au total).

---

### 💡 L'Astuce PhiloPocket
> **Attention à ne pas oublier le chiffre 1 ni le nombre lui-même !**  
> Pour n'importe quel nombre entier n supérieur à 1, il possède TOUJOURS au minimum deux diviseurs évidents : **1 et lui-même**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : LES NOMBRES PREMIERS ET LA DÉCOMPOSITION EN FACTEURS PREMIERS

### 1. Définition fondamentale d'un nombre premier
> **Un nombre entier naturel est dit PREMIER s'il possède exactement DEUX diviseurs distincts : 1 et lui-même.**

#### Cas particuliers indispensables :
* **Le nombre 0 n'est pas premier** car il admet une infinité de diviseurs (tout nombre non nul divise 0).
* **Le nombre 1 N'EST PAS PREMIER** car il ne possède qu'un **seul et unique diviseur** (lui-même : 1).
* **Le nombre 2 est le SEUL nombre premier pair** (tous les autres pairs sont divisibles par 2).

---

### 2. Liste des nombres premiers inférieurs à 30 (À connaître par cœur)
Il y en a exactement 10 :
> **2 ; 3 ; 5 ; 7 ; 11 ; 13 ; 17 ; 19 ; 23 ; 29**

*(Entre 30 et 50, on trouve également : 31 ; 37 ; 41 ; 43 ; 47).*

---

### 3. Théorème fondamental de l'arithmétique
> **Tout nombre entier naturel supérieur ou égal à 2 peut se décomposer de façon unique en un produit de facteurs premiers.**

#### Méthode des divisions successives en colonne :
Pour décomposer un entier en produit de facteurs premiers :
1. On teste si le nombre est divisible par le plus petit nombre premier (2). Tant qu'il est divisible par 2, on divise par 2.
2. Lorsqu'il n'est plus divisible par 2, on teste le nombre premier suivant (3), puis (5), puis (7), etc.
3. On s'arrête lorsque le quotient obtenu est égal à 1.

#### Exemple guidé 1 : Décomposition de 60
```
  60 | 2   (60 ÷ 2 = 30)
  30 | 2   (30 ÷ 2 = 15)
  15 | 3   (15 ÷ 3 = 5)
   5 | 5   (5 ÷ 5 = 1)
   1 |
```
* Le produit des facteurs premiers est : 60 = 2 × 2 × 3 × 5.
* En écriture avec puissances : **60 = $2^{2}$ × 3 × 5**.

#### Exemple guidé 2 : Décomposition de 84
* 84 ÷ 2 = 42
* 42 ÷ 2 = 21
* 21 ÷ 3 = 7
* 7 ÷ 7 = 1
* En écriture avec puissances : **84 = $2^{2}$ × 3 × 7**.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 FICHE DE TRAVAUX DIRIGÉS (TD)

### Niveau 1 : Exercices d'application directe (Socle)

#### Exercice 1
1. Parmi les nombres suivants, lesquels sont divisibles par 2 ? Par 3 ? Par 5 ? Par 9 ?  
   Nombres : 144 ; 235 ; 510 ; $1\,089$ ; 720.
2. Parmi la liste suivante, identifier les nombres premiers :  
   9 ; 13 ; 21 ; 27 ; 29 ; 31 ; 39 ; 41.

#### Exercice 2
Donner la liste de tous les diviseurs de chacun des nombres suivants :  
1. 24  
2. 45  
3. 17  
4. 50  

---

### Niveau 2 : Exercices d'entraînement et de raisonnement

#### Exercice 3
Décomposer en produit de facteurs premiers en utilisant la disposition en colonne, puis écrire le résultat avec des puissances :  
1. 72  
2. 120  
3. 180  
4. 225  
5. 300  

#### Exercice 4
On donne les décompositions de deux nombres A et B :  
* A = $2^{3}$ × $3^{2}$ × 5  
* B = $2^{2}$ × 3 × 7  
1. Calculer la valeur numérique entière de A et de B.
2. Le nombre A est-il divisible par 10 ? Justifier sans refaire la division.
3. Le nombre B est-il un multiple de 4 ? Justifier à l'aide de sa décomposition.

---

### Niveau 3 : Situation complexe d'intégration (Contexte gabonais)

#### Exercice 5 (Situation problème)
Dans une plantation villageoise d'Oyem (province du Woleu-Ntem), une coopérative agricole récolte :
* **180 régimes de bananes plantain.**
* **120 sacs de manioc doux.**

Le président de la coopérative souhaite constituer des paniers de vivres strictement identiques pour ravitailler plusieurs cantines scolaires du département du Woleu.
Chaque panier doit contenir exactement le même nombre de régimes de bananes et le même nombre de sacs de manioc, **sans qu'il ne reste aucun aliment à la coopérative**.

1. Décomposer 180 et 120 en produits de facteurs premiers à l'aide de puissances.
2. Est-il possible de constituer 15 paniers identiques ? Si oui, donner le contenu de chaque panier.
3. Est-il possible de constituer 25 paniers identiques ? Justifier à l'aide des critères de divisibilité ou des facteurs premiers.
4. Trouver le plus grand nombre possible de paniers identiques que la coopérative peut constituer. Donner la composition précise de chaque panier (combien de régimes de bananes et combien de sacs de manioc).

---

### 🎓 CORRIGÉ INTÉGRAL DU TD (GUIDE ENSEIGNANT & ÉLÈVE)

### Corrigé Exercice 1
1. **Critères de divisibilité :**  
   * **Divisibles par 2 (pairs) :** 144 ; 510 ; 720.  
   * **Divisibles par 3 (somme des chiffres multiple de 3) :**  
     - 144 (1+4+4=9)  
     - 510 (5+1+0=6)  
     - $1\,089$ (1+0+8+9=18)  
     - 720 (7+2+0=9)  
   * **Divisibles par 5 (terminent par 0 ou 5) :** 235 ; 510 ; 720.  
   * **Divisibles par 9 (somme des chiffres multiple de 9) :** 144 ; $1\,089$ ; 720.  
2. **Nombres premiers :**  
   * **13** (diviseurs : 1 et 13)  
   * **29** (diviseurs : 1 et 29)  
   * **31** (diviseurs : 1 et 31)  
   * **41** (diviseurs : 1 et 41)  
   *(9=3×3 ; 21=3×7 ; 27=3×9 ; 39=3×13 ne sont pas premiers).*

### Corrigé Exercice 2
1. Diviseurs de 24 : **1 ; 2 ; 3 ; 4 ; 6 ; 8 ; 12 ; 24**  
2. Diviseurs de 45 : **1 ; 3 ; 5 ; 9 ; 15 ; 45**  
3. Diviseurs de 17 : **1 ; 17** (17 est un nombre premier)  
4. Diviseurs de 50 : **1 ; 2 ; 5 ; 10 ; 25 ; 50**  

### Corrigé Exercice 3
1. 72 = 2 × 36 = 2 × 2 × 18 = 2 × 2 × 2 × 9 = 2 × 2 × 2 × 3 × 3 = **$2^{3}$ × $3^{2}$**  
2. 120 = 120 ÷ 2 = 60 ÷ 2 = 30 ÷ 2 = 15 ÷ 3 = 5 ÷ 5 = 1 → **120 = $2^{3}$ × 3 × 5**  
3. 180 = 180 ÷ 2 = 90 ÷ 2 = 45 ÷ 3 = 15 ÷ 3 = 5 ÷ 5 = 1 → **180 = $2^{2}$ × $3^{2}$ × 5**  
4. 225 = 225 ÷ 3 = 75 ÷ 3 = 25 ÷ 5 = 5 ÷ 5 = 1 → **225 = $3^{2}$ × $5^{2}$**  
5. 300 = 300 ÷ 2 = 150 ÷ 2 = 75 ÷ 3 = 25 ÷ 5 = 5 ÷ 5 = 1 → **300 = $2^{2}$ × 3 × $5^{2}$**  

### Corrigé Exercice 4
1. **Valeurs numériques :**  
   * A = $2^{3}$ × $3^{2}$ × 5 = 8 × 9 × 5 = 72 × 5 = **360**  
   * B = $2^{2}$ × 3 × 7 = 4 × 3 × 7 = 12 × 7 = **84**  
2. **Divisibilité de A par 10 :**  
   10 = 2 × 5. Dans la décomposition de A, on a à la fois le facteur 2 et le facteur 5 (2 × 5 = 10). Donc A est obligatoirement **divisible par 10**.  
3. **Multiplicité de B par 4 :**  
   B contient le facteur $2^{2}$ = 4. B s'écrit donc 4 × (3 × 7) = 4 × 21. B est donc bien un **multiple de 4**.

### Corrigé Exercice 5 (Situation gabonaise)
1. **Décompositions :**  
   * 180 = **$2^{2}$ × $3^{2}$ × 5**  
   * 120 = **$2^{3}$ × 3 × 5**  
2. **15 paniers :**  
   15 = 3 × 5. Le produit 3 × 5 divise à la fois 180 et 120.  
   * Bananes par panier : 180 ÷ 15 = **12 régimes**.  
   * Sacs de manioc par panier : 120 ÷ 15 = **8 sacs**.  
   C'est donc parfaitement **possible**.  
3. **25 paniers :**  
   25 = 5 × 5 = $5^{2}$. Or, dans la décomposition de 120 et de 180, le facteur 5 n'apparaît qu'une seule fois (5¹). Ni 180 ni 120 ne sont divisibles par 25. C'est donc **impossible**.  
4. **Plus grand nombre de paniers (PGCD) :**  
   Pour trouver le plus grand diviseur commun, on prend les facteurs premiers communs avec leur plus petit exposant :  
   Facteurs communs : $2^{2}$ × 3¹ × 5¹ = 4 × 3 × 5 = **60**.  
   La coopérative peut donc constituer au maximum **60 paniers identiques**.  
   * Composition de chaque panier :  
     - Bananes : 180 ÷ 60 = **3 régimes de bananes plantain**.  
     - Manioc : 120 ÷ 60 = **2 sacs de manioc**.

---


## Solutions détaillées des Travaux Dirigés

Retrouvez l'ensemble des résolutions pas-à-pas et grilles de vérification méthodologiques rédigées selon les critères de notation IPN.


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### ❓ Mini-Quiz PhiloPocket (8 questions interactives QCM)

### Question 1
Pourquoi le nombre 1 n'est-il pas un nombre premier ?  
- A) Parce qu'il est impair  
- B) Parce qu'il ne possède qu'un seul diviseur (lui-même)  
- C) Parce qu'il est trop petit  
- D) Parce qu'il divise tous les nombres  
> **Réponse : B**
> *Explication :* La définition exige exactement deux diviseurs distincts (1 et lui-même). Or 1 n'a qu'un seul diviseur.

### Question 2
Quel est le seul nombre premier pair ?  
- A) 0  
- B) 2  
- C) 4  
- D) Il n'y en a aucun  
> **Réponse : B**
> *Explication :* 2 est premier (diviseurs : 1 et 2). Tous les autres pairs sont divisibles par 2 et possèdent donc au moins 3 diviseurs.

### Question 3
Lequel de ces nombres est un nombre premier ?  
- A) 15  
- B) 21  
- C) 27  
- D) 29  
> **Réponse : D**
> *Explication :* 29 n'est divisible que par 1 et par 29. (15 = 3 × 5 ; 21 = 3 × 7 ; 27 = 3 × 9).

### Question 4
Quelle est la décomposition en produit de facteurs premiers de 36 ?  
- A) 4 × 9  
- B) $2^{2}$ × $3^{2}$  
- C) $6^{2}$  
- D) 2 × 18  
> **Réponse : B**
> *Explication :* 4 et 9 ne sont pas premiers. La décomposition en facteurs premiers exige des nombres premiers : $2^{2}$ × $3^{2}$ (car 2 et 3 sont premiers).

### Question 5
Un nombre est divisible par 9 si :  
- A) Il se termine par 9  
- B) Il est impair  
- C) La somme de tous ses chiffres est un multiple de 9  
- D) Il se termine par 3  
> **Réponse : C**
> *Explication :* C'est le critère de divisibilité officiel par 9.

### Question 6
Combien de diviseurs possède le nombre premier 19 ?  
- A) 1 seul  
- B) Exactement 2  
- C) 3  
- D) Une infinité  
> **Réponse : B**
> *Explication :* Tout nombre premier possède exactement 2 diviseurs : 1 et lui-même.

### Question 7
Quelle est la décomposition de 50 en produit de facteurs premiers ?  
- A) 5 × 10  
- B) 2 × 25  
- C) 2 × $5^{2}$  
- D) $2^{2}$ × 5  
> **Réponse : C**
> *Explication :* 50 = 2 × 25 = 2 × 5 × 5 = 2 × $5^{2}$.

### Question 8
Si un nombre entier se termine par 0, il est obligatoirement divisible par :  
- A) 2, 5 et 10  
- B) 3 et 9  
- C) 4 uniquement  
- D) Aucun nombre  
> **Réponse : A**
> *Explication :* Tout nombre se terminant par 0 est à la fois pair (divisible par 2), termine par 0 (divisible par 5) et multiple de 10.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.