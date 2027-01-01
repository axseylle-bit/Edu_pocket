# SÉQUENCE 03 : VECTEUR ACCÉLÉRATION ET MOUVEMENT CIRCULAIRE UNIFORME

**Discipline :** Physique-Chimie  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 2)*  
**Thème :** Mécanique — $\vec{a} = \dfrac{d\vec{v}}{dt}$, repère de Frenet $(\vec{u}_t, \vec{u}_n)$, mouvement circulaire uniforme ($\vec{a} = \dfrac{v^{2}}{R}\vec{u}_n = R\omega^{2}\vec{u}_n$)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Calculer le **vecteur accélération** $\vec{a} = \dfrac{d\vec{v}}{dt} = \dfrac{d^{2}\overrightarrow{OM}}{dt^{2}}$ en coordonnées cartésiennes.
- Utiliser le signe de $\vec{a}\cdot\vec{v}$ pour qualifier un mouvement (**accéléré**, **décéléré**, **uniforme**).
- Exprimer $\vec{a}$ dans le **repère de Frenet** : $a_t = \dfrac{dv}{dt}$ et $a_n = \dfrac{v^{2}}{R}$.
- Caractériser le **mouvement circulaire uniforme (MCU)** : $a_t = 0$, accélération **centripète** $a = \dfrac{v^{2}}{R} = R\omega^{2}$ et période $T = \dfrac{2\pi}{\omega}$.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle $\vec{v} = \dfrac{d\overrightarrow{OM}}{dt}$.<br>• Pose la question : *« Pourquoi une centrifugeuse de laboratoire médical soumet-elle les cellules à une forte accélération malgré une vitesse constante ? »* | • Comprennent que le changement de direction de $\vec{v}$ crée une **accélération centripète** $a_n = R\omega^{2}$. | **Introduction : Accélération**<br>• Mesure la variation du **vecteur vitesse** (en norme et/ou en direction). |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Cartésien & $\vec{a}\cdot\vec{v}$) :** $\vec{a} = \ddot{x}\vec{i} + \ddot{y}\vec{j}$ ; $\vec{a}\cdot\vec{v} > 0$ (accéléré), $< 0$ (décéléré), $= 0$ (uniforme).<br>• **Activité 2 (Frenet) :** $\vec{a} = a_t\vec{u}_t + a_n\vec{u}_n$ ($a_t = \dfrac{dv}{dt}$, $a_n = \dfrac{v^{2}}{R}$).<br>• **Activité 3 (MCU) :** $a_t = 0$, $\vec{a} = R\omega^{2}\vec{u}_n$, $T = \dfrac{2\pi}{\omega}$. | • Dérivent deux fois les équations horaires.<br>• Calculent $a_n$, $\omega$ et $T$ pour un rotor de centrifugeuse. | **Formules essentielles :**<br>• $a_t = \dfrac{dv}{dt}$ · $a_n = \dfrac{v^{2}}{R} \geq 0$.<br>• **MCU :** $a_t = 0$, $a = \dfrac{v^{2}}{R} = R\omega^{2}$.<br>• $T = \dfrac{2\pi}{\omega} = \dfrac{2\pi R}{v}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Compare MRU ($\vec{a} = \vec{0}$), MRUV ($\vec{a}$ colinéaire à $\vec{v}$) et MCU ($\vec{a} \perp \vec{v}$ centripète). | • Recopient les formules et le schéma de Frenet. | **Unité légale :**<br>• $\text{m/s}^{2}$ (ou $\text{m}\cdot\text{s}^{-2}$). |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'une centrifugeuse de biologie ($N = 3\,000\,\text{tr/min}$, $R = 10\,\text{cm}$). | • Calculent $\omega$, $v$, $T$ et le rapport $a_n / g$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Vecteur accélération cartésien et nature du mouvement
$$\vec{a}(t) = \dfrac{d\vec{v}}{dt} = \ddot{x}\,\vec{i} + \ddot{y}\,\vec{j} + \ddot{z}\,\vec{k} \qquad (\text{unité : m/s}^{2})$$
- **$\vec{a}\cdot\vec{v} > 0$ :** mouvement **accéléré** · **$\vec{a}\cdot\vec{v} < 0$ :** **décéléré** · **$\vec{a}\cdot\vec{v} = 0$ :** **uniforme**.

