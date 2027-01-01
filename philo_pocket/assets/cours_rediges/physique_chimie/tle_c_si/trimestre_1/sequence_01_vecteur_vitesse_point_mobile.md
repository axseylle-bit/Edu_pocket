# SÉQUENCE 01 : VECTEUR VITESSE D'UN POINT MOBILE

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 1)*  
**Thème :** Mécanique — Repérage cartésien, vecteur position $\overrightarrow{OM}(t)$, vecteur vitesse instantanée $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$ et vecteur unitaire tangent  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Repérer la position d'un point mobile $M$ dans un repère cartésien $(O, \vec{i}, \vec{j}, \vec{k})$ par ses **équations horaires** $x(t), y(t), z(t)$.
- Calculer le **vecteur vitesse instantanée** $\vec{v}(t) = \dfrac{d\overrightarrow{OM}}{dt}$ et sa norme $v = \sqrt{v_x^{2} + v_y^{2} + v_z^{2}}$.
- Établir l'**équation cartésienne de la trajectoire** $y(x)$ par élimination du paramètre temps $t$.
- Représenter $\vec{v}(t)$ tangent à la trajectoire et dans le sens du mouvement.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la notion de référentiel et la vitesse moyenne $\dfrac{\Delta d}{\Delta t}$.<br>• Pose la question : *« Comment passer d'une vitesse moyenne à la vitesse instantanée en un point précis d'une trajectoire courbe ? »* | • Relient la limite lorsque $\Delta t \rightarrow 0$ à la **dérivée temporelle** du vecteur position. | **Introduction : Cinématique**<br>• L'état cinématique d'un point dépend toujours du **référentiel** choisi. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Position & Vitesse) :** Dérive $\overrightarrow{OM}(t) = x(t)\vec{i} + y(t)\vec{j} + z(t)\vec{k}$.<br>• **Activité 2 (Trajectoire) :** Élimine $t$ entre $x(t)$ et $y(t)$ pour identifier une droite, parabole ou cercle.<br>• **Activité 3 (Vitesse moyenne vs instantanée) :** Compare l'approximation d'encadrement $v_i = \dfrac{M_{i-1}M_{i+1}}{2\tau}$ à la dérivée exacte. | • Dérivent des expressions polynomiales et trigonométriques simples.<br>• Calculent la norme $v(t)$ et tracent le vecteur $\vec{v}$ tangent à la courbe. | **Formules essentielles :**<br>• $\vec{v} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}$.<br>• $v = \sqrt{\dot{x}^{2} + \dot{y}^{2} + \dot{z}^{2}}$ ($\text{m/s}$).<br>• En pointage : $v(t_i) \approx \dfrac{M_{i-1}M_{i+1}}{2\tau}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Souligne les 3 caractéristiques de $\vec{v}(t)$ : point d'application $M$, **tangent à la trajectoire**, orienté dans le sens du mouvement. | • Recopient le tableau récapitulatif et la méthode d'élimination de $t$. | **Rappel unité :**<br>• $1\,\text{m/s} = 3{,}6\,\text{km/h}$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude complète d'un mobile décrit par $x(t) = 2t$ et $y(t) = 4t - 5t^{2}$. | • Déterminent $\vec{v}(t)$, $v(t)$, $y(x)$ et le sommet de la trajectoire. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Vecteur position et équations horaires
Dans un repère orthonormé $(O, \vec{i}, \vec{j}, \vec{k})$ lié à un référentiel donné :
$$\overrightarrow{OM}(t) = x(t)\,\vec{i} + y(t)\,\vec{j} + z(t)\,\vec{k}$$
Les fonctions $x(t), y(t), z(t)$ sont les **équations horaires** (ou paramétriques) du mouvement. En éliminant $t$, on obtient l'**équation cartésienne de la trajectoire**.

