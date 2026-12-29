# SÉQUENCE 02 : CENTRE D'INERTIE ET PRINCIPE D'INERTIE

**Discipline :** Physique-Chimie  
**Classe :** Seconde S / STI (2nde S) – Lycée  
**Trimestre :** 1er Trimestre  
**Thème :** Mécanique — Centre d'inertie $G$ et principe d'inertie (1re loi de Newton)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Distinguer un système **isolé** d'un système **pseudo-isolé**.
- Définir le **centre d'inertie** $G$ d'un solide et le déterminer expérimentalement (suspension) ou par symétrie.
- Calculer la position du centre d'inertie $G$ de deux points matériels ou de deux solides homogènes simples.
- Énoncer et appliquer le **principe d'inertie** dans un référentiel galiléen.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la notion de vecteur vitesse $\vec{v}$ et de mouvement rectiligne uniforme.<br>• Pose la question : *« Pourquoi un passager debout dans un bus à Libreville est-il projeté vers l'avant lorsque le chauffeur freine brusquement ? »* | • Relient l'observation quotidienne à la tendance d'un corps à conserver son mouvement.<br>• Identifient le rôle des forces qui s'exercent sur le système. | **Introduction : L'inertie d'un corps**<br>• Tout corps matériel tend à conserver son état de repos ou de mouvement rectiligne uniforme tant qu'aucune action extérieure non compensée ne vient le modifier. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Centre d'inertie $G$) :** Compare la trajectoire complexe d'un point périphérique d'un solide lancé en rotation avec la trajectoire simple de son centre d'inertie $G$.<br>• **Activité 2 (Système pseudo-isolé) :** Étudie un palet autoporteur glissant sur une table horizontale à coussin d'air : $\vec{P} + \vec{R} = \vec{0}$.<br>• **Activité 3 (Formule du centre d'inertie) :** Introduit la relation de position pour deux masses $m_1$ et $m_2$ : $\overrightarrow{OG} = \dfrac{m_1\,\overrightarrow{OA_1} + m_2\,\overrightarrow{OA_2}}{m_1 + m_2}$. | • Observent que le centre d'inertie $G$ décrit une droite à vitesse constante lorsque le solide est pseudo-isolé.<br>• Déterminent $G$ par la méthode des deux fils à plomb sur une plaque plane.<br>• Calculent $x_G = \dfrac{m_1 x_1 + m_2 x_2}{m_1 + m_2}$ sur des exemples simples. | **Système pseudo-isolé :**<br>• $\sum \vec{F}_{\text{ext}} = \vec{0}$.<br>**Principe d'inertie :**<br>• Dans un référentiel galiléen, si un système est isolé ou pseudo-isolé, son centre d'inertie $G$ est soit **au repos** ($\vec{v}_G = \vec{0}$), soit en **mouvement rectiligne uniforme** ($\vec{v}_G = \overrightarrow{\text{cte}}$). |
| **3. Synthèse & Trace écrite** *(25 min)* | • Structure la distinction entre référentiel galiléen et non galiléen.<br>• Insiste sur la réciproque du principe d'inertie (comment reconnaître des forces compensées). | • Notent les définitions, la méthode graphique et les applications pratiques (ceinture de sécurité). | **Réciproque utile :**<br>• Si $G$ est au repos ou animé d'un mouvement rectiligne uniforme, alors les forces extérieures se compensent : $\sum \vec{F}_{\text{ext}} = \vec{0}$. |
| **4. Évaluation formative** *(30 min)* | • Propose le calcul du centre d'inertie d'une haltère asymétrique et l'analyse du mouvement d'un mobile sur table horizontale. | • Appliquent la formule de position de $G$ et justifient avec le principe d'inertie. | Correction détaillée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Système isolé et système pseudo-isolé
Pour étudier un objet en mécanique, on définit d'abord le **système** étudié et on fait le bilan des **forces extérieures** qui s'exercent sur lui :
- Un système est **mécaniquement isolé** s'il n'est soumis à **aucune force extérieure** (cas idéal, très rare en pratique).
- Un système est **mécaniquement pseudo-isolé** lorsque les forces extérieures qui s'exercent sur lui **se compensent**, c'est-à-dire que leur somme vectorielle est nulle :
$$\sum \vec{F}_{\text{ext}} = \vec{0}$$

*Exemple :* Un livre posé sur une table horizontale subit son poids $\vec{P}$ (vertical vers le bas) et la réaction $\vec{R}$ de la table (verticale vers le haut). Comme $\vec{P} + \vec{R} = \vec{0}$, le livre est un **système pseudo-isolé**.

### 2. Le centre d'inertie $G$ d'un solide
Lorsqu'un solide effectue un mouvement complexe (par exemple une clé à molette lancée en l'air), la plupart de ses points décrivent des courbes compliquées. Il existe cependant un point unique, appelé **centre d'inertie** (noté $G$), dont le mouvement est le plus simple.

