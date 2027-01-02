# TP : LES VECTEURS ET LES CONFIGURATIONS (FORMULATION VECTORIELLE DE LA PROPRIÉTÉ DE THALÈS)

**Discipline :** Mathématiques  
**Classe :** Troisième (3ème) – Collège (Cycle d'Orientation / Année du BEPC)  
**Trimestre :** 2ème Trimestre  
**Palier 4 :** Thalès vectoriel, Trigonométrie, Angles/Polygones, Équations-Inéquations, Vecteurs et Pyramide (Semaine 6)  
**Quota horaire :** Travaux Pratiques APC (norme IPN 2026–2027)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Situation-problème contextualisée & Cadrage officiel (Gabon)

### Compétences visées du TP
À l'issue de ce TP, l'élève de 3ème sera capable de :
1. **Construire un point $M$** défini par une égalité vectorielle $\overrightarrow{AM} = k\overrightarrow{AB}$ (avec $k$ positif ou négatif, entier ou fractionnaire).
2. **Formuler vectoriellement la propriété de Thalès** dans un triangle ou un trapèze.
3. **Utiliser la relation de Chasles** pour démontrer le parallélisme de deux droites ou l'égalité de rapports de longueurs.

---

## II. Méthodes et Savoirs fondamentaux

### 1. Construction de $\overrightarrow{AM} = k\overrightarrow{AB}$
- On trace la droite $(AB)$ et une demi-droite auxiliaire $[Ax)$ non alignée avec $(AB)$ pour partager le segment selon le dénominateur de $k$ à l'aide du compas et de la règle (méthode de Thalès).
- Si $k > 0$, $M$ est du même côté de $A$ que $B$ ($\overrightarrow{AM}$ et $\overrightarrow{AB}$ ont le **même sens**).
- Si $k < 0$, $M$ est de l'autre côté de $A$ par rapport à $B$ ($\overrightarrow{AM}$ et $\overrightarrow{AB}$ sont de **sens contraires**).

### 2. Formulation vectorielle de la propriété de Thalès
Soit un triangle $ABC$ et un réel non nul $k$.  
Si $\overrightarrow{AM} = k\overrightarrow{AB}$ et $\overrightarrow{AN} = k\overrightarrow{AC}$, alors :
$$\overrightarrow{MN} = \overrightarrow{MA} + \overrightarrow{AN} = -k\overrightarrow{AB} + k\overrightarrow{AC} = k(\overrightarrow{BA} + \overrightarrow{AC}) = k\overrightarrow{BC}$$
**Conséquence :** Les vecteurs $\overrightarrow{MN}$ et $\overrightarrow{BC}$ sont colinéaires, donc **$(MN) \parallel (BC)$** et $MN = |k| \cdot BC$.

---

## III. Exercices pratiques & Corrigés

**Exercice 1 :** Soit $ABC$ un triangle. Les points $M$ et $N$ sont définis par $\overrightarrow{AM} = \dfrac{2}{3}\overrightarrow{AB}$ et $\overrightarrow{AN} = \dfrac{2}{3}\overrightarrow{AC}$.  
1. Exprimer $\overrightarrow{MN}$ en fonction de $\overrightarrow{BC}$.  
2. En déduire la position relative des droites $(MN)$ et $(BC)$, puis la longueur $MN$ si $BC = 9\text{ cm}$.

**Corrigé :**  
1. $\overrightarrow{MN} = \overrightarrow{MA} + \overrightarrow{AN} = -\dfrac{2}{3}\overrightarrow{AB} + \dfrac{2}{3}\overrightarrow{AC} = \dfrac{2}{3}(\overrightarrow{BA} + \overrightarrow{AC}) = \dfrac{2}{3}\overrightarrow{BC}$.  
2. Comme $\overrightarrow{MN} = \dfrac{2}{3}\overrightarrow{BC}$, les droites $(MN)$ et $(BC)$ sont **parallèles**, et $MN = \dfrac{2}{3} \times 9 = 6\text{ cm}$.

**Exercice 2 (Configuration papillon) :** Soient $E$ et $F$ tels que $\overrightarrow{AE} = -\dfrac{1}{2}\overrightarrow{AB}$ et $\overrightarrow{AF} = -\dfrac{1}{2}\overrightarrow{AC}$. Montrer que $(EF) \parallel (BC)$.  
**Corrigé :**  
$\overrightarrow{EF} = \overrightarrow{EA} + \overrightarrow{AF} = \dfrac{1}{2}\overrightarrow{AB} - \dfrac{1}{2}\overrightarrow{AC} = -\dfrac{1}{2}(\overrightarrow{AC} - \overrightarrow{AB}) = -\dfrac{1}{2}\overrightarrow{BC}$.  
Donc $(EF) \parallel (BC)$ et $EF = \dfrac{1}{2}BC$.

---

## IV. Situation d'Intégration APC (Type BEPC)

Pour tracer l'allée d'un jardin scolaire à Franceville représenté par un triangle $RST$ ($ST = 12\text{ m}$), un élève place $P$ et $Q$ tels que $\overrightarrow{RP} = \dfrac{3}{4}\overrightarrow{RS}$ et $\overrightarrow{RQ} = \dfrac{3}{4}\overrightarrow{RT}$.  
1. Démontrer vectoriellement que l'allée $(PQ)$ est parallèle à la clôture $(ST)$.  
2. Calculer la longueur $PQ$ de l'allée.

**Éléments de correction :**  
1. $\overrightarrow{PQ} = \overrightarrow{PR} + \overrightarrow{RQ} = -\dfrac{3}{4}\overrightarrow{RS} + \dfrac{3}{4}\overrightarrow{RT} = \dfrac{3}{4}\overrightarrow{ST}$, d'où $(PQ) \parallel (ST)$.  
2. $PQ = \dfrac{3}{4} \times 12 = 9\text{ m}$.