### 2. Repère de Frenet et mouvement circulaire uniforme (MCU)
$$\vec{a} = \dfrac{dv}{dt}\,\vec{u}_t + \dfrac{v^{2}}{R}\,\vec{u}_n$$
Pour un **mouvement circulaire uniforme** ($v = R\omega = \text{cte}$) :
- **$a_t = 0$** et **$\vec{a} = \dfrac{v^{2}}{R}\,\vec{u}_n = R\,\omega^{2}\,\vec{u}_n$** (dirigée vers le centre : **centripète**).
- **Période :** $T = \dfrac{2\pi}{\omega} = \dfrac{2\pi R}{v}$ · **Fréquence :** $f = \dfrac{1}{T}$ ($\text{Hz}$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Dérivation
Un mobile a pour équations $x(t) = 2t^{2} + 1$ et $y(t) = -3t + 4$. Calculer $\vec{a}(t)$ et vérifier s'il est accéléré à $t = 1{,}0\,\text{s}$.

### Niveau 2 : Centrifugeuse médicale
Un tube est placé à $R = 12\,\text{cm}$ de l'axe d'une centrifugeuse tournant à $N = 3\,000\,\text{tr/min}$. Calculer $\omega$ et l'accélération centripète $a_n$.

### Niveau 3 : Virage routier
Une ambulance négocie un virage de rayon $R = 40\,\text{m}$ à $72\,\text{km/h}$. Calculer $a_n$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$v_x = 4t$, $v_y = -3 \Rightarrow a_x = 4\,\text{m/s}^{2}$, $a_y = 0$. À $t = 1\,\text{s}$, $\vec{a}\cdot\vec{v} = 4 \times 4 + 0 = +16 > 0$ (**accéléré**).

#### Niveau 2
$f = \dfrac{3\,000}{60} = 50\,\text{Hz} \Rightarrow \omega = 100\pi \approx 314\,\text{rad/s}$ · $a_n = 0{,}12 \times (100\pi)^{2} \approx \mathbf{1{,}18 \times 10^{4}\,\text{m/s}^{2}}$ ($\approx 1\,200\,g$).

#### Niveau 3
$v = \dfrac{72}{3{,}6} = 20\,\text{m/s} \Rightarrow a_n = \dfrac{20^{2}}{40} = \mathbf{10\,\text{m/s}^{2}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Rotor de centrifugeuse de laboratoire — Barème analytique sur 20 points)
Un échantillon sanguin $M$ est placé dans une centrifugeuse à une distance $R = 15\,\text{cm}$ de l'axe de rotation $O$. En régime permanent, le rotor tourne à vitesse angulaire constante avec une fréquence $f = 40\,\text{Hz}$.

**Questions :**
1. Calculer la période $T$ et la vitesse angulaire $\omega$ de l'échantillon. *(4 pts)*
2. Calculer la vitesse linéaire $v$ de l'échantillon $M$. *(4 pts)*
3. Donner les composantes $(a_t, a_n)$ du vecteur accélération dans la base de Frenet et calculer la norme $a$. *(4 pts)*
4. Représenter sur un schéma circulaire les vecteurs $\vec{v}$ et $\vec{a}$ au point $M$. *(4 pts)*
5. Comparer $a$ à l'intensité de la pesanteur $g = 9{,}8\,\text{m/s}^{2}$ (nombre de « $g$ ») et expliquer pourquoi les globules rouges sédimentent rapidement au fond du tube. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $T = \dfrac{1}{40} = \mathbf{0{,}025\,\text{s}}$ ; $\omega = 2\pi f = 80\pi \approx \mathbf{251{,}3\,\text{rad/s}}$ | **4 pts** |
| **Q2** | $v = R\,\omega = 0{,}15 \times 251{,}3 \approx \mathbf{37{,}7\,\text{m/s}}$ | **4 pts** |
| **Q3** | $a_t = 0$ ; $a = a_n = R\omega^{2} \approx \mathbf{9\,475\,\text{m/s}^{2}}$ | **4 pts** |
| **Q4** | $\vec{v}$ tangent au cercle dans le sens du mouvement ; $\vec{a}$ radial, dirigé vers le centre $O$ | **4 pts** |
| **Q5** | $\dfrac{a}{g} = \dfrac{9\,475}{9{,}8} \approx \mathbf{967\,g}$ : l'accélération radiale intense sépare rapidement les constituants par densité | **4 pts** |
| **TOTAL** | **Note sur 20 (MCU, Frenet et application biomédicale)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Dans un mouvement circulaire uniforme, le vecteur accélération est :  
A. Nul · B. Centripète ($\perp \vec{v}$) · C. Tangent à la trajectoire · D. Centrifuge  
*Réponse :* **B** — $\vec{a} = (v^{2}/R)\,\vec{u}_n$.

**Question 2 :** L'expression de l'accélération normale $a_n$ est :  
A. $\dfrac{dv}{dt}$ · B. $v^{2}/R$ · C. $\dfrac{R}{v}$ · D. $v\cdot R$  
*Réponse :* **B** — Ou $R\omega^{2}$.

**Question 3 :** Un mouvement est **décéléré** si :  
A. $\vec{a}\cdot\vec{v} > 0$ · B. $\vec{a}\cdot\vec{v} < 0$ · C. $\vec{a}\cdot\vec{v} = 0$ · D. $v = 0$  
*Réponse :* **B** — La vitesse diminue.

**Question 4 :** L'unité légale de l'accélération est :  
A. $\text{m/s}$ · B. $\text{m/s}^{2}$ · C. $\text{rad/s}$ · D. $\text{N}$  
*Réponse :* **B** — Mètre par seconde au carré.

**Question 5 :** Que vaut la période $T$ d'un MCU de vitesse angulaire $\omega$ ?  
A. $2\pi\omega$ · B. $2\\dfrac{pi}{\omega}$ · C. $\dfrac{\omega}{2}\pi$ · D. $\dfrac{1}{\omega}$  
*Réponse :* **B** — En secondes ($\text{s}$).

**Question 6 :** Si $v$ reste constante dans un MCU, l'accélération tangentielle $a_t$ vaut :  
A. $R\omega^{2}$ · B. $0$ · C. $\dfrac{v}{R}$ · D. $g$  
*Réponse :* **B** — $a_t = \dfrac{dv}{dt} = 0$.

**Question 7 :** Si la vitesse angulaire $\omega$ d'une centrifugeuse double, l'accélération centripète $a_n$ :  
A. Double · B. Quadruple · C. Reste constante · D. Est divisée par $2$  
*Réponse :* **B** — Car $a_n = R\omega^{2}$.

**Question 8 :** La fréquence $f$ est reliée à la période $T$ par :  
A. $f = 2\pi T$ · B. $f = \dfrac{1}{T}$ · C. $f = T^{2}$ · D. $f = \dfrac{T}{2}$  
*Réponse :* **B** — En hertz ($\text{Hz}$).
