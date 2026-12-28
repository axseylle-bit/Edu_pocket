# SÉQUENCE 15 : TRIGONOMÉTRIE APPLIQUÉE, DISTANCES INACCESSIBLES ET COORDONNÉES DE VECTEURS

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Valeurs remarquables trigonométrie, Polygones réguliers, Systèmes d'inéquations, Tronc de pyramide (Semaines 16 à 20)  
**Semaine de l'année :** Semaine 18 (Semaine 8 du 2ème Trimestre)  
**Quota horaire :** 6 heures hebdomadaires — 3 séances de cours de 50 min + 3 séances TD/BEPC de 50 min (norme APC IPN 2026–2027)  
**Programme officiel :** IPN Gabon (Institut Pédagogique National) 2026–2027  

---

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### 🎯 Compétences visées de la séquence
À l'issue de cette séquence, l'élève de 3ème sera capable de :
1. **Calculer des hauteurs et des distances inaccessibles** en combinant deux visées trigonométriques angulaires ou en exploitant les ombres portées.
2. **Utiliser avec aisance les relations trigonométriques fondamentales** :
   - $\cos^{2}(\alpha) + \sin^{2}(\alpha) = 1$ (calcul de $\sin$ à partir de $\cos$, et réciproquement).
   - $\tan(\alpha) = \dfrac{\sin(\alpha)}{\cos(\alpha)}$.
3. **Lire et déterminer les coordonnées d'un vecteur** dans un repère orthonormé $(O, I, J)$ : si $A(x_A ; y_A)$ et $B(x_B ; y_B)$, alors le vecteur **$\overrightarrow{AB}$ a pour coordonnées $(x_B - x_A ; y_B - y_A)$**.
4. **Calculer les coordonnées de la somme de deux vecteurs et du produit d'un vecteur par un réel $k$** :
   - Si $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$, alors $\vec{u} + \vec{v}$ a pour coordonnées $(x + x' ; y + y')$.
   - Le vecteur $k \times \vec{u}$ a pour coordonnées $(k \times x ; k \times y)$.