#### A. Détermination géométrique (solides homogènes)
Pour un solide homogène (constitué partout de la même matière), le centre d'inertie $G$ coïncide avec son **centre de symétrie** :
- **Barre ou tige homogène :** milieu du segment.
- **Disque, sphère ou boule homogène :** centre géométrique.
- **Plaque rectangulaire homogène :** point d'intersection des diagonales.
- **Plaque triangulaire homogène :** point de concours des médianes.

#### B. Détermination expérimentale (plaque plane quelconque)
On suspend la plaque successivement par deux points distincts $A$ et $B$ à l'aide d'un fil à plomb. À l'équilibre, la verticale passant par le point de suspension contient toujours $G$. Le centre d'inertie $G$ est le **point d'intersection** des deux verticales tracées.

#### C. Relation de position (système de deux solides $S_1$ et $S_2$)
Pour un système formé de deux solides de masses $m_1$ et $m_2$ et de centres d'inertie $G_1$ et $G_2$, le centre d'inertie $G$ du système vérifie :
$$m_1\,\overrightarrow{GG_1} + m_2\,\overrightarrow{GG_2} = \vec{0}$$
Sur un axe gradué $(O, x)$, l'abscisse $x_G$ de $G$ s'écrit :
$$x_G = \dfrac{m_1 x_1 + m_2 x_2}{m_1 + m_2}$$
*(De manière générale, $G$ est toujours situé sur le segment $[G_1G_2]$, plus proche du solide le plus lourd.)*

### 3. Énoncé du principe d'inertie (1re loi de Newton)
> **Principe d'inertie :** Dans un référentiel galiléen, lorsqu'un solide est mécaniquement isolé ou pseudo-isolé ($\sum \vec{F}_{\text{ext}} = \vec{0}$), son centre d'inertie $G$ conserve un vecteur vitesse constant :
> - soit il est **immobile** ($\vec{v}_G = \vec{0}$),
> - soit il est en **mouvement rectiligne uniforme** ($\vec{v}_G = \overrightarrow{\text{cte}}$).

**Réciproque :** Si, dans un référentiel galiléen, le centre d'inertie $G$ d'un solide est au repos ou animé d'un mouvement rectiligne uniforme, alors les forces extérieures qui s'exercent sur lui se compensent ($\sum \vec{F}_{\text{ext}} = \vec{0}$).

### 4. Qu'est-ce qu'un référentiel galiléen ?
Un **référentiel galiléen** est un référentiel dans lequel le principe d'inertie est vérifié.
- Pour des expériences de courte durée à la surface de la Terre, le **référentiel terrestre** est considéré comme galiléen.
- Le **référentiel géocentrique** est utilisé pour les satellites terrestres ; le **référentiel héliocentrique** pour les planètes du système solaire.
- En revanche, un **bus qui freine ou qui tourne** n'est **pas** un référentiel galiléen (c'est pour cela que le passager est projeté vers l'avant lors d'un freinage brusque).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Reconnaissance et applications directes
1. Un livre est posé immobile sur le bureau du professeur. Faire le bilan des forces extérieures qui s'exercent sur le livre. Est-il pseudo-isolé ? Justifier.
2. Un camion de transport de grumes roule à vitesse constante $v = 72\,\text{km/h}$ sur un tronçon rectiligne et horizontal de la route près de Ntoum. Que peut-on affirmer sur la somme vectorielle des forces extérieures agissant sur le camion ?
3. Où se trouve le centre d'inertie $G$ d'un disque homogène de rayon $R = 12\,\text{cm}$ ? D'une règle graduée homogène de longueur $L = 1{,}0\,\text{m}$ ?

### Niveau 2 : Calcul du centre d'inertie d'un système de deux corps
Une haltère asymétrique est constituée de deux boules homogènes $B_1$ (masse $m_1 = 2{,}0\,\text{kg}$) et $B_2$ (masse $m_2 = 6{,}0\,\text{kg}$) reliées par une tige rigide de masse négligeable et de longueur $G_1G_2 = 80\,\text{cm}$.
1. Placer l'origine $O$ de l'axe $(O, x)$ au point $G_1$ (orienté vers $G_2$). Donner les abscisses $x_1$ et $x_2$.
2. Calculer l'abscisse $x_G$ du centre d'inertie $G$ de l'haltère.
3. Vérifier la relation vectorielle $m_1\,\overrightarrow{GG_1} + m_2\,\overrightarrow{GG_2} = \vec{0}$.

