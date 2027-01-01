# SÉQUENCE 03 : VECTEUR ACCÉLÉRATION ET MOUVEMENT CIRCULAIRE UNIFORME

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 2)*  
**Thème :** Mécanique — $\vec{a} = \dfrac{d\vec{v}}{dt}$, base de Frenet $(\vec{u}_t, \vec{u}_n)$, mouvement circulaire uniforme ($a_t = 0$, $a_n = \dfrac{v^{2}}{R} = R\omega^{2}$)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Définir et calculer le **vecteur accélération** $\vec{a} = \dfrac{d\vec{v}}{dt} = \dfrac{d^{2}\overrightarrow{OM}}{dt^{2}}$ en coordonnées cartésiennes.
- Utiliser le **signe du produit scalaire $\vec{a}\cdot\vec{v}$** pour qualifier un mouvement (accéléré, décéléré, uniforme).
- Exprimer $\vec{a}$ dans le **repère de Frenet** $(\vec{u}_t, \vec{u}_n)$ : $a_t = \dfrac{dv}{dt}$ et $a_n = \dfrac{v^{2}}{R}$.
- Caractériser le **mouvement circulaire uniforme (MCU)** : $\vec{a} = \dfrac{v^{2}}{R}\,\vec{u}_n = R\omega^{2}\,\vec{u}_n$ (accélération centripète), période $T = \dfrac{2\pi}{\omega}$.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$ (Séquence 01).<br>• Pose la question : *« Un mobile qui tourne à vitesse constante $v = 10\,\text{m/s}$ a-t-il une accélération nulle ? »* | • Comprennent que même si $v = \text{cte}$, la **direction** de $\vec{v}$ change : $\vec{a} \neq \vec{0}$ (centripète). | **Introduction : L'accélération**<br>• Mesure la variation du **vecteur vitesse** (en norme et/ou en direction) par unité de temps ($\text{m/s}^{2}$). |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Cartésien & Signe $\vec{a}\cdot\vec{v}$) :** $\vec{a} = \ddot{x}\vec{i} + \ddot{y}\vec{j}$ ; compare accéléré ($>0$), décéléré ($<0$), uniforme ($=0$).<br>• **Activité 2 (Repère de Frenet) :** Introduit $\vec{a} = a_t\vec{u}_t + a_n\vec{u}_n$ avec $a_t = \dfrac{dv}{dt}$ et $a_n = \dfrac{v^{2}}{R}$.<br>• **Activité 3 (MCU) :** Montre $x = R\cos(\omega t)$, $y = R\sin(\omega t) \Rightarrow \vec{a} = -\omega^{2}\overrightarrow{OM}$. | • Dérivent deux fois les équations horaires.<br>• Calculent l'accélération centripète $a_n = \dfrac{v^{2}}{R}$ et la période $T = \dfrac{2\pi R}{v}$. | **Repère de Frenet :**<br>• $a_t = \dfrac{dv}{dt}$ · $a_n = \dfrac{v^{2}}{R} \geq 0$.<br>**MCU ($v = \text{cte}$) :**<br>• $a_t = 0$ · $\vec{a} = \dfrac{v^{2}}{R}\,\vec{u}_n = R\omega^{2}\,\vec{u}_n$.<br>• $T = \dfrac{2\pi}{\omega} = \dfrac{2\pi R}{v}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Récapitule les 3 mouvements types : MRU ($\vec{a} = \vec{0}$), MRUV ($\vec{a} = \text{cte}$ colinéaire à $\vec{v}$), MCU ($\vec{a} \perp \vec{v}$ centripète). | • Recopient le tableau comparatif et le schéma du repère de Frenet. | **Critère d'accélération :**<br>• $\vec{a}\cdot\vec{v} > 0$ : accéléré.<br>• $\vec{a}\cdot\vec{v} < 0$ : décéléré.<br>• $\vec{a}\cdot\vec{v} = 0$ : uniforme. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un satellite en orbite circulaire puis d'une voiture en virage. | • Calculent $v$, $\omega$, $T$ et $a_n$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Vecteur accélération en coordonnées cartésiennes
$$\vec{a}(t) = \dfrac{d\vec{v}}{dt} = \dfrac{d^{2}\overrightarrow{OM}}{dt^{2}} = \ddot{x}\,\vec{i} + \ddot{y}\,\vec{j} + \ddot{z}\,\vec{k} \qquad (\text{unité : m/s}^{2})$$
- **Nature du mouvement :**
  - **$\vec{a}\cdot\vec{v} > 0$** : mouvement **accéléré** ($v$ augmente).
  - **$\vec{a}\cdot\vec{v} < 0$** : mouvement **décéléré / retardé** ($v$ diminue).
  - **$\vec{a}\cdot\vec{v} = 0$** : mouvement **uniforme** ($v = \text{cte}$).