5. **Appliquer la condition analytique de colinéarité** de deux vecteurs : $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ sont colinéaires si et seulement si **$x \times y' - x' \times y = 0$**.
6. **Calculer la distance entre deux points dans un repère orthonormé** : **$AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2}}$**.
7. **Résoudre des problèmes de topographie forestière et de géolocalisation** au Gabon (hauteur des chutes de Djidji dans le Parc de l'Ivindo, navigation maritime au large du Cap Lopez).

---

### 🧭 Tableau d'organisation didactique (4 phases IPN)

| Phase didactique | Durée indicative | Activités de l'enseignant | Activités de l'élève | Traces écrites & Outils |
| :--- | :--- | :--- | :--- | :--- |
| **1. Découverte / Situation-problème** | 1 séance de 50 min | Présente le calcul de la hauteur d'une falaise abrupte aux chutes de Djidji par double visée théodolite et le repérage de pirogues sur une carte côtière. | Fait un schéma avec deux triangles rectangles emboîtés. Repère les déplacements horizontaux et verticaux sur quadrillage. | Carte côtière, théodolite schématisé, ardoise. |
| **2. Apprentissage systématique** | 2 séances de 50 min | Démontre la formule des coordonnées du vecteur $\overrightarrow{AB}(x_B - x_A ; y_B - y_A)$ et la condition de colinéarité $x \times y' - x' \times y = 0$. Formalise la méthode des deux visées trigonométriques. | Calcule les coordonnées de vecteurs sur cahier. Applique la formule de distance entre deux points dans un repère orthonormé et résout le système trigonométrique. | Cahier de cours : repère orthonormé $(O, I, J)$, formules encadrées. |
| **3. Entraînement / Réinvestissement** | 2 séances de 50 min | Propose une série d'exercices : calcul de coordonnées, colinéarité de vecteurs, nature de quadrilatères (parallélogramme via égalité de vecteurs). | Teste la colinéarité via le produit en croix $x \times y' - x' \times y$. Calcule les longueurs de segments et vérifie Pythagore dans le repère. | Fiche de TD niveaux 1 et 2, papier millimétré. |
| **4. Évaluation / Intégration** | 1 séance de 50 min | Soumet la validation du balisage d'un chenal navigable à Port-Gentil et le mini-quiz PhiloPocket. | Mobilise trigonométrie et coordonnées vectorielles pour valider la trajectoire de la vedette. | Fiche TD niveau 3, mini-quiz QCM PhiloPocket (8 questions). |

---


---

## II. Cours structuré et Savoirs fondamentaux

### 🟢 SÉANCE 1 (50 MIN — COURS STRUCTURÉ) : TRIGONOMÉTRIE : VISÉES INDIRECTES ET CALCULS DE DISTANCES INACCESSIBLES

### 1. Situation-problème introductive (Contexte gabonais)
Aux **chutes de Djidji** dans le Parc National de l'Ivindo, une équipe d'éco-gardes souhaite mesurer la hauteur $H$ d'une falaise verticale $[SH]$ inaccessible à cause d'un canyon infranchissable :
- Depuis un premier point d'observation $A$ au sol, le garde mesure un angle d'élévation $\alpha = 30^\circ$.
- En avançant de **$d = 50$ mètres** en ligne droite vers la falaise jusqu'au point $B$, il mesure un angle d'élévation $\beta = 60^\circ$.
Le pied de la falaise $H$ est aligné avec $A$ et $B$ ($H$, $B$, $A$ sont alignés sur le sol horizontal).
1. Exprimer la distance $BH$ en fonction de la hauteur $H$ et de $\tan(60^\circ)$.
2. Exprimer la distance $AH$ en fonction de la hauteur $H$ et de $\tan(30^\circ)$.
3. Sachant que $AH - BH = 50$ m, calculer la hauteur exacte de la falaise $H$.

---

### 2. Cours magistral et méthode de résolution

#### A. Les relations trigonométriques dans le triangle rectangle
Soit un angle aigu $\alpha$ :
1. **$\cos^{2}(\alpha) + \sin^{2}(\alpha) = 1$**
   *Application :* Si $\sin(\alpha) = 0{,}6$, alors $\cos^{2}(\alpha) = 1 - 0{,}6^{2} = 1 - 0{,}36 = 0{,}64$, donc **$\cos(\alpha) = \sqrt{0{,}64} = 0{,}8$**.
2. **$\tan(\alpha) = \dfrac{\sin(\alpha)}{\cos(\alpha)}$**
   *Application :* $\tan(\alpha) = \dfrac{0{,}6}{0{,}8} = \mathbf{0{,}75}$.

#### B. Méthode des deux visées pour hauteur inaccessible
Dans le problème de Djidji :
- Dans le triangle $SHB$ rectangle en $H$ : $\tan(60^\circ) = \dfrac{SH}{BH} = \dfrac{H}{BH} \Rightarrow$ **$BH = \dfrac{H}{\tan(60^\circ)} = \dfrac{H}{\sqrt{3}}$**.
- Dans le triangle $SHA$ rectangle en $H$ : $\tan(30^\circ) = \dfrac{SH}{AH} = \dfrac{H}{AH} \Rightarrow$ **$AH = \dfrac{H}{\tan(30^\circ)} = \dfrac{H}{\dfrac{\sqrt{3}}{3}} = H\sqrt{3}$**.
Comme $AH - BH = d = 50$ m :
$H\sqrt{3} - \dfrac{H}{\sqrt{3}} = 50$
On multiplie toute l'égalité par $\sqrt{3}$ :
$3H - H = 50\sqrt{3} \Rightarrow 2H = 50\sqrt{3} \Rightarrow$ **$H = 25\sqrt{3}$ mètres $\approx 43{,}3$ mètres**.

---

### 🔵 SÉANCE 2 (50 MIN — COURS STRUCTURÉ & APPLICATION) : GÉOMÉTRIE ANALYTIQUE : COORDONNÉES DE VECTEURS ET DISTANCES

### 1. Situation-problème introductive (Contexte gabonais)
Sur la carte de navigation maritime du port de **Port-Gentil** munie d'un repère orthonormé $(O, I, J)$ d'unité 1 mille marin ($1\,852$ m) :
- Le phare du Cap Lopez est situé au point $A(2 ; 3)$.
- Une plate-forme pétrolière est ancrée au point $B(8 ; 11)$.
- Un remorqueur part de $C(-1 ; 4)$ et se dirige vers $D(5 ; 12)$.
1. Quel est le déplacement horizontal et vertical du phare vers la plate-forme ?
2. Quelle est la distance en ligne droite $AB$ entre le phare et la plate-forme ?
3. Le remorqueur suit-il une trajectoire strictement parallèle à la direction $(AB)$ ?

---

### 2. Cours magistral : Coordonnées de vecteurs dans un repère orthonormé

#### A. Coordonnées d'un vecteur
Soit un repère orthonormé $(O, I, J)$.
Pour deux points $A(x_A ; y_A)$ et $B(x_B ; y_B)$ :
Le vecteur **$\overrightarrow{AB}$** a pour coordonnées le couple :
**$\overrightarrow{AB}(x_B - x_A ; y_B - y_A)$**.
*Exemple avec $A(2 ; 3)$ et $B(8 ; 11)$ :*
$\overrightarrow{AB}(8 - 2 ; 11 - 3) =$ **$\overrightarrow{AB}(6 ; 8)$**.

#### B. Coordonnées du milieu d'un segment
Le milieu $M$ du segment $[AB]$ a pour coordonnées la moyenne des coordonnées :
**$x_M = \dfrac{x_A + x_B}{2}$**  et  **$y_M = \dfrac{y_A + y_B}{2}$**.
*Exemple :* $x_M = \dfrac{2 + 8}{2} = 5$ et $y_M = \dfrac{3 + 11}{2} = 7$. $M(5 ; 7)$.

#### C. Distance entre deux points dans un repère orthonormé
D'après le théorème de Pythagore :
**$AB = \sqrt{(x_B - x_A)^{2} + (y_B - y_A)^{2}}$**.
*Exemple :* $AB = \sqrt{6^{2} + 8^{2}} = \sqrt{36 + 64} = \sqrt{100} =$ **10 milles marins**.

#### D. Condition analytique de colinéarité de deux vecteurs
Soient deux vecteurs **$\vec{u}(x ; y)$** et **$\vec{v}(x' ; y')$**.
$\vec{u}$ et $\vec{v}$ sont **colinéaires** si et seulement si leurs coordonnées sont proportionnelles :
**$x \times y' - x' \times y = 0$**  (produit en croix nul).
*Vérification avec le remorqueur $\overrightarrow{CD}$ :*
$C(-1 ; 4)$ et $D(5 ; 12) \Rightarrow \overrightarrow{CD}(5 - (-1) ; 12 - 4) =$ **$\overrightarrow{CD}(6 ; 8)$**.
On a $\overrightarrow{AB}(6 ; 8)$ et $\overrightarrow{CD}(6 ; 8)$ : $6 \times 8 - 6 \times 8 = 48 - 48 = 0$.
Les vecteurs $\overrightarrow{AB}$ et $\overrightarrow{CD}$ sont égaux et colinéaires, les trajectoires sont donc strictement parallèles !

---


---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3) — [Palier Essentiel]

