# SÉQUENCE 17 : COORDONNÉES DE VECTEURS ET APPLICATIONS AFFINES (FONCTIONS LINÉAIRES ET AFFINES)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 3ème Trimestre  
**Palier 5 :** Coordonnées de vecteurs, Fonctions affines, Équations de droites, Systèmes d'équations et Cônes de révolution (Semaines 21 à 25)  
**Semaine de l'année :** Semaine 21 (Semaine 1 du 3ème Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Définir une fonction linéaire** : application qui, à tout nombre réel x, associe le nombre **f(x) = ax** (situation de proportionnalité de coefficient a).
2. **Définir une fonction affine** : application qui, à tout nombre réel x, associe le nombre **f(x) = ax + b** (avec a le coefficient directeur et b l'ordonnée à l'origine).
3. **Calculer l'image d'un nombre réel** par une fonction affine et déterminer l'**antécédent** d'un nombre réel en résolvant l'équation ax + b = y.
4. **Représenter graphiquement une fonction linéaire et une fonction affine** dans un repère orthonormé :
   - La représentation d'une fonction linéaire est une droite passant par l'origine O(0 ; 0).
   - La représentation d'une fonction affine est une droite passant par le point (0 ; b).
5. **Manipuler les coordonnées de vecteurs** : calculer les coordonnées de la somme $\vec{u} + \vec{v}$, du produit $k \times \vec{u}$, et vérifier la colinéarité par le produit en croix nul ($x y' - x' y = 0$).
6. **Résoudre des problèmes concrets de tarification et de facturation** au Gabon (forfaits de transport urbain en taxi-clando à Libreville, forfaits internet Mobile Money).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente deux grilles tarifaires de taxi à Libreville : course directe (proportionnelle à la distance) et course avec prise en charge fixe (forfait + kilométrage). | Identifie la situation de proportionnalité et la situation avec constante ajoutée. Remplit un tableau de valeurs comparatives. | Grille tarifaire, ardoise, règle graduée. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Formalise f(x) = ax (linéaire) et f(x) = ax + b (affine). Définit image et antécédent. Démontre la règle de tracé d'une droite avec deux points. | Calcule des images par substitution et des antécédents par équation. Trace les droites dans un repère orthonormé. | Cahier de cours : définitions encadrées, représentations graphiques. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose des exercices : calculs d'images, recherche d'antécédents, lecture graphique de a et b, calculs vectoriels analytiques. | Résout les équations ax + b = k. Trace des droites passant par l'origine ou par (0 ; b) au millimètre près. | Fiche de TD niveaux 1 et 2, papier millimétré. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet la comparaison de deux offres d'accès internet à Libreville et le mini-quiz PhiloPocket. | Mobilise fonctions affines pour déterminer le seuil de rentabilité de chaque offre. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : ALGÈBRE : FONCTIONS LINÉAIRES ET AFFINES (IMAGES ET ANTÉCÉDENTS)

### 1. Situation-problème introductive (Contexte gabonais)
À **Libreville**, une société de livraison de colis express propose deux tarifs :
- **Tarif 1 (Livraison classique) :** Le client paie $1\,500$ FCFA par kilogramme de colis transporté.
- **Tarif 2 (Livraison express prioritaire) :** Le client paie un abonnement mensuel fixe de $5\,000$ FCFA plus $1\,000$ FCFA par kilogramme transporté.
Soit x la masse en kilogrammes d'un colis.
1. Exprimer le prix $P_1$(x) payé avec le Tarif 1 en fonction de x. S'agit-il d'une situation de proportionnalité ?
2. Exprimer le prix $P_2$(x) payé avec le Tarif 2 en fonction de x. Pourquoi n'est-ce pas une situation de proportionnalité stricte ?
3. Calculer le coût pour un colis de 4 kg avec chaque tarif. Pour quelle masse x les deux tarifs sont-ils égaux ?

---

### 2. Cours magistral : Fonctions linéaires et affines

#### A. Fonction linéaire
- **Définition :** Une **fonction linéaire** est une fonction f qui, à tout nombre réel x, associe le nombre réel :
  **f(x) = a × x**  (où a est un nombre réel fixé appelé **coefficient** de linéarité).
- Une fonction linéaire modélise une **situation de proportionnalité**.
- **Image et Antécédent :**
  - L'**image** de x est f(x). Pour calculer l'image de 6 par f(x) = $1\,500$x, on calcule : f(6) = $1\,500$ × 6 = 9 000.
  - L'**antécédent** d'un nombre y est le nombre x tel que f(x) = y. Pour trouver l'antécédent de 15 000, on résout : $1\,500$x = $15\,000$ => x = 10 kg.

