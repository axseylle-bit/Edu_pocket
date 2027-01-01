# SÉQUENCE 01 : VECTEUR VITESSE D'UN POINT MOBILE

**Discipline :** Physique-Chimie  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 1)*  
**Thème :** Mécanique — Équations horaires, vecteur position $\overrightarrow{OM}(t)$, vecteur vitesse instantanée $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$ et équation de trajectoire  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Repérer la position d'un point mobile $M$ dans un repère cartésien $(O, \vec{i}, \vec{j}, \vec{k})$ par ses **équations horaires** $x(t), y(t), z(t)$.
- Calculer le **vecteur vitesse instantanée** $\vec{v}(t) = \dfrac{d\overrightarrow{OM}}{dt}$ et sa norme $v = \sqrt{v_x^{2} + v_y^{2} + v_z^{2}}$.
- Établir l'**équation cartésienne de la trajectoire** $y(x)$ par élimination du temps $t$ et tracer $\vec{v}$ tangent à la trajectoire.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les référentiels d'étude (terrestre, géocentrique, héliocentrique).<br>• Pose la question : *« Comment déterminer la vitesse exacte d'un mobile à un instant $t$ donné à partir de ses coordonnées ? »* | • Relient la vitesse instantanée à la **dérivée temporelle** du vecteur position. | **Introduction : Cinématique**<br>• Le mouvement dépend toujours du **référentiel** choisi. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Position & Vitesse) :** Dérive $\overrightarrow{OM}(t) = x(t)\vec{i} + y(t)\vec{j} + z(t)\vec{k}$.<br>• **Activité 2 (Trajectoire) :** Élimine $t$ entre $x(t)$ et $y(t)$ pour obtenir $y(x)$.<br>• **Activité 3 (Pointage expérimental) :** Calcule $v_i = \dfrac{M_{i-1}M_{i+1}}{2\tau}$ sur un enregistrement. | • Dérivent des fonctions polynomiales et trigonométriques simples.<br>• Calculent la norme $v(t)$ et tracent $\vec{v}$ tangent à la courbe. | **Formules essentielles :**<br>• $\vec{v} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}$.<br>• $v = \sqrt{v_x^{2} + v_y^{2} + v_z^{2}}$ ($\text{m/s}$).<br>• En pointage : $v(t_i) \approx \dfrac{M_{i-1}M_{i+1}}{2\tau}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Insiste sur les 3 caractéristiques de $\vec{v}(t)$ : origine $M$, **tangent à la trajectoire**, orienté dans le sens du mouvement. | • Recopient le tableau récapitulatif et la conversion $\text{km/h} \leftrightarrow \text{m/s}$. | **Conversion clé :**<br>• $1\,\text{m/s} = 3{,}6\,\text{km/h}$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un mobile défini par $x(t) = 3t$ et $y(t) = -5t^{2} + 6t$. | • Calculent $\vec{v}(t)$, $v(0)$ et $y(x)$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Vecteur position et équations horaires
Dans un repère orthonormé $(O, \vec{i}, \vec{j}, \vec{k})$ :
$$\overrightarrow{OM}(t) = x(t)\,\vec{i} + y(t)\,\vec{j} + z(t)\,\vec{k}$$
En éliminant le temps $t$ entre $x(t)$ et $y(t)$, on obtient l'**équation cartésienne $y(x)$ de la trajectoire**.