### 📝 Fiche de travaux dirigés (TD)

### Niveau 1 : Calculs directs de coordonnées et distances
1. Dans un repère orthonormé $(O, I, J)$, on donne les points : $A(1 ; 4)$, $B(5 ; 1)$ et $C(-2 ; -3)$.
   a. Déterminer les coordonnées des vecteurs $\overrightarrow{AB}$, $\overrightarrow{AC}$ et $\overrightarrow{BC}$.
   b. Calculer la distance exacte $AB$.
   c. Calculer les coordonnées du milieu $K$ du segment $[AC]$.
2. Soit un angle aigu $\alpha$ tel que $\cos(\alpha) = \dfrac{5}{13}$.
   Calculer la valeur exacte de $\sin(\alpha)$ puis de $\tan(\alpha)$.

### Niveau 2 : Colinéarité et nature de quadrilatère
1. On donne les vecteurs $\vec{u}(4 ; -6)$ et $\vec{v}(-6 ; 9)$.
   a. Calculer le produit en croix $(4 \times 9 - (-6) \times (-6))$.
   b. Les vecteurs $\vec{u}$ et $\vec{v}$ sont-ils colinéaires ? Quel est le coefficient $k$ tel que $\vec{v} = k \times \vec{u}$ ?
2. On donne quatre points : $P(2 ; 1)$, $Q(7 ; 3)$, $R(8 ; 8)$ et $S(3 ; 6)$.
   a. Calculer les coordonnées des vecteurs $\overrightarrow{PQ}$ et $\overrightarrow{SR}$.
   b. En déduire la nature du quadrilatère $PQRS$.
   c. Calculer les longueurs $PQ$ et $PS$. $PQRS$ est-il un losange ?

