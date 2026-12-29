# SÉQUENCE 01 : CINÉMATIQUE DU POINT MATÉRIEL

**Discipline :** Physique-Chimie  
**Classe :** Première S-SI (1ère S-SI) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 1)*  
**Thème :** Mécanique — Vecteur position, vecteur vitesse, vecteur accélération, MRU et MRUV  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Repérer un mobile dans un repère $(O, \vec{i}, \vec{j})$ par son **vecteur position** $\overrightarrow{OM}(t)$ et connaître les équations horaires.
- Définir et calculer les **vecteurs vitesse** $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$ et **accélération** $\vec{a} = \dfrac{d\vec{v}}{dt}$.
- Caractériser et exploiter les équations horaires du **mouvement rectiligne uniforme (MRU)** et du **mouvement rectiligne uniformément varié (MRUV)**.
- Utiliser la relation indépendante du temps : $v_2^{2} - v_1^{2} = 2\,a\,(x_2 - x_1)$.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la vitesse instantanée de 2nde S.<br>• Pose la question : *« Lors du démarrage d'une voiture sur un boulevard droit à Libreville, la vitesse augmente régulièrement : comment décrire mathématiquement cette variation de vitesse ? »* | • Relient l'accélération à la rapidité de variation du vecteur vitesse au cours du temps. | **Introduction : La cinématique**<br>• Étudie le mouvement des corps sans s'occuper des causes (forces) qui le produisent. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Position, vitesse, accélération) :** Introduit $\overrightarrow{OM} = x(t)\,\vec{i} + y(t)\,\vec{j}$, puis dérive pour obtenir $\vec{v}$ et $\vec{a}$.<br>• **Activité 2 (MRU et MRUV) :** Compare $a = 0$ (MRU) et $a = \text{cte}$ (MRUV).<br>• **Activité 3 (Graphes & relation sans temps) :** Interprète les graphes $v(t)$ et $x(t)$ et démontre $v^{2} - v_0^{2} = 2\,a\,(x - x_0)$. | • Dérivent des fonctions polynômes simples $x(t)$.<br>• Déterminent la nature du mouvement à partir du signe du produit $\vec{a} \cdot \vec{v}$ ($> 0$ accéléré, $< 0$ décéléré).<br>• Calculent une distance de freinage sans connaître la durée. | **MRU ($a = 0$) :**<br>• $v(t) = v_0 = \text{cte}$ · $x(t) = v_0\,t + x_0$.<br>**MRUV ($a = \text{cte} \neq 0$) :**<br>• $v(t) = a\,t + v_0$.<br>• $x(t) = \dfrac{1}{2}\,a\,t^{2} + v_0\,t + x_0$.<br>• $v^{2} - v_0^{2} = 2\,a\,(x - x_0)$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Résume le tableau des coordonnées ($\overrightarrow{OM}$, $\vec{v}$, $\vec{a}$) et la méthode de lecture du signe de $a \times v$. | • Recopient les équations horaires et la relation indépendante du temps. | **Unité légale de l'accélération :**<br>• Le **mètre par seconde au carré** ($\text{m/s}^{2}$ ou $\text{m}\cdot\text{s}^{-2}$). |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un démarrage et d'un freinage d'urgence avec calcul de distance d'arrêt. | • Identifient les paramètres initiaux ($x_0, v_0, a$) et appliquent les équations horaires. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Vecteurs position, vitesse et accélération
Dans un référentiel muni d'un repère orthonormé $(O, \vec{i}, \vec{j})$ :
- **Vecteur position :** $\overrightarrow{OM}(t) = x(t)\,\vec{i} + y(t)\,\vec{j}$ (coordonnées en $\text{m}$).
- **Vecteur vitesse instantanée :** dérivée temporelle du vecteur position :
$$\vec{v}(t) = \dfrac{d\overrightarrow{OM}}{dt} = v_x\,\vec{i} + v_y\,\vec{j} \qquad \text{avec} \qquad v_x = \dfrac{dx}{dt}, \quad v_y = \dfrac{dy}{dt}$$
  Sa norme vaut : $v = \sqrt{v_x^{2} + v_y^{2}}$ (en $\text{m/s}$).
- **Vecteur accélération :** dérivée temporelle du vecteur vitesse :
$$\vec{a}(t) = \dfrac{d\vec{v}}{dt} = a_x\,\vec{i} + a_y\,\vec{j} \qquad \text{avec} \qquad a_x = \dfrac{dv_x}{dt}, \quad a_y = \dfrac{dv_y}{dt}$$
  Sa norme vaut : $a = \sqrt{a_x^{2} + a_y^{2}}$ (en $\text{m/s}^{2}$).

### 2. Nature du mouvement rectiligne (critère $\vec{a} \cdot \vec{v}$)
Pour un mouvement rectiligne sur un axe $(O, x)$ :
- Si $a \times v = 0$ (avec $a = 0$) : mouvement **rectiligne uniforme**.
- Si **$a \times v > 0$** : mouvement **rectiligne accéléré**.
- Si **$a \times v < 0$** : mouvement **rectiligne retardé (décéléré)**.

### 3. Équations horaires fondamentales
#### A. Mouvement rectiligne uniforme (MRU : $a = 0$)
$$v(t) = v_0 \qquad \text{et} \qquad x(t) = v_0\,t + x_0$$

#### B. Mouvement rectiligne uniformément varié (MRUV : $a = \text{cte}$)
$$v(t) = a\,t + v_0 \qquad \text{et} \qquad x(t) = \dfrac{1}{2}\,a\,t^{2} + v_0\,t + x_0$$
**Relation indépendante du temps :**
$$v^{2} - v_0^{2} = 2\,a\,(x - x_0)$$

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Dérivation d'équations horaires
La position d'un mobile sur un axe $(Ox)$ est donnée par $x(t) = 2\,t^{2} - 4\,t + 5$ ($x$ en $\text{m}$, $t$ en $\text{s}$).
1. Déterminer les expressions de la vitesse $v(t)$ et de l'accélération $a(t)$.
2. Quelle est la nature du mouvement ? Donner $x_0$, $v_0$ et $a$.
3. À quel instant $t_1$ la vitesse du mobile s'annule-t-elle ?

### Niveau 2 : Démarrage d'un véhicule
Une voiture initialement arrêtée ($v_0 = 0$) démarre sur une route rectiligne avec une accélération constante $a = 2{,}5\,\text{m/s}^{2}$.
1. Écrire les équations horaires $v(t)$ et $x(t)$ (avec $x_0 = 0$).
2. Calculer sa vitesse au bout de $t = 8{,}0\,\text{s}$ (en $\text{m/s}$ puis en $\text{km/h}$).
3. Quelle distance a-t-elle parcourue pendant ces $8{,}0\,\text{s}$ ?

### Niveau 3 : Freinage et distance d'arrêt
Un automobiliste roule à $v_0 = 90\,\text{km/h}$ sur la route Nationale 1 près de Kango. Il freine brutalement avec une décélération constante $a = -5{,}0\,\text{m/s}^{2}$.
1. Convertir $v_0$ en $\text{m/s}$.
2. Calculer la durée $\Delta t$ nécessaire pour immobiliser le véhicule.
3. Calculer la distance de freinage $d_f$ par deux méthodes différentes.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $v(t) = \dfrac{dx}{dt} = 4\,t - 4$ ($\text{m/s}$) · $a(t) = \dfrac{dv}{dt} = 4\,\text{m/s}^{2}$.
2. Accélération constante non nulle : **MRUV** ; $x_0 = 5\,\text{m}$, $v_0 = -4\,\text{m/s}$, $a = 4\,\text{m/s}^{2}$.
3. $v(t_1) = 0 \Rightarrow 4\,t_1 - 4 = 0 \Rightarrow t_1 = \mathbf{1{,}0\,\text{s}}$.

#### Niveau 2
1. $v(t) = 2{,}5\,t$ · $x(t) = \dfrac{1}{2} \times 2{,}5\,t^{2} = 1{,}25\,t^{2}$.
2. $v(8) = 2{,}5 \times 8{,}0 = \mathbf{20\,\text{m/s}} = 20 \times 3{,}6 = \mathbf{72\,\text{km/h}}$.
3. $x(8) = 1{,}25 \times 8{,}0^{2} = 1{,}25 \times 64 = \mathbf{80\,\text{m}}$.

#### Niveau 3
1. $v_0 = \dfrac{90}{3{,}6} = \mathbf{25\,\text{m/s}}$.
2. À l'arrêt, $v = 0 \Rightarrow a\,\Delta t + v_0 = 0 \Rightarrow \Delta t = \dfrac{-25}{-5{,}0} = \mathbf{5{,}0\,\text{s}}$.
3. - Méthode 1 (horaire) : $d_f = \dfrac{1}{2}(-5{,}0)(5{,}0)^{2} + 25(5{,}0) = -62{,}5 + 125 = \mathbf{62{,}5\,\text{m}}$.
   - Méthode 2 (sans temps) : $0^{2} - 25^{2} = 2(-5{,}0)\,d_f \Rightarrow d_f = \dfrac{-625}{-10} = \mathbf{62{,}5\,\text{m}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Dépassement / Arrêt d'un train Transgabonais — Barème analytique sur 20 points)
Un train du Transgabonais se déplace en ligne droite selon trois phases successives :
- **Phase 1 ($0 \leq t \leq 10\,\text{s}$) :** MRUV à partir du repos jusqu'à $v_1 = 20\,\text{m/s}$.
- **Phase 2 ($10\,\text{s} \leq t \leq 50\,\text{s}$) :** MRU à vitesse constante $v_1 = 20\,\text{m/s}$.
- **Phase 3 ($t \geq 50\,\text{s}$) :** freinage uniformément retardé jusqu'à l'arrêt complet avec $a_3 = -1{,}0\,\text{m/s}^{2}$.

**Questions :**
1. Calculer l'accélération $a_1$ et la distance $d_1$ parcourue pendant la Phase 1. *(5 pts)*
2. Calculer la distance $d_2$ parcourue pendant la Phase 2. *(3 pts)*
3. Déterminer la durée $\Delta t_3$ de la Phase 3 et l'instant total $t_f$ de l'arrêt complet. *(4 pts)*
4. Calculer la distance $d_3$ de freinage pendant la Phase 3. *(4 pts)*
5. En déduire la distance totale parcourue $D$ et la vitesse moyenne $v_m$ sur l'ensemble du trajet. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $a_1 = \dfrac{20 - 0}{10} = \mathbf{2{,}0\,\text{m/s}^{2}}$ ; $d_1 = \dfrac{1}{2} \times 2{,}0 \times 10^{2} = \mathbf{100\,\text{m}}$ | **5 pts** |
| **Q2** | $d_2 = v_1 \times \Delta t_2 = 20 \times 40 = \mathbf{800\,\text{m}}$ | **3 pts** |
| **Q3** | $\Delta t_3 = \dfrac{0 - 20}{-1{,}0} = \mathbf{20\,\text{s}}$ ; instant final $t_f = 50 + 20 = \mathbf{70\,\text{s}}$ | **4 pts** |
| **Q4** | $d_3 = \dfrac{0^{2} - 20^{2}}{2 \times (-1{,}0)} = \dfrac{-400}{-2{,}0} = \mathbf{200\,\text{m}}$ | **4 pts** |
| **Q5** | $D = 100 + 800 + 200 = \mathbf{1\,100\,\text{m}}$ ; $v_m = \dfrac{1\,100}{70} \approx \mathbf{15{,}7\,\text{m/s}}$ ($56{,}6\,\text{km/h}$) | **4 pts** |
| **TOTAL** | **Note sur 20 (rigoureuse gestion des phases et unités exactes)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est l'unité légale (SI) de l'accélération ?  
A. $\text{m/s}$ · B. $\text{m/s}^{2}$ · C. $\text{km/h}$ · D. $\text{m}\cdot\text{s}$  
*Réponse :* **B** — Variation de vitesse par seconde.

**Question 2 :** Le vecteur vitesse $\vec{v}$ est obtenu par dérivation du vecteur :  
A. Accélération $\vec{a}$ · B. Position $\overrightarrow{OM}$ · C. Force $\vec{F}$ · D. Quantité de mouvement  
*Réponse :* **B** — $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$.

**Question 3 :** Dans un MRU, l'accélération $a$ est égale à :  
A. $v_0$ · B. $0$ · C. $1\,\text{m/s}^{2}$ · D. $g$  
*Réponse :* **B** — La vitesse reste constante.

**Question 4 :** Un mouvement rectiligne est **retardé (décéléré)** lorsque :  
A. $a > 0$ · B. $a < 0$ · C. $a \times v < 0$ · D. $v = 0$  
*Réponse :* **C** — Accélération et vitesse sont de sens opposés.

**Question 5 :** Quelle est l'équation horaire $x(t)$ d'un MRUV d'accélération $a$ ?  
A. $a\,t + x_0$ · B. $\dfrac{1}{2}\,a\,t^{2} + v_0\,t + x_0$ · C. $v_0\,t$ · D. $2\,a\,t + v_0$  
*Réponse :* **B** — Primitive de $v(t) = a\,t + v_0$.

**Question 6 :** La relation indépendante du temps pour un MRUV est :  
A. $v - v_0 = 2\,a\,d$ · B. $v^{2} - v_0^{2} = 2\,a\,(x - x_0)$ · C. $v^{2} + v_0^{2} = a\,d$ · D. $v = a\,d$  
*Réponse :* **B** — Très utile pour calculer une distance de freinage.

**Question 7 :** Si $x(t) = 3\,t^{2} + 2\,t$, que vaut l'accélération $a$ ?  
A. $2\,\text{m/s}^{2}$ · B. $3\,\text{m/s}^{2}$ · C. $6\,\text{m/s}^{2}$ · D. $0$  
*Réponse :* **C** — $v(t) = 6\,t + 2 \Rightarrow a(t) = 6\,\text{m/s}^{2}$.

**Question 8 :** Un mobile part du repos ($v_0 = 0$) avec $a = 4\,\text{m/s}^{2}$. Quelle distance parcourt-il en $3\,\text{s}$ ?  
A. $6\,\text{m}$ · B. $12\,\text{m}$ · C. $18\,\text{m}$ · D. $36\,\text{m}$  
*Réponse :* **C** — $x = \dfrac{1}{2} \times 4 \times 3^{2} = 18\,\text{m}$.