### 2. Vecteur vitesse instantanée
Le vecteur vitesse instantanée est la **dérivée temporelle** du vecteur position :
$$\vec{v}(t) = \dfrac{d\overrightarrow{OM}}{dt} = v_x\,\vec{i} + v_y\,\vec{j} + v_z\,\vec{k} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}$$
- **Norme :** $v(t) = \sqrt{v_x^{2} + v_y^{2} + v_z^{2}}$ (en $\text{m/s}$).
- **Direction :** toujours **tangente** à la trajectoire au point $M$.
- **Sens :** celui du mouvement.
- **Méthode expérimentale (enregistrement à intervalle $\tau$) :** $v_i = \dfrac{M_{i-1}M_{i+1}}{2\tau}$.

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Dérivation simple
Les équations horaires d'un mobile sont $x(t) = 3t - 1$ et $y(t) = 2t^{2} + 1$ (en $\text{m}$, $t$ en $\text{s}$).
1. Donner les coordonnées du vecteur vitesse $\vec{v}(t)$.
2. Calculer la norme $v$ à l'instant $t = 2{,}0\,\text{s}$.

### Niveau 2 : Équation de trajectoire
Un mobile a pour équations horaires $x(t) = 4t$ et $y(t) = -5t^{2} + 10t$.
1. Établir l'équation cartésienne $y(x)$ de la trajectoire. Quelle est sa nature ?
2. Déterminer la date $t_S$ à laquelle le mobile passe par le sommet $S$ ($v_y = 0$).

### Niveau 3 : Mouvement plan trigonométrique
Un mobile décrit une trajectoire telle que $x(t) = R\cos(\omega t)$ et $y(t) = R\sin(\omega t)$ ($R = 2{,}0\,\text{m}$, $\omega = 3{,}0\,\text{rad/s}$).
1. Montrer que la trajectoire est un cercle de rayon $R$.
2. Montrer que la norme de la vitesse est constante et calculer sa valeur.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $v_x = \dot{x} = 3\,\text{m/s}$ et $v_y = \dot{y} = 4t$.
2. À $t = 2{,}0\,\text{s}$ : $v_x = 3$, $v_y = 8 \Rightarrow v = \sqrt{3^{2} + 8^{2}} = \sqrt{73} \approx \mathbf{8{,}54\,\text{m/s}}$.

#### Niveau 2
1. $t = \dfrac{x}{4} \Rightarrow y(x) = -\dfrac{5}{16}\,x^{2} + \dfrac{5}{2}\,x$ (**parabole**).
2. $v_y = -10t + 10 = 0 \Rightarrow t_S = \mathbf{1{,}0\,\text{s}}$.

#### Niveau 3
1. $x^{2} + y^{2} = R^{2}(\cos^{2}\omega t + \sin^{2}\omega t) = R^{2}$ : **cercle** de centre $O$ et rayon $R$.
2. $v_x = -R\omega\sin(\omega t)$, $v_y = R\omega\cos(\omega t) \Rightarrow v = R\omega = 2{,}0 \times 3{,}0 = \mathbf{6{,}0\,\text{m/s}}$ (constante).

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Étude cinématique d'un projectile — Barème analytique sur 20 points)
Dans un repère $(O, \vec{i}, \vec{j})$ ($Oy$ vertical vers le haut), un mobile $M$ a pour équations horaires (en $\text{m}$, $t$ en $\text{s}$) :
$$x(t) = 6t \qquad \text{et} \qquad y(t) = -5t^{2} + 8t$$