### Niveau 3 : Problème d'alignement de balises côtières
Au large du **Cap Lopez** (Port-Gentil), trois balises de navigation sont positionnées dans le repère de la capitainerie :
- Balise 1 : $B_1(2 ; -1)$
- Balise 2 : $B_2(6 ; 5)$
- Balise 3 : $B_3(10 ; 11)$
1. Calculer les coordonnées des vecteurs $\overrightarrow{B_1B_2}$ et $\overrightarrow{B_1B_3}$.
2. Démontrer que les trois balises sont parfaitement alignées en utilisant la condition de colinéarité.
3. Un navire situé au point $N(6 ; -1)$ observe la balise $B_2(6 ; 5)$ :
   a. Calculer la distance $NB_2$.
   b. Si un projecteur éclaire $B_2$ sous un angle $\alpha$ tel que $\tan(\alpha) = \dfrac{4}{3}$, calculer la portée oblique du faisceau lumineux.

---


## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. 
   a. 
      - $\overrightarrow{AB}(5 - 1 ; 1 - 4) =$ **$\overrightarrow{AB}(4 ; -3)$**.
      - $\overrightarrow{AC}(-2 - 1 ; -3 - 4) =$ **$\overrightarrow{AC}(-3 ; -7)$**.
      - $\overrightarrow{BC}(-2 - 5 ; -3 - 1) =$ **$\overrightarrow{BC}(-7 ; -4)$**.
   b. $AB = \sqrt{4^{2} + (-3)^{2}} = \sqrt{16 + 9} = \sqrt{25} =$ **5 unités**.
   c. $x_K = \dfrac{1 + (-2)}{2} = -\dfrac{1}{2} = -0{,}5$ ; $y_K = \dfrac{4 + (-3)}{2} = \dfrac{1}{2} = 0{,}5$. **$K(-0{,}5 ; 0{,}5)$**.
2. $\cos^{2}(\alpha) + \sin^{2}(\alpha) = 1$  
   $\sin^{2}(\alpha) = 1 - \left(\dfrac{5}{13}\right)^{2} = 1 - \dfrac{25}{169} = \dfrac{144}{169}$.  
   Comme $\alpha$ est aigu, $\sin(\alpha) > 0$, donc **$\sin(\alpha) = \sqrt{\dfrac{144}{169}} = \dfrac{12}{13}$**.  
   $\tan(\alpha) = \dfrac{\sin(\alpha)}{\cos(\alpha)} = \dfrac{\dfrac{12}{13}}{\dfrac{5}{13}} =$ **$\dfrac{12}{5} = 2{,}4$**.

### Niveau 2
1. 
   a. $4 \times 9 - (-6) \times (-6) = 36 - 36 = 0$.  
   b. Ce produit en croix étant nul, les vecteurs $\vec{u}$ et $\vec{v}$ sont **colinéaires**.  
      $k = \dfrac{-6}{4} =$ **$-1{,}5 = -\dfrac{3}{2}$** (on vérifie que $-1{,}5 \times (-6) = 9$).