### 2. Vecteur vitesse instantanée
$$\vec{v}(t) = \dfrac{d\overrightarrow{OM}}{dt} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k} \qquad \text{et} \qquad v = \sqrt{v_x^{2} + v_y^{2} + v_z^{2}}$$
- **Direction :** toujours **tangente** à la trajectoire au point $M$.
- **Sens :** celui du mouvement.
- **Unité légale :** le mètre par seconde ($\text{m/s}$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Coordonnées et norme
Un mobile a pour équations horaires $x(t) = 4t + 1$ et $y(t) = 3t^{2}$ (en $\text{m}$, $t$ en $\text{s}$). Calculer $v_x(t)$, $v_y(t)$ et la norme $v$ à $t = 1{,}0\,\text{s}$.

### Niveau 2 : Équation de la trajectoire
On donne $x(t) = 2t$ et $y(t) = 4t^{2} - 2$. Établir $y(x)$ et identifier la nature de la trajectoire.

### Niveau 3 : Pointage expérimental
Sur un enregistrement à intervalles réguliers $\tau = 40\,\text{ms}$, on mesure $M_1 M_3 = 4{,}8\,\text{cm}$. Calculer la vitesse instantanée $v_2$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$v_x = 4\,\text{m/s}$, $v_y = 6t$ ; à $t = 1{,}0\,\text{s}$, $v = \sqrt{4^{2} + 6^{2}} = \sqrt{52} \approx \mathbf{7{,}21\,\text{m/s}}$.

#### Niveau 2
$t = \dfrac{x}{2} \Rightarrow y(x) = 4\left(\dfrac{x}{2}\right)^{2} - 2 = \mathbf{x^{2} - 2}$ (**parabole**).

#### Niveau 3
$v_2 = \dfrac{M_1 M_3}{2\tau} = \dfrac{0{,}048}{2 \times 0{,}040} = \mathbf{0{,}60\,\text{m/s}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Étude du mouvement d'un mobile plan — Barème analytique sur 20 points)
Dans un repère $(O, \vec{i}, \vec{j})$, un mobile $M$ a pour équations horaires (en $\text{m}$, $t$ en $\text{s}$) :
$$x(t) = 5t \qquad \text{et} \qquad y(t) = -5t^{2} + 10t$$

**Questions :**
1. Déterminer la position du mobile à $t = 0$. *(3 pts)*
2. Déterminer les coordonnées du vecteur vitesse $\vec{v}(t)$, sa norme initiale $v_0$ et l'angle $\alpha_0$ avec l'axe $Ox$. *(5 pts)*
3. Établir l'équation cartésienne $y(x)$ de la trajectoire. *(4 pts)*
4. Déterminer la date $t_S$ de passage au sommet $S$ ($v_y = 0$) et les coordonnées $(x_S, y_S)$. *(4 pts)*
5. Calculer la vitesse $v_S$ au sommet et l'abscisse $x_P$ du retour sur $Ox$ ($y = 0, t > 0$). *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | À $t = 0$ : $x = 0$, $y = 0 \Rightarrow \mathbf{O(0\,;\,0)}$ | **3 pts** |
| **Q2** | $v_x = 5$, $v_y = -10t + 10$ ; $v_0 = \sqrt{5^{2} + 10^{2}} = \sqrt{125} \approx \mathbf{11{,}2\,\text{m/s}}$ ; $\tan\alpha_0 = 2 \Rightarrow \alpha_0 \approx \mathbf{63{,}4^\circ}$ | **5 pts** |
| **Q3** | $t = \dfrac{x}{5} \Rightarrow y(x) = \mathbf{-\dfrac{1}{5}\,x^{2} + 2\,x}$ | **4 pts** |
| **Q4** | $v_y = 0 \Rightarrow t_S = \mathbf{1{,}0\,\text{s}}$ ; $x_S = \mathbf{5{,}0\,\text{m}}$ ; $y_S = \mathbf{5{,}0\,\text{m}}$ | **4 pts** |
| **Q5** | Au sommet $v_S = v_x = \mathbf{5{,}0\,\text{m/s}}$ ; retour sur $Ox$ ($t_P = 2{,}0\,\text{s}$) : $x_P = \mathbf{10\,\text{m}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (vecteur vitesse, dérivation et trajectoire)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Le vecteur vitesse $\vec{v}$ est obtenu à partir de $\overrightarrow{OM}$ par :  
A. Intégration · B. Dérivation par rapport au temps · C. Multiplication par $t$ · D. Division par $m$  
*Réponse :* **B** — $\vec{v} = d\overrightarrow{OM}/dt$.

**Question 2 :** Quelle est la direction du vecteur vitesse $\vec{v}$ ?  
A. Normale à la trajectoire · B. Tangente à la trajectoire · C. Toujours verticale · D. Toujours horizontale  
*Réponse :* **B** — Orienté dans le sens du mouvement.

**Question 3 :** Si $x(t) = 6t + 3$, alors $v_x(t)$ vaut :  
A. $6t$ · B. $6\,\text{m/s}$ · C. $3\,\text{m/s}$ · D. $9\,\text{m/s}$  
*Réponse :* **B** — Mouvement uniforme selon $Ox$.

**Question 4 :** Comment obtient-on l'équation cartésienne $y(x)$ ?  
A. En dérivant $y(t)$ · B. En éliminant $t$ entre $x(t)$ et $y(t)$ · C. En posant $t = 1$ · D. En additionnant $x$ et $y$  
*Réponse :* **B** — Équation de la trajectoire.

**Question 5 :** Que vaut $36\,\text{km/h}$ en $\text{m/s}$ ?  
A. $3{,}6\,\text{m/s}$ · B. $10\,\text{m/s}$ · C. $15\,\text{m/s}$ · D. $129{,}6\,\text{m/s}$  
*Réponse :* **B** — $\dfrac{36}{3}{,}6 = 10$.

**Question 6 :** Au sommet d'une trajectoire parabolique ($Oy$ vertical), que vaut $v_y$ ?  
A. $v_0$ · B. $0$ · C. $-g$ · D. $v_x$  
*Réponse :* **B** — La tangente est horizontale.

**Question 7 :** Sur un pointage à pas $\tau$, la vitesse en $M_i$ est approchée par :  
A. $M_i M_{i+1} / \tau$ · B. $M_{i-1} M_{i+1} / (2\tau)$ · C. $M_0 M_i / \tau$ · D. $2\tau / M_{i-1}M_{i+1}$  
*Réponse :* **B** — Méthode centrée plus précise.

**Question 8 :** L'unité légale de la vitesse est :  
A. $\text{km/h}$ · B. $\text{m/s}$ · C. $\text{m/s}^{2}$ · D. $\text{rad/s}$  
*Réponse :* **B** — Système International.