### 2. Accélération dans le repère de Frenet $(\vec{u}_t, \vec{u}_n)$
$$\vec{a} = a_t\,\vec{u}_t + a_n\,\vec{u}_n \qquad \text{avec} \qquad a_t = \dfrac{dv}{dt} \quad \text{et} \quad a_n = \dfrac{v^{2}}{R}$$
- $\vec{u}_t$ : vecteur unitaire **tangent** dans le sens du mouvement.
- $\vec{u}_n$ : vecteur unitaire **normal**, dirigé vers le **centre de courbure**.

### 3. Mouvement circulaire uniforme (MCU)
Lorsque $v = R\omega = \text{cte}$ sur un cercle de rayon $R$ :
- **$a_t = 0$** et **$\vec{a} = \dfrac{v^{2}}{R}\,\vec{u}_n = R\omega^{2}\,\vec{u}_n = -\omega^{2}\,\overrightarrow{OM}$** (accélération **centripète**).
- **Période :** $T = \dfrac{2\pi}{\omega} = \dfrac{2\pi R}{v}$ (en $\text{s}$) · **Fréquence :** $f = \dfrac{1}{T}$ (en $\text{Hz}$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Mouvement circulaire uniforme
Une voiture négocie un virage circulaire de rayon $R = 50\,\text{m}$ à la vitesse constante $v = 15\,\text{m/s}$.
1. Calculer sa vitesse angulaire $\omega$.
2. Calculer la norme de son accélération $a$.

### Niveau 2 : Nature d'un mouvement
À un instant $t$, $\vec{v} = 3\vec{i} - 4\vec{j}$ ($\text{m/s}$) et $\vec{a} = 2\vec{i} + 2\vec{j}$ ($\text{m/s}^{2}$). Le mouvement est-il accéléré ou décéléré ? Justifier par le produit scalaire.

### Niveau 3 : Relation $\vec{a} = -\omega^{2}\overrightarrow{OM}$
Un mobile a pour équations horaires $x(t) = 0{,}5\cos(4t)$ et $y(t) = 0{,}5\sin(4t)$. Déterminer $\vec{a}(t)$, montrer que $\vec{a} = -16\,\overrightarrow{OM}$ et calculer la période $T$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $\omega = \dfrac{v}{R} = \dfrac{15}{50} = \mathbf{0{,}30\,\text{rad/s}}$.
2. $a_t = 0$, $a = a_n = \dfrac{v^{2}}{R} = \dfrac{225}{50} = \mathbf{4{,}5\,\text{m/s}^{2}}$.

#### Niveau 2
$\vec{a}\cdot\vec{v} = (2)(3) + (2)(-4) = 6 - 8 = -2 < 0$ : mouvement **décéléré**.

#### Niveau 3
$\ddot{x} = -8\cos(4t) = -16x$ et $\ddot{y} = -8\sin(4t) = -16y \Rightarrow \vec{a} = -16\,\overrightarrow{OM}$.  
$\omega = 4\,\text{rad/s} \Rightarrow T = \dfrac{2\pi}{4} = \dfrac{\pi}{2} \approx \mathbf{1{,}57\,\text{s}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Mouvement d'un point d'une pale d'éolienne — Barème analytique sur 20 points)
L'extrémité $M$ d'une pale d'éolienne de longueur $R = 20\,\text{m}$ décrit un mouvement circulaire uniforme autour de l'axe $O$, à raison de $N = 15\,\text{tr/min}$.

**Questions :**
1. Calculer la fréquence $f$ (en $\text{Hz}$) et la période $T$ (en $\text{s}$) de rotation. *(4 pts)*
2. Calculer la vitesse angulaire $\omega$ (en $\text{rad/s}$). *(4 pts)*
3. Calculer la norme $v$ de la vitesse linéaire du point $M$. *(4 pts)*
4. Donner les composantes $(a_t, a_n)$ du vecteur accélération $\vec{a}$ dans la base de Frenet et calculer sa norme $a$. *(4 pts)*
5. Indiquer la direction, le sens et le rôle de $\vec{a}$ (et vérifier $\vec{a}\cdot\vec{v}$). *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $f = \dfrac{15}{60} = \mathbf{0{,}25\,\text{Hz}}$ ; $T = \dfrac{1}{f} = \mathbf{4{,}0\,\text{s}}$ | **4 pts** |
| **Q2** | $\omega = 2\pi f = \dfrac{\pi}{2} \approx \mathbf{1{,}57\,\text{rad/s}}$ | **4 pts** |
| **Q3** | $v = R\,\omega = 20 \times \dfrac{\pi}{2} = 10\pi \approx \mathbf{31{,}4\,\text{m/s}}$ | **4 pts** |
| **Q4** | $a_t = 0$ ; $a = a_n = R\omega^{2} = \dfrac{v^{2}}{R} \approx \mathbf{49{,}3\,\text{m/s}^{2}}$ | **4 pts** |
| **Q5** | Radiale, dirigée vers le centre $O$ (**centripète**), change la direction de $\vec{v}$ ; $\vec{a}\cdot\vec{v} = 0$ (uniforme) | **4 pts** |
| **TOTAL** | **Note sur 20 (cinématique circulaire uniforme et repère de Frenet)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Dans le repère de Frenet, l'accélération normale $a_n$ vaut :  
A. $\dfrac{dv}{dt}$ · B. $v^{2}/R$ · C. $\dfrac{v}{R}$ · D. $\dfrac{R}{v}^{2}$  
*Réponse :* **B** — Toujours positive ou nulle.

**Question 2 :** Un mouvement est **accéléré** si le produit scalaire $\vec{a}\cdot\vec{v}$ est :  
A. Négatif · B. Positif · C. Nul · D. Constant  
*Réponse :* **B** — L'angle entre $\vec{a}$ et $\vec{v}$ est aigu.

**Question 3 :** Dans un mouvement circulaire **uniforme**, l'accélération tangentielle $a_t$ vaut :  
A. $v^{2}/R$ · B. $0$ · C. $R\omega^{2}$ · D. $g$  
*Réponse :* **B** — Car $v = \text{cte}$.

**Question 4 :** L'accélération d'un mobile en MCU est :  
A. Centrifuge · B. Centripète (vers le centre) · C. Tangente · D. Nulle  
*Réponse :* **B** — $\vec{a} = -\omega^{2}\overrightarrow{OM}$.

**Question 5 :** Quelle est la relation entre la période $T$ et la vitesse angulaire $\omega$ ?  
A. $T = \dfrac{\omega}{2}\pi$ · B. $T = 2\\dfrac{pi}{\omega}$ · C. $T = 2\pi\omega$ · D. $T = \dfrac{1}{\omega}$  
*Réponse :* **B** — En secondes ($\text{s}$).

**Question 6 :** L'unité légale de l'accélération est :  
A. $\text{m/s}$ · B. $\text{m/s}^{2}$ · C. $\text{rad/s}$ · D. $\text{N/kg}^{2}$  
*Réponse :* **B** — Mètre par seconde au carré.

**Question 7 :** Si la vitesse $v$ double dans un virage de même rayon $R$, l'accélération centripète $a_n$ :  
A. Double · B. Quadruple · C. Reste constante · D. Est divisée par $2$  
*Réponse :* **B** — Car $a_n = v^{2}/R$.

**Question 8 :** La fréquence $f = \dfrac{1}{T}$ s'exprime en :  
A. $\text{s}$ · B. $\text{Hz}$ · C. $\text{rad}$ · D. $\text{m/s}$  
*Réponse :* **B** — Le hertz ($1\,\text{Hz} = 1\,\text{s}^{-1}$).