### Niveau 3 : Application — Pirogue sur le fleuve Ogooué
Une pirogue et son pagayeur forment un système de masse totale $m = 180\,\text{kg}$. Sur une section calme et rectiligne de l'Ogooué près de Lambaréné, la pirogue avance à vitesse constante $v = 2{,}5\,\text{m/s}$ en ligne droite.
Les forces extérieures sont : le poids $\vec{P}$ ($P = 1\,800\,\text{N}$), la poussée verticale de l'eau $\vec{F}_e$, la force de propulsion horizontale $\vec{F}_p$ due à la pagaie et les forces de frottement horizontales $\vec{f}$ de l'eau et de l'air ($f = 90\,\text{N}$).
1. Le système est-il pseudo-isolé ? Justifier à l'aide du principe d'inertie.
2. En déduire les valeurs exactes de $\vec{F}_e$ et de $\vec{F}_p$.
3. Que se passe-t-il si le pagayeur arrête subitement de pagayer ($\vec{F}_p = \vec{0}$) alors que $\vec{f}$ reste non nulle ?

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. Forces extérieures : son poids $\vec{P}$ (vers le bas) et la réaction $\vec{R}$ du bureau (vers le haut). Le livre est immobile dans le référentiel terrestre (galiléen) : d'après la réciproque du principe d'inertie, $\vec{P} + \vec{R} = \vec{0}$. Le livre est donc **pseudo-isolé**.
2. La trajectoire est rectiligne et la vitesse est constante : le mouvement est **rectiligne uniforme**. D'après le principe d'inertie, la somme vectorielle des forces extérieures est nulle : $\sum \vec{F}_{\text{ext}} = \vec{0}$.
3. - Disque homogène : $G$ est au **centre géométrique** du disque.
   - Règle homogène : $G$ est au **milieu** de la règle, soit à $50\,\text{cm}$ de chaque extrémité.

#### Niveau 2
1. $x_1 = 0\,\text{cm}$ et $x_2 = 80\,\text{cm}$.
2. $x_G = \dfrac{m_1 x_1 + m_2 x_2}{m_1 + m_2} = \dfrac{2{,}0 \times 0 + 6{,}0 \times 80}{2{,}0 + 6{,}0} = \dfrac{480}{8{,}0} = 60\,\text{cm}$.  
   $G$ se trouve donc à $60\,\text{cm}$ de $G_1$ (et à $20\,\text{cm}$ de $G_2$, plus proche de la boule la plus lourde).
3. Vérification des longueurs : $GG_1 = 60\,\text{cm}$ (sens négatif) et $GG_2 = 20\,\text{cm}$ (sens positif).  
   $m_1 x_{GG_1} + m_2 x_{GG_2} = 2{,}0 \times (-60) + 6{,}0 \times (+20) = -120 + 120 = 0$.  
   On vérifie bien $m_1\,\overrightarrow{GG_1} + m_2\,\overrightarrow{GG_2} = \vec{0}$.

#### Niveau 3
1. Dans le référentiel terrestre (supposé galiléen), le centre d'inertie $G$ de la pirogue est animé d'un **mouvement rectiligne uniforme** ($v = 2{,}5\,\text{m/s} = \text{cte}$). D'après la réciproque du principe d'inertie, le système est **pseudo-isolé** ($\vec{P} + \vec{F}_e + \vec{F}_p + \vec{f} = \vec{0}$).
2. Les forces se compensent sur chaque direction :
   - Verticalement : $F_e = P = 1\,800\,\text{N}$.
   - Horizontalement : $F_p = f = 90\,\text{N}$.
3. Si $\vec{F}_p = \vec{0}$, les forces horizontales ne se compensent plus : seule subsiste la force de frottement $\vec{f}$ opposée au sens du mouvement. La pirogue n'est plus pseudo-isolée : elle **ralentit** jusqu'à s'arrêter.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Barème analytique sur 20 points)
Sur un banc horizontal à coussin d'air au lycée, on étudie le mouvement d'un mobile autoporteur $S$ de masse $m = 500\,\text{g}$. On réalise l'enregistrement des positions successives $G_0, G_1, G_2, G_3, G_4$ de son centre d'inertie toutes les $\tau = 40\,\text{ms}$ ($0{,}04\,\text{s}$). On observe que les points sont **alignés** et régulièrement espacés de $d = 2{,}0\,\text{cm}$ ($0{,}02\,\text{m}$).

On attache ensuite un second solide $S_2$ de masse $m_2 = 1{,}5\,\text{kg}$ au solide $S$ ($m_1 = 0{,}50\,\text{kg}$) par une tige rigide légère de longueur $G_1G_2 = 40\,\text{cm}$.