#### B. Fonction affine
- **Définition :** Une **fonction affine** est une fonction g qui, à tout nombre réel x, associe :
  **g(x) = a × x + b**  (où a et b sont des nombres réels fixés).
  - **a** est appelé le **coefficient directeur** (ou taux d'accroissement).
  - **b** est appelé l'**ordonnée à l'origine** (valeur de g lorsque x = 0 : g(0) = b).
- **Cas particuliers :**
  - Si b = 0 : g(x) = ax est une fonction linéaire (toute fonction linéaire est une fonction affine particulière).
  - Si a = 0 : g(x) = b est une **fonction constante** (sa représentation graphique est une droite horizontale parallèle à l'axe des abscisses).

#### C. Représentation graphique
Dans un repère orthonormé (O, I, J) :
1. La représentation graphique d'une fonction linéaire f(x) = ax est une **droite qui passe obligatoirement par l'origine O(0 ; 0)** du repère. Pour la tracer, il suffit de placer l'origine O et un second point (1 ; a).
2. La représentation graphique d'une fonction affine g(x) = ax + b est une **droite (d) qui ne passe pas par l'origine** (sauf si b = 0). Elle coupe l'axe des ordonnées au point de coordonnées **(0 ; b)**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : GÉOMÉTRIE ANALYTIQUE : COORDONNÉES VECTORIELLES ET OPÉRATIONS

### 1. Situation-problème introductive (Contexte gabonais)
Dans la zone portuaire d'**Owendo**, un chariot automatisé suit une trajectoire modélisée par le vecteur $\vec{u}$(3 ; 4) en 1 minute.
Un second chariot effectue successivement le trajet $\vec{u}$ suivi du trajet $\vec{v}$(-1 ; 2).
1. Quel est le déplacement total résultant de la combinaison des deux trajets ?
2. Si un chariot effectue 3 fois d'affilée le trajet $\vec{u}$, quelles sont les coordonnées du vecteur déplacement total $3\vec{u}$ ?
3. Quelle est la distance parcourue en ligne droite lors du trajet $\vec{u}$ ?

---

### 2. Cours magistral : Opérations analytiques sur les vecteurs

#### A. Somme de deux vecteurs
Soient deux vecteurs **$\vec{u}$(x ; y)** et **$\vec{v}$(x' ; y')** dans un repère orthonormé.
Le vecteur somme **($\vec{u} + \vec{v}$)** a pour coordonnées :
**($\vec{u} + \vec{v}$)(x + x' ; y + y')**.
*Exemple :* $\vec{u}$(3 ; 4) et $\vec{v}$(-1 ; 2) => ($\vec{u} + \vec{v}$)(3 + (-1) ; 4 + 2) = **($\vec{u} + \vec{v}$)(2 ; 6)**.

#### B. Multiplication d'un vecteur par un nombre réel k
Pour tout nombre réel k et tout vecteur $\vec{u}$(x ; y) :
Le vecteur **(k × $\vec{u}$)** a pour coordonnées :
**(k × $\vec{u}$)(k × x ; k × y)**.
*Exemple :* Si $\vec{u}$(3 ; 4) et k = 3, alors **(3 $\vec{u}$)(9 ; 12)**.  
Si k = -2, alors **(-2 $\vec{u}$)(-6 ; -8)**.

#### C. Norme (longueur) d'un vecteur
La norme d'un vecteur $\vec{u}$(x ; y), notée ||$\vec{u}$||, correspond à la distance parcourue :
**||$\vec{u}$|| = $\sqrt{x^{2} + y^{2}}$**.
*Exemple :* ||$\vec{u}$|| = $\sqrt{3^{2} + 4^{2}}$ = $\sqrt{9 + 16}$ = $\sqrt{25}$ = **5 unités**.

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs directs d'images et de vecteurs
1. Soit la fonction linéaire f(x) = -4x et la fonction affine g(x) = 3x - 5.
   a. Calculer l'image de 2, de -3 et de 0 par f.
   b. Calculer l'image de 4, de -1 et de $\dfrac{1}{3}$ par g.
   c. Déterminer l'antécédent de -12 par f.
   d. Déterminer l'antécédent de 16 par g.
2. Dans un repère (O, I, J), on donne les vecteurs $\vec{u}$(2 ; -5) et $\vec{v}$(-4 ; 3).
   a. Calculer les coordonnées du vecteur $\vec{w}$ = $\vec{u}$ + $\vec{v}$.
   b. Calculer les coordonnées du vecteur $\vec{t}$ = 3 $\vec{u}$ - 2 $\vec{v}$.
   c. Calculer la norme ||$\vec{u}$||.

### Niveau 2 : Tracés graphiques et équations
1. Dans un repère orthonormé (unité : 1 cm sur chaque axe) :
   a. Tracer la droite ($d_1$) représentative de la fonction f(x) = 2x.
   b. Tracer la droite ($d_2$) représentative de la fonction g(x) = -x + 3.
   c. Lire graphiquement les coordonnées du point d'intersection K de ($d_1$) et ($d_2$).
   d. Retrouver les coordonnées de K par le calcul en résolvant f(x) = g(x).
2. On donne A(-2 ; 1), B(4 ; 3) et C(1 ; -2).
   a. Déterminer les coordonnées des vecteurs $\overrightarrow{AB}$ et $\overrightarrow{AC}$.
   b. Calculer les coordonnées du point D tel que ABCD soit un parallélogramme (c'est-à-dire $\overrightarrow{AB}$ = $\overrightarrow{DC}$).

### Niveau 3 : Problème d'optimisation d'un abonnement de téléphonie
Une compagnie de télécommunications à **Libreville** propose deux formules d'appels :
- Formule A (Sans abonnement) : 60 FCFA la minute de communication.
- Formule B (Avec abonnement) : Abonnement mensuel de $1\,800$ FCFA plus 30 FCFA la minute de communication.
Soit x le nombre de minutes de communication dans le mois.
1. Exprimer le montant de la facture mensuelle fA(x) pour la Formule A, et fB(x) pour la Formule B.
2. Préciser la nature de chaque fonction fA et fB.
3. Calculer le coût de 30 minutes, puis de 90 minutes pour chaque formule.
4. Représenter graphiquement les fonctions fA et fB sur papier millimétré (Unités : 1 cm pour 10 minutes en abscisse ; 1 cm pour 600 FCFA en ordonnée).
5. Déterminer graphiquement puis par le calcul le nombre de minutes pour lequel les deux formules sont équivalentes. Quelle formule conseiller à un utilisateur consommant 80 minutes par mois ?

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. 
   a. f(2) = -4(2) = **-8** ; f(-3) = -4(-3) = **12** ; f(0) = **0**.  
   b. g(4) = 3(4) - 5 = 12 - 5 = **7** ; g(-1) = 3(-1) - 5 = **-8** ; g($\dfrac{1}{3}$) = 3($\dfrac{1}{3}$) - 5 = 1 - 5 = **-4**.  
   c. f(x) = -12 => -4x = -12 => x = -12 / (-4) = **3**.  
   d. g(x) = 16 => 3x - 5 = 16 => 3x = 21 => x = **7**.
2. 
   a. $\vec{w}$ = (2 + (-4) ; -5 + 3) = **$\vec{w}$(-2 ; -2)**.  
   b. 3 $\vec{u}$(6 ; -15) et -2 $\vec{v}$(8 ; -6) => $\vec{t}$(6 + 8 ; -15 - 6) = **$\vec{t}$(14 ; -21)**.  
   c. ||$\vec{u}$|| = $\sqrt{2^{2} + (-5)^{2}}$ = $\sqrt{4 + 25}$ = **$\sqrt{29}$ unités**.

### Niveau 2
1. 
   a. ($d_1$) passe par (0 ; 0) et par (1 ; 2).  
   b. ($d_2$) passe par (0 ; 3) et par (3 ; 0).  
   c. Graphiquement, l'intersection est au point **K(1 ; 2)**.  
   d. Calcul : 2x = -x + 3 => 3x = 3 => x = 1.  
      Puis y = 2(1) = 2. On retrouve bien K(1 ; 2).
2. 
   a. $\overrightarrow{AB}$(4 - (-2) ; 3 - 1) = **$\overrightarrow{AB}$(6 ; 2)**. $\overrightarrow{AC}$(1 - (-2) ; -2 - 1) = **$\overrightarrow{AC}$(3 ; -3)**.  
   b. ABCD est un parallélogramme équivaut à $\overrightarrow{AB}$ = $\overrightarrow{DC}$.  
      Soit D($x_D$ ; $y_D$). Le vecteur $\overrightarrow{DC}$ a pour coordonnées ($x_C$ - $x_D$ ; $y_C$ - $y_D$) = (1 - $x_D$ ; -2 - $y_D$).  
      1 - $x_D$ = 6 => $x_D$ = 1 - 6 = -5.  
      -2 - $y_D$ = 2 => $y_D$ = -2 - 2 = -4.  
      Le point D a pour coordonnées **D(-5 ; -4)**.

### Niveau 3
1. fA(x) = **60x** et fB(x) = **30x + $1\,800$**.
2. fA est une **fonction linéaire** (situation de proportionnalité). fB est une **fonction affine** non linéaire.
3. 
   - Pour 30 min : fA(30) = 60 × 30 = $1\,800$ FCFA. fB(30) = 30(30) + $1\,800$ = 900 + $1\,800$ = $2\,700$ FCFA. (Formule A plus avantageuse).
   - Pour 90 min : fA(90) = 60 × 90 = $5\,400$ FCFA. fB(90) = 30(90) + $1\,800$ = $2\,700$ + $1\,800$ = $4\,500$ FCFA. (Formule B plus avantageuse).
4. Tracé des droites : (dA) passe par (0 ; 0) et (30 ; 1800). (dB) passe par (0 ; 1800) et (60 ; 3600).
5. Égalité : 60x = 30x + $1\,800$ => 30x = $1\,800$ => x = $\dfrac{1\,800}{30}$ = **60 minutes**.  
   - Pour moins de 60 minutes : la formule A est la plus économique.  
   - Pour plus de 60 minutes : la formule B est la plus économique.  
   Pour un utilisateur consommant 80 minutes par mois, il faut lui conseiller la **Formule B** (coût B = 30×80 + $1\,800$ = $4\,200$ FCFA vs coût A = 60×80 = $4\,800$ FCFA, soit une économie de 600 FCFA).

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est l'image de 3 par la fonction affine f(x) = 2x - 7 ?  
A. 13  
B. -1  
C. 1  
D. 5  
*Réponse correcte :* B  
*Explication :* f(3) = 2(3) - 7 = 6 - 7 = -1.

**Question 2 :** Quel est l'antécédent de 15 par la fonction linéaire g(x) = 5x ?  
A. 75  
B. 3  
C. 10  
D. -3  
*Réponse correcte :* B  
*Explication :* On résout 5x = 15 => x = $\dfrac{15}{5}$ = 3.

**Question 3 :** Quelle est la représentation graphique d'une fonction linéaire ?  
A. Une parabole  
B. Une droite quelconque  
C. Une droite passant obligatoirement par l'origine du repère  
D. Un cercle  
*Réponse correcte :* C  
*Explication :* Toute fonction linéaire de type f(x) = ax est représentée par une droite passant par l'origine O(0 ; 0).

**Question 4 :** Dans la fonction affine f(x) = -3x + 8, que représente le nombre 8 ?  
A. Le coefficient directeur  
B. L'ordonnée à l'origine  
C. L'antécédent de 0  
D. La pente  
*Réponse correcte :* B  
*Explication :* Dans f(x) = ax + b, b est l'ordonnée à l'origine (point d'intersection avec l'axe vertical).

**Question 5 :** Si $\vec{u}$(2 ; 3) et $\vec{v}$(4 ; -1), quelles sont les coordonnées de $\vec{u}$ + $\vec{v}$ ?  
A. (6 ; 2)  
B. (8 ; -3)  
C. (2 ; 4)  
D. (6 ; -2)  
*Réponse correcte :* A  
*Explication :* ($\vec{u}$ + $\vec{v}$) = (2 + 4 ; 3 + (-1)) = (6 ; 2).

**Question 6 :** Quelle est la norme du vecteur $\vec{u}$(6 ; 8) ?  
A. 14  
B. 10  
C. 48  
D. $\sqrt{28}$  
*Réponse correcte :* B  
*Explication :* ||$\vec{u}$|| = $\sqrt{6^{2} + 8^{2}}$ = $\sqrt{36 + 64}$ = $\sqrt{100}$ = 10.

**Question 7 :** Quelle fonction modélise une situation de proportionnalité ?  
A. f(x) = 3x + 2  
B. f(x) = 3x  
C. f(x) = $x^{2}$  
D. f(x) = 5  
*Réponse correcte :* B  
*Explication :* Seules les fonctions linéaires f(x) = ax traduisent la proportionnalité directe.

**Question 8 :** Si f(x) = 4x - 6, quelle est la valeur de x telle que f(x) = 0 ?  
A. -1,5  
B. 1,5 (soit $\dfrac{3}{2}$)  
C. 6  
D. 24  
*Réponse correcte :* B  
*Explication :* 4x - 6 = 0 => 4x = 6 => x = $\dfrac{6}{4}$ = $\dfrac{3}{2}$ = 1,5.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.