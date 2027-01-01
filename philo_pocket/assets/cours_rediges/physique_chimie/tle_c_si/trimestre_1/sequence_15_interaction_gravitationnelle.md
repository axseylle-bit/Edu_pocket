# SÉQUENCE 15 : INTERACTION GRAVITATIONNELLE ET SATELLITES

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 9)*  
**Thème :** Mécanique céleste — Loi de Newton ($F = G\dfrac{m_A m_B}{d^{2}}$), champ $g(h)$, vitesse orbitale, 3e loi de Kepler et satellite géostationnaire  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Énoncer la **loi d'attraction universelle de Newton** : **$F = G\,\dfrac{m_A\,m_B}{d^{2}}$** ($G = 6{,}67 \times 10^{-11}\,\text{SI}$).
- Exprimer le **champ de gravitation** à l'altitude $h$ : **$g(h) = \dfrac{G\,M_T}{(R_T + h)^{2}} = g_0\left(\dfrac{R_T}{R_T + h}\right)^{2}$**.
- Montrer que le mouvement circulaire d'un satellite est **uniforme** et établir sa **vitesse** ($v = \sqrt{\dfrac{G\,M_T}{r}}$) et sa **période** ($T = 2\pi\sqrt{\dfrac{r^{3}}{G\,M_T}}$).
- Énoncer la **3e loi de Kepler** ($\dfrac{T^{2}}{r^{3}} = \text{cte}$) et définir un **satellite géostationnaire**.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la chute libre et le MCU.<br>• Pose la question : *« Pourquoi la Lune ne tombe-t-elle pas sur la Terre alors qu'elle est attirée par la Terre ? »* | • Comprennent que la force gravitationnelle est **centripète** et courbe continuellement sa trajectoire. | **Introduction : Gravitation**<br>• Force universelle attractive entre deux masses $m_A$ et $m_B$ distantes de $d$. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Champ $g(h)$) :** Relie $g_0 = \dfrac{G M_T}{R_T^{2}}$ et $g(h) = g_0\left(\dfrac{R_T}{R_T + h}\right)^{2}$.<br>• **Activité 2 (Satellite circulaire) :** 2e loi dans Frenet $\Rightarrow a_t = 0$ (uniforme), $v = \sqrt{\dfrac{G M_T}{r}}$ et **$\dfrac{T^{2}}{r^{3}} = \dfrac{4\pi^{2}}{G M_T}$**.<br>• **Activité 3 (Géostationnaire) :** Énonce les 3 conditions (équatorial, sens direct, $T \approx 24\,\text{h}$). | • Calculent la vitesse, la période et l'altitude d'un satellite.<br>• Appliquent la 3e loi de Kepler pour déterminer la masse d'une planète. | **Formules essentielles ($r = R_T + h$) :**<br>• $F = G\,\dfrac{m_A\,m_B}{r^{2}}$.<br>• $v = \sqrt{\dfrac{G\,M_T}{r}}$ (**indépendante de $m_s$**).<br>• **3e loi de Kepler :** $\dfrac{T^{2}}{r^{3}} = \dfrac{4\pi^{2}}{G\,M_T}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Insiste sur le référentiel **géocentrique** (satellites terrestres) vs **héliocentrique** (planètes autour du Soleil). | • Recopient les 3 conditions d'un satellite géostationnaire ($h \approx 35\,800\,\text{km}$). | **Constante :**<br>• $G = 6{,}67 \times 10^{-11}\,\text{N}\cdot\text{m}^{2}/\text{kg}^{2}$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude complète d'un satellite géostationnaire de télécommunications. | • Calculent $r$, $h$, $v$ et $g(h)$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Loi de gravitation et champ de pesanteur
- **Loi de Newton :** deux corps ponctuels de masses $m_A$ et $m_B$ distants de $r$ s'attirent avec la force :
$$F = G\,\dfrac{m_A\,m_B}{r^{2}} \qquad (G = 6{,}67 \times 10^{-11}\,\text{N}\cdot\text{m}^{2}\cdot\text{kg}^{-2})$$
- **Champ de gravitation** créé par la Terre (masse $M_T$, rayon $R_T$) à l'altitude $h$ ($r = R_T + h$) :
$$g(h) = \dfrac{G\,M_T}{(R_T + h)^{2}} = g_0\left(\dfrac{R_T}{R_T + h}\right)^{2} \qquad \text{avec } g_0 = \dfrac{G\,M_T}{R_T^{2}} \approx 9{,}8\,\text{m/s}^{2}$$