**Questions :**
1. Faire le bilan des forces extérieures s'exerçant sur le mobile autoporteur $S$ lors de l'enregistrement. *(3 pts)*
2. Calculer la vitesse du centre d'inertie $G$ de $S$ et préciser la nature exacte de son mouvement. *(4 pts)*
3. En utilisant la réciproque du principe d'inertie, déterminer la valeur de la réaction $\vec{R}$ du banc sur $S$ (on prend $g = 10\,\text{N/kg}$). *(4 pts)*
4. Pour le système $\{S_1 ; S_2\}$, calculer la position exacte du nouveau centre d'inertie $G'$ par rapport à $G_1$. *(5 pts)*
5. Expliquer brièvement pourquoi le port de la **ceinture de sécurité** en voiture est indispensable lors d'un freinage brusque. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | Poids $\vec{P}$ (vertical vers le bas) et réaction du coussin d'air $\vec{R}$ (verticale vers le haut, frottements négligeables) | **3 pts** |
| **Q2** | $v = \dfrac{d}{\tau} = \dfrac{0{,}02}{0{,}04} = 0{,}50\,\text{m/s}$ ($1{,}8\,\text{km/h}$) ; points alignés et équidistants ⇒ mouvement **rectiligne uniforme** | **4 pts** |
| **Q3** | Système pseudo-isolé ($\vec{P} + \vec{R} = \vec{0}$) ⇒ $R = P = m \times g = 0{,}50 \times 10 = 5{,}0\,\text{N}$ | **4 pts** |
| **Q4** | Avec $x_1 = 0$ et $x_2 = 40\,\text{cm}$ : $x_{G'} = \dfrac{0{,}50 \times 0 + 1{,}5 \times 40}{0{,}50 + 1{,}5} = \dfrac{60}{2{,}0} = 30\,\text{cm}$ de $G_1$ | **5 pts** |
| **Q5** | Par inertie, lors d'un freinage brusque, le corps du passager tend à poursuivre son mouvement rectiligne uniforme vers l'avant ; la ceinture exerce la force qui le retient et le ralentit avec le véhicule | **4 pts** |
| **TOTAL** | **Note sur 20 (formules, unités et justification physique exigées)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Un système est dit **pseudo-isolé** lorsque :  
A. Il ne subit aucune force · B. Sa vitesse est nulle · C. La somme vectorielle des forces extérieures est nulle · D. Sa masse est négligeable  
*Réponse :* **C** — $\sum \vec{F}_{\text{ext}} = \vec{0}$.

**Question 2 :** Où se situe le centre d'inertie $G$ d'une plaque rectangulaire homogène ?  
A. Sur un sommet · B. Au milieu d'un côté · C. À l'intersection des diagonales · D. À l'extérieur de la plaque  
*Réponse :* **C** — C'est son centre de symétrie.

**Question 3 :** Deux sphères de même masse $m_1 = m_2$ ont leurs centres en $G_1$ et $G_2$. Le centre d'inertie $G$ du système est :  
A. En $G_1$ · B. En $G_2$ · C. Au milieu du segment $[G_1G_2]$ · D. Hors du segment $[G_1G_2]$  
*Réponse :* **C** — Par symétrie de masse, $x_G = \dfrac{x_1 + x_2}{2}$.

**Question 4 :** Si $m_2 > m_1$, le centre d'inertie $G$ du système $\{S_1 ; S_2\}$ est :  
A. Plus proche de $G_1$ · B. Plus proche de $G_2$ · C. Exactement au milieu · D. Indéterminé  
*Réponse :* **B** — $G$ est toujours attiré du côté de la masse la plus grande.

**Question 5 :** Dans un référentiel galiléen, un système pseudo-isolé peut avoir un mouvement :  
A. Rectiligne accéléré · B. Circulaire uniforme · C. Rectiligne uniforme ou être au repos · D. Rectiligne ralenti  
*Réponse :* **C** — C'est l'énoncé direct du principe d'inertie.

**Question 6 :** Lequel de ces référentiels **n'est pas** galiléen ?  
A. Terrestre (courte durée) · B. Géocentrique · C. Héliocentrique · D. Un bus qui freine brusquement  
*Réponse :* **D** — Un véhicule en freinage ne vérifie pas le principe d'inertie.

**Question 7 :** Un mobile de $2{,}0\,\text{kg}$ ($x_1 = 0$) est relié à un mobile de $2{,}0\,\text{kg}$ ($x_2 = 60\,\text{cm}$). Que vaut $x_G$ ?  
A. $15\,\text{cm}$ · B. $20\,\text{cm}$ · C. $30\,\text{cm}$ · D. $45\,\text{cm}$  
*Réponse :* **C** — $x_G = \dfrac{0 + 2 \times 60}{4} = 30\,\text{cm}$.

**Question 8 :** Pourquoi un passager est-il projeté vers l'avant quand la voiture freine brusquement ?  
A. Une force le pousse vers l'avant · B. Son corps conserve par inertie sa vitesse initiale vers l'avant · C. Son poids augmente · D. La voiture accélère  
*Réponse :* **B** — C'est une illustration directe de l'inertie (1re loi de Newton).