**Questions :**
1. Déterminer la position initiale $M_0$ ($t = 0$). *(3 pts)*
2. Déterminer les coordonnées du vecteur vitesse $\vec{v}(t)$, puis sa norme initiale $v_0$ et l'angle $\alpha_0$ qu'il fait avec l'horizontale. *(5 pts)*
3. Établir l'équation cartésienne $y(x)$ de la trajectoire. *(4 pts)*
4. Calculer l'instant $t_S$ de passage au sommet $S$ et les coordonnées $(x_S, y_S)$ du sommet. *(4 pts)*
5. Calculer l'abscisse $x_P$ du point de chute sur l'axe $Ox$ ($y = 0$, $t > 0$) et la vitesse d'impact $v_P$. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | À $t = 0$ : $x_0 = 0$, $y_0 = 0 \Rightarrow M_0 = \mathbf{O(0\,;\,0)}$ | **3 pts** |
| **Q2** | $v_x = 6$, $v_y = -10t + 8$ ; à $t = 0$ : $v_0 = \sqrt{6^{2} + 8^{2}} = \mathbf{10\,\text{m/s}}$ ; $\tan\alpha_0 = \dfrac{8}{6} \Rightarrow \alpha_0 \approx \mathbf{53{,}1^\circ}$ | **5 pts** |
| **Q3** | $t = \dfrac{x}{6} \Rightarrow y(x) = \mathbf{-\dfrac{5}{36}\,x^{2} + \dfrac{4}{3}\,x}$ | **4 pts** |
| **Q4** | $v_y = 0 \Rightarrow t_S = \mathbf{0{,}80\,\text{s}}$ ; $x_S = \mathbf{4{,}8\,\text{m}}$ ; $y_S = \mathbf{3{,}2\,\text{m}}$ | **4 pts** |
| **Q5** | $y = 0 \Rightarrow t_P = \mathbf{1{,}6\,\text{s}}$ ; $x_P = \mathbf{9{,}6\,\text{m}}$ ; $v_P = \sqrt{6^{2} + (-8)^{2}} = \mathbf{10\,\text{m/s}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (vecteur vitesse, trajectoire et propriétés du projectile)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Le vecteur vitesse instantanée $\vec{v}$ est toujours :  
A. Perpendiculaire à la trajectoire · B. Tangent à la trajectoire · C. Vertical · D. Dirigé vers l'origine  
*Réponse :* **B** — Et orienté dans le sens du mouvement.

**Question 2 :** Comment obtient-on $\vec{v}(t)$ à partir de $\overrightarrow{OM}(t)$ ?  
A. En intégrant · B. En dérivant par rapport au temps $t$ · C. En multipliant par $t$ · D. En divisant par $t$  
*Réponse :* **B** — $\vec{v} = d\overrightarrow{OM}/dt$.

**Question 3 :** Si $x(t) = 5t + 2$, alors $v_x(t)$ vaut :  
A. $5t$ · B. $5\,\text{m/s}$ · C. $2\,\text{m/s}$ · D. $7\,\text{m/s}$  
*Réponse :* **B** — Dérivée de $5t + 2$.

**Question 4 :** Au sommet d'une trajectoire parabolique (axe $Oy$ vertical), quelle composante s'annule ?  
A. $v_x$ · B. $v_y$ · C. $v$ · D. $x$  
*Réponse :* **B** — La tangente est horizontale.

**Question 5 :** Que vaut $72\,\text{km/h}$ exprimé en $\text{m/s}$ ?  
A. $15\,\text{m/s}$ · B. $20\,\text{m/s}$ · C. $25\,\text{m/s}$ · D. $36\,\text{m/s}$  
*Réponse :* **B** — $\dfrac{72}{3}{,}6 = 20$.

**Question 6 :** L'unité légale de la norme de la vitesse est :  
A. $\text{km/h}$ · B. $\text{m/s}$ · C. $\text{m/s}^{2}$ · D. $\text{rad/s}$  
*Réponse :* **B** — Mètre par seconde.

**Question 7 :** Comment obtient-on l'équation cartésienne $y(x)$ d'une trajectoire plane ?  
A. En dérivant $y$ · B. En éliminant le temps $t$ entre $x(t)$ et $y(t)$ · C. En posant $t = 0$ · D. En posant $x = y$  
*Réponse :* **B** — Méthode paramétrique standard.

**Question 8 :** La norme du vecteur vitesse plan $(v_x, v_y)$ s'écrit :  
A. $v_x + v_y$ · B. $\sqrt{v_x^{2} + v_y^{2}}$ · C. $v_x^{2} + v_y^{2}$ · D. $v_x \cdot v_y$  
*Réponse :* **B** — Théorème de Pythagore.