2. 
   a. 
      - $\overrightarrow{PQ}(7 - 2 ; 3 - 1) =$ **$\overrightarrow{PQ}(5 ; 2)$**.
      - $\overrightarrow{SR}(8 - 3 ; 8 - 6) =$ **$\overrightarrow{SR}(5 ; 2)$**.
   b. Comme $\overrightarrow{PQ} = \overrightarrow{SR}$, les vecteurs sont égaux. Par conséquent, le quadrilatère $PQRS$ est un **parallélogramme**.
   c. $PQ = \sqrt{5^{2} + 2^{2}} = \sqrt{25 + 4} = \sqrt{29}$.  
      $\overrightarrow{PS}(3 - 2 ; 6 - 1) = \overrightarrow{PS}(1 ; 5) \Rightarrow PS = \sqrt{1^{2} + 5^{2}} = \sqrt{1 + 25} = \sqrt{26}$.  
      Comme $PQ \neq PS$ ($\sqrt{29} \neq \sqrt{26}$), deux côtés consécutifs ne sont pas de même longueur : $PQRS$ n'est **pas un losange**.

### Niveau 3
1. 
   - $\overrightarrow{B_1B_2}(6 - 2 ; 5 - (-1)) =$ **$\overrightarrow{B_1B_2}(4 ; 6)$**.
   - $\overrightarrow{B_1B_3}(10 - 2 ; 11 - (-1)) =$ **$\overrightarrow{B_1B_3}(8 ; 12)$**.
2. Calcul de la colinéarité : $4 \times 12 - 8 \times 6 = 48 - 48 = 0$.  
   Les vecteurs $\overrightarrow{B_1B_2}$ et $\overrightarrow{B_1B_3}$ sont colinéaires et partagent le point $B_1$. Les trois balises $B_1$, $B_2$ et $B_3$ sont donc **parfaitement alignées**.
3. 
   a. $N(6 ; -1)$ et $B_2(6 ; 5)$ ont la même abscisse $x = 6$.  
      Distance $NB_2 = |y_{B_2} - y_N| = |5 - (-1)| =$ **6 milles**.
   b. Dans le triangle rectangle au sol, $\tan(\alpha) = \dfrac{\text{Côté opposé}}{\text{Côté adjacent}} = \dfrac{4}{3}$.  
      Portée oblique $= \sqrt{\text{côté adjacent}^{2} + \text{côté opposé}^{2}}$. Avec côté adjacent $= 6$ milles :  
      Côté opposé $= 6 \times \dfrac{4}{3} = 8$ milles.  
      Portée $= \sqrt{6^{2} + 8^{2}} = \sqrt{100} =$ **10 milles marins**.

---


---

## IV. Situation d'Évaluation Sommative & Grille critériée IPN (sur 20 points) — [Palier Confort]

### 💡 Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelles sont les coordonnées du vecteur $\overrightarrow{AB}$ si $A(3 ; -2)$ et $B(-1 ; 5)$ ?  
A. $\overrightarrow{AB}(2 ; 3)$  
B. $\overrightarrow{AB}(-4 ; 7)$  
C. $\overrightarrow{AB}(4 ; -7)$  
D. $\overrightarrow{AB}(-3 ; -10)$  
*Réponse correcte :* B  
*Explication :* $x_B - x_A = -1 - 3 = -4$ et $y_B - y_A = 5 - (-2) = 7$, donc $\overrightarrow{AB}(-4 ; 7)$.

**Question 2 :** Quelle est la distance entre les points $M(1 ; 2)$ et $N(4 ; 6)$ ?  
A. 7  
B. 5  
C. $\sqrt{7}$  
D. 25  
*Réponse correcte :* B  
*Explication :* $MN = \sqrt{(4 - 1)^{2} + (6 - 2)^{2}} = \sqrt{3^{2} + 4^{2}} = \sqrt{9 + 16} = \sqrt{25} = 5$.