### 2. Satellite en orbite circulaire (référentiel géocentrique)
La force de gravitation est la seule force : $G\dfrac{M_T m_s}{r^{2}}\vec{u}_n = m_s(a_t\vec{u}_t + a_n\vec{u}_n)$.
- $a_t = 0 \implies$ le mouvement est **circulaire uniforme**.
- **Vitesse orbitale** (indépendante de la masse $m_s$ du satellite) : **$v = \sqrt{\dfrac{G\,M_T}{r}}$**.
- **Période de révolution** et **3e loi de Kepler** :
$$T = \dfrac{2\pi r}{v} = 2\pi\sqrt{\dfrac{r^{3}}{G\,M_T}} \iff \dfrac{T^{2}}{r^{3}} = \dfrac{4\pi^{2}}{G\,M_T} = \text{cte}$$

### 3. Satellite géostationnaire
Un satellite paraît **immobile** depuis un point fixe de la Terre s'il vérifie **3 conditions** :
1. Orbite contenue dans le **plan de l'équateur**.
2. Rotation dans le **même sens** que la Terre (Ouest $\rightarrow$ Est).
3. **Période $T$ égale à la période de rotation sidérale de la Terre** ($T \approx 86\,164\,\text{s} \approx 23\,\text{h}\,56\,\text{min}$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Champ à l'altitude de l'ISS
La station ISS évolue à l'altitude $h = 400\,\text{km}$ ($R_T = 6\,400\,\text{km}$, $g_0 = 9{,}8\,\text{m/s}^{2}$). Calculer $g(h)$.

### Niveau 2 : Vitesse orbitale basse
Calculer la vitesse orbitale de l'ISS à $h = 400\,\text{km}$ ($G M_T = 4{,}0 \times 10^{14}\,\text{m}^{3}\cdot\text{s}^{-2}$).

### Niveau 3 : 3e loi de Kepler
La Lune a une période $T_L = 27{,}3\,\text{j}$ à la distance $r_L = 3{,}84 \times 10^{8}\,\text{m}$. Déterminer la masse de la Terre $M_T$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$g(h) = 9{,}8 \times \left(\dfrac{6\,400}{6\,800}\right)^{2} \approx \mathbf{8{,}68\,\text{m/s}^{2}}$ *(l'ISS n'est donc **pas** hors de gravité !).*

#### Niveau 2
$r = 6\,800\,\text{km} = 6{,}8 \times 10^{6}\,\text{m} \Rightarrow v = \sqrt{\dfrac{4{,}0 \times 10^{14}}{6{,}8 \times 10^{6}}} \approx \mathbf{7\,670\,\text{m/s}}$ ($\approx 7{,}7\,\text{km/s}$).

#### Niveau 3
$T_L = 27{,}3 \times 86\,400 \approx 2{,}36 \times 10^{6}\,\text{s} \Rightarrow M_T = \dfrac{4\pi^{2} r_L^{3}}{G T_L^{2}} \approx \mathbf{6{,}0 \times 10^{24}\,\text{kg}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Satellite géostationnaire de télécommunications — Barème analytique sur 20 points)
Un satellite géostationnaire de télécommunications couvrant le Gabon décrit une orbite circulaire de rayon $r = R_T + h$.  
Données : $G = 6{,}67 \times 10^{-11}\,\text{SI}$ ; $M_T = 5{,}97 \times 10^{24}\,\text{kg}$ ; $R_T = 6\,380\,\text{km}$ ; $T = 86\,164\,\text{s}$.

**Questions :**
1. Rappeler le référentiel d'étude et les **3 conditions** pour qu'un satellite soit géostationnaire. *(4 pts)*
2. Montrer, par la 2e loi de Newton dans la base de Frenet, que son mouvement circulaire est **uniforme** et exprimer $v$. *(4 pts)*
3. Établir la **3e loi de Kepler** : $\dfrac{T^{2}}{r^{3}} = \dfrac{4\pi^{2}}{G\,M_T}$. *(4 pts)*
4. Calculer le rayon orbital $r$ puis l'altitude $h$ du satellite géostationnaire. *(4 pts)*
5. Calculer la vitesse orbitale $v$ du satellite (en $\text{km/s}$). *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | Référentiel **géocentrique** ; plan équatorial, même sens que la Terre, $T = T_{\text{sidérale}} \approx 86\,164\,\text{s}$ | **4 pts** |
| **Q2** | $a_t = 0 \implies v = \text{cte}$ ; $a_n = \dfrac{v^{2}}{r} = \dfrac{G M_T}{r^{2}} \implies v = \mathbf{\sqrt{\dfrac{G M_T}{r}}}$ | **4 pts** |
| **Q3** | $T = \dfrac{2\pi r}{v} \implies T^{2} = \dfrac{4\pi^{2} r^{2}}{G M_T / r} = \dfrac{4\pi^{2} r^{3}}{G M_T} \implies \mathbf{\dfrac{T^{2}}{r^{3}} = \dfrac{4\pi^{2}}{G M_T}}$ | **4 pts** |
| **Q4** | $r = \left(\dfrac{G M_T T^{2}}{4\pi^{2}}\right)^{\dfrac{1}{3}} \approx \mathbf{4{,}22 \times 10^{7}\,\text{m}}$ ; $h = r - R_T \approx \mathbf{35\,800\,\text{km}}$ | **4 pts** |
| **Q5** | $v = \dfrac{2\pi r}{T} \approx \mathbf{3{,}08 \times 10^{3}\,\text{m/s} \approx 3{,}08\,\text{km/s}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (mécanique céleste, Kepler et satellite géostationnaire)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** L'expression de la force gravitationnelle entre deux masses $m_A$ et $m_B$ distantes de $r$ est :  
A. $G m_A m_B / r$ · B. $G m_A m_B / r^{2}$ · C. $G m_A m_B r^{2}$ · D. $m_A m_B / G$  
*Réponse :* **B** — Inversement proportionnelle au carré de la distance.

**Question 2 :** La vitesse orbitale $v = \sqrt{\dfrac{G M_T}{r}}$ d'un satellite dépend-elle de sa propre masse $m_s$ ?  
A. Oui, proportionnelle à $m_s$ · B. Non, elle est indépendante de $m_s$ · C. Proportionnelle à $\sqrt{m_s}$ · D. Inversement à $m_s$  
*Réponse :* **B** — $m_s$ se simplifie dans la 2e loi.

**Question 3 :** Que stipule la **3e loi de Kepler** pour les satellites de la Terre ?  
A. $\dfrac{T}{r} = \text{cte}$ · B. $T^{2}/r^{3} = \text{cte}$ · C. $T^{3}/r^{2} = \text{cte}$ · D. $T \cdot r = \text{cte}$  
*Réponse :* **B** — Constante égale à $4\pi^{2}/(GM_T)$.

**Question 4 :** Quel est le référentiel adapté pour étudier un satellite de la Terre ?  
A. Terrestre · B. Géocentrique · C. Héliocentrique · D. Celui du satellite  
*Réponse :* **B** — Origine au centre de la Terre, axes vers des étoiles fixes.

**Question 5 :** Quelle est l'altitude approximative d'un satellite géostationnaire ?  
A. $400\,\text{km}$ · B. $35\,800\,\text{km}$ · C. $384\,000\,\text{km}$ · D. $1\,000\,\text{km}$  
*Réponse :* **B** — Orbite équatoriale unique.

**Question 6 :** Quelle est la période approximative d'un satellite géostationnaire ?  
A. $90\,\text{min}$ · B. $23\,\text{h}\,56\,\text{min}$ ($\approx 24\,\text{h}$) · C. $7\,\text{jours}$ · D. $365\,\text{jours}$  
*Réponse :* **B** — Période de rotation sidérale de la Terre.

**Question 7 :** Comment évolue le champ gravitationnel $g(h)$ lorsque l'altitude $h$ augmente ?  
A. Il augmente · B. Il diminue · C. Il reste constant · D. Il s'annule dès $100\,\text{km}$  
*Réponse :* **B** — En $1/(R_T + h)^{2}$.

**Question 8 :** La force de gravitation subie par un satellite en orbite circulaire est :  
A. Tangente · B. Centripète (vers le centre de la Terre) · C. Centrifuge · D. Nulle  
*Réponse :* **B** — Elle courbe la trajectoire en permanence.