**Question 3 :** Si $\cos(\alpha) = 0{,}8$, quelle est la valeur de $\sin(\alpha)$ pour un angle aigu ?  
A. $0{,}2$  
B. $0{,}6$  
C. 1  
D. $0{,}64$  
*Réponse correcte :* B  
*Explication :* $\sin^{2}(\alpha) = 1 - 0{,}8^{2} = 1 - 0{,}64 = 0{,}36$, donc $\sin(\alpha) = \sqrt{0{,}36} = 0{,}6$.

**Question 4 :** Quelle est la condition de colinéarité pour les vecteurs $\vec{u}(x ; y)$ et $\vec{v}(x' ; y')$ ?  
A. $x \times x' + y \times y' = 0$  
B. $x \times y' - x' \times y = 0$  
C. $x + x' = y + y'$  
D. $\dfrac{x}{y} = \dfrac{x'}{y'}$  
*Réponse correcte :* B  
*Explication :* Deux vecteurs sont colinéaires si et seulement si le produit en croix $x \times y' - x' \times y$ est nul.

**Question 5 :** Quelles sont les coordonnées du milieu du segment $[AB]$ avec $A(4 ; -2)$ et $B(2 ; 6)$ ?  
A. $(6 ; 4)$  
B. $(3 ; 2)$  
C. $(1 ; 4)$  
D. $(-1 ; -4)$  
*Réponse correcte :* B  
*Explication :* $x = \dfrac{4 + 2}{2} = 3$ et $y = \dfrac{-2 + 6}{2} = 2$, donc le milieu est $(3 ; 2)$.

**Question 6 :** Si le vecteur $\overrightarrow{AB}$ est égal au vecteur $\overrightarrow{DC}$, quelle est la nature du quadrilatère $ABCD$ ?  
A. Un trapèze  
B. Un parallélogramme  
C. Un cerf-volant  
D. Un losange  
*Réponse correcte :* B  
*Explication :* L'égalité vectorielle $\overrightarrow{AB} = \overrightarrow{DC}$ caractérise le parallélogramme $ABCD$.

**Question 7 :** Les vecteurs $\vec{u}(2 ; -3)$ et $\vec{v}(6 ; -9)$ sont-ils colinéaires ?  
A. Non  
B. Oui, car $2 \times (-9) - 6 \times (-3) = -18 + 18 = 0$  
C. Seulement si le repère est orthonormé  
D. Oui, car ils ont la même longueur  
*Réponse correcte :* B  
*Explication :* Le produit en croix est nul ($-18 - (-18) = 0$), donc les vecteurs sont colinéaires ($\vec{v} = 3 \times \vec{u}$).

**Question 8 :** Si pour un angle aigu $\alpha$ on sait que $\sin(\alpha) = \dfrac{3}{5}$ et $\cos(\alpha) = \dfrac{4}{5}$, que vaut $\tan(\alpha)$ ?  
A. $\dfrac{7}{5}$  
B. $\dfrac{3}{4}$  
C. $\dfrac{4}{3}$  
D. $\dfrac{12}{25}$  
*Réponse correcte :* B  
*Explication :* $\tan(\alpha) = \dfrac{\sin(\alpha)}{\cos(\alpha)} = \dfrac{\dfrac{3}{5}}{\dfrac{4}{5}} = \dfrac{3}{4}$.


### Grille critériée officielle IPN (Barème sur 20 points)
- **Critère C1 (Pertinence de la production - 6 points) :** Adéquation de la réponse avec la situation, sélection correcte des informations et outils.
- **Critère C2 (Correction des démarches et calculs - 6 points) :** Justesse des théorèmes appliqués, précision des résultats et conformité des formules.
- **Critère C3 (Cohérence globale - 6 points) :** Logique d'enchaînement, concordance entre démarches et conclusions, rigueur argumentative.
- **Critère C4 (Perfectionnement et présentation - 2 points) :** Soin de la copie, propreté des tracés/schémas et clarté de la rédaction.
