# SÉQUENCE 03 : TRAVAIL ET PUISSANCE DES FORCES EN TRANSLATION

**Discipline :** Physique-Chimie  
**Classe :** Première S-SI (1ère S-SI) – Lycée  
**Trimestre :** 1er Trimestre *(Semaine 2)*  
**Thème :** Mécanique — Travail d'une force constante, travail du poids, puissance mécanique et rendement  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Calculer le **travail d'une force constante** lors d'un déplacement rectiligne : $W_{AB}(\vec{F}) = \vec{F} \cdot \overrightarrow{AB} = F \times AB \times \cos(\alpha)$.
- Distinguer un **travail moteur** ($> 0$), un **travail résistant** ($< 0$) et un **travail nul** ($= 0$).
- Calculer le **travail du poids** ($W_{AB}(\vec{P}) = \pm m\,g\,h$) et montrer qu'il ne dépend pas du chemin suivi.
- Calculer la **puissance moyenne** ($\mathcal{P}_m = \dfrac{W}{\Delta t}$) et la **puissance instantanée** ($\mathcal{P} = \vec{F} \cdot \vec{v}$).

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les projections vectorielles et le produit scalaire.<br>• Pose la question : *« Pour monter une caisse au 3e étage, l'effort fourni par la pesanteur dépend-il de la pente de l'escalier ou seulement de la hauteur ? »* | • Comprennent que seul le dénivelé vertical intervient pour le travail du poids. | **Introduction : Travail mécanique**<br>• Le travail mesure l'énergie transférée par une force lors du déplacement de son point d'application (unité : **joule**, $\text{J}$). |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Force constante) :** Définit $W_{AB}(\vec{F}) = \vec{F} \cdot \overrightarrow{AB} = F \cdot AB \cdot \cos(\alpha)$.<br>• **Activité 2 (Travail du poids) :** Démontre $W_{AB}(\vec{P}) = m\,g\,(z_A - z_B)$ (force conservative).<br>• **Activité 3 (Puissance) :** Établit $\mathcal{P}_m = \dfrac{W}{\Delta t}$ et $\mathcal{P} = F \cdot v \cdot \cos(\alpha)$ (en **watts**, $\text{W}$). | • Déterminent le signe du travail selon l'angle $\alpha$ (aigu, obtus ou droit).<br>• Calculent le travail du poids en montée et en descente.<br>• Convertissent $\text{kW}$, $\text{MW}$ et cheval-vapeur ($1\,\text{ch} \approx 736\,\text{W}$). | **Formules essentielles :**<br>• $W_{AB}(\vec{F}) = F \times AB \times \cos(\alpha)$ ($\text{J}$).<br>• $W_{AB}(\vec{P}) = m\,g\,(z_A - z_B)$.<br>• $\mathcal{P}_m = \dfrac{W}{\Delta t}$ · $\mathcal{P} = \vec{F} \cdot \vec{v}$ ($\text{W}$). |
| **3. Synthèse & Trace écrite** *(25 min)* | • Compare les 3 signes du travail : moteur ($\alpha < 90^\circ$), nul ($\alpha = 90^\circ$), résistant ($\alpha > 90^\circ$). | • Recopient le tableau récapitulatif et retiennent que la réaction normale $\vec{R}_n$ ne travaille jamais. | **Astuce clé :**<br>• Descente : $W(\vec{P}) = +m\,g\,h > 0$ (**moteur**).<br>• Montée : $W(\vec{P}) = -m\,g\,h < 0$ (**résistant**). |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un chariot hissé sur un plan incliné avec frottements et calcul de la puissance du moteur. | • Calculent $W(\vec{P})$, $W(\vec{R}_n)$, $W(\vec{f})$ et $\mathcal{P}$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Travail d'une force constante en translation
Lorsqu'un solide subit une translation rectiligne de $A$ vers $B$, le **travail** d'une force constante $\vec{F}$ s'exprime en **joules** ($\text{J}$) par le produit scalaire :
$$W_{AB}(\vec{F}) = \vec{F} \cdot \overrightarrow{AB} = F \times AB \times \cos(\alpha)$$
où $\alpha = (\vec{F}, \overrightarrow{AB})$ est l'angle entre la force et le déplacement :
- **$\alpha < 90^\circ$** ($\cos(\alpha) > 0$) : **$W > 0$**, le travail est **moteur** (la force favorise le mouvement).
- **$\alpha = 90^\circ$** ($\cos(\alpha) = 0$) : **$W = 0$**, le travail est **nul** (ex. réaction normale $\vec{R}_n$).
- **$\alpha > 90^\circ$** ($\cos(\alpha) < 0$) : **$W < 0$**, le travail est **résistant** (ex. frottements $\vec{f}$ : $W_{AB}(\vec{f}) = -f \times AB$).

### 2. Travail du poids (force conservative)
Le travail du poids $\vec{P}$ lors d'un déplacement quelconque de $A$ (altitude $z_A$) vers $B$ (altitude $z_B$) **ne dépend pas du chemin suivi** :
$$W_{AB}(\vec{P}) = m \times g \times (z_A - z_B)$$
En notant $h = |z_A - z_B|$ le dénivelé vertical :
- **Descente** ($z_A > z_B$) : $W_{AB}(\vec{P}) = +m\,g\,h$ (**moteur**).
- **Montée** ($z_A < z_B$) : $W_{AB}(\vec{P}) = -m\,g\,h$ (**résistant**).
- **Déplacement horizontal** ($z_A = z_B$) : $W_{AB}(\vec{P}) = 0$.

### 3. Puissance d'une force en translation
- **Puissance moyenne** (en **watts**, $\text{W}$) :
$$\mathcal{P}_m = \dfrac{W_{AB}(\vec{F})}{\Delta t}$$
- **Puissance instantanée** (à la vitesse $\vec{v}$) :
$$\mathcal{P} = \vec{F} \cdot \vec{v} = F \times v \times \cos(\alpha)$$
*(Si $\vec{F}$ et $\vec{v}$ sont colinéaires de même sens : $\mathcal{P} = F \times v$. Rappel : $1\,\text{kW} = 10^{3}\,\text{W}$ ; $1\,\text{ch} \approx 736\,\text{W}$.)*

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Applications directes
1. Un élève tire une valise sur $AB = 20\,\text{m}$ avec une force constante $F = 40\,\text{N}$ inclinée de $\alpha = 60^\circ$ par rapport à l'horizontale. Calculer $W_{AB}(\vec{F})$.
2. Une mangue de masse $m = 300\,\text{g}$ tombe d'une branche haute de $h = 5{,}0\,\text{m}$ ($g = 10\,\text{N/kg}$). Calculer le travail de son poids.
3. Un camion exerce une force de traction constante $F = 2\,500\,\text{N}$ à la vitesse constante $v = 72\,\text{km/h}$. Calculer la puissance développée (en $\text{kW}$).

### Niveau 2 : Plan incliné avec frottements
Une caisse de masse $m = 50\,\text{kg}$ est tirée vers le haut le long d'une rampe de longueur $L = 10\,\text{m}$, inclinée de $\alpha = 30^\circ$ sur l'horizontale, à vitesse constante. Les frottements valent $f = 50\,\text{N}$ ($g = 10\,\text{N/kg}$).
1. Calculer la hauteur $h$ d'élévation de la caisse.
2. Calculer le travail du poids $\vec{P}$, le travail de la réaction normale $\vec{R}_n$ et le travail des frottements $\vec{f}$.
3. Sachant que la somme des travaux est nulle (vitesse constante), en déduire le travail et la valeur de la force motrice $\vec{F}$ parallèle à la rampe.

### Niveau 3 : Grue portuaire à Owendo
Une grue lève un conteneur de masse $m = 4{,}0\,\text{tonnes}$ sur une hauteur $h = 15\,\text{m}$ à vitesse constante en une durée $\Delta t = 20\,\text{s}$ ($g = 10\,\text{N/kg}$).
1. Calculer le travail fourni par le câble de la grue.
2. Calculer la puissance utile $\mathcal{P}_u$ développée en $\text{kW}$.
3. Le rendement du moteur est $\eta = 80\,\%$. Quelle puissance électrique $\mathcal{P}_{\text{abs}}$ absorbe-t-il ?

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $W_{AB}(\vec{F}) = 40 \times 20 \times \cos(60^\circ) = 800 \times 0{,}50 = \mathbf{400\,\text{J}}$ (moteur).
2. $W(\vec{P}) = +m\,g\,h = 0{,}300 \times 10 \times 5{,}0 = \mathbf{+15\,\text{J}}$ (moteur).
3. $v = \dfrac{72}{3{,}6} = 20\,\text{m/s} \Rightarrow \mathcal{P} = 2\,500 \times 20 = 50\,000\,\text{W} = \mathbf{50\,\text{kW}}$.

#### Niveau 2
1. $h = L \times \sin(30^\circ) = 10 \times 0{,}50 = \mathbf{5{,}0\,\text{m}}$.
2. - $W(\vec{P}) = -m\,g\,h = -50 \times 10 \times 5{,}0 = \mathbf{-2\,500\,\text{J}}$.
   - $W(\vec{R}_n) = \mathbf{0\,\text{J}}$ (perpendiculaire au déplacement).
   - $W(\vec{f}) = -f \times L = -50 \times 10 = \mathbf{-500\,\text{J}}$.
3. $W(\vec{F}) + W(\vec{P}) + W(\vec{f}) = 0 \Rightarrow W(\vec{F}) = 2\,500 + 500 = \mathbf{3\,000\,\text{J}}$ ; $F = \dfrac{3\,000}{10} = \mathbf{300\,\text{N}}$.

#### Niveau 3
1. $W = m\,g\,h = 4\,000 \times 10 \times 15 = \mathbf{6{,}0 \times 10^{5}\,\text{J}}$ ($600\,\text{kJ}$).
2. $\mathcal{P}_u = \dfrac{6{,}0 \times 10^{5}}{20} = 30\,000\,\text{W} = \mathbf{30\,\text{kW}}$.
3. $\eta = \dfrac{\mathcal{P}_u}{\mathcal{P}_{\text{abs}}} \Rightarrow \mathcal{P}_{\text{abs}} = \dfrac{30}{0{,}80} = \mathbf{37{,}5\,\text{kW}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Montée d'un camion de grumes — Barème analytique sur 20 points)
Un camion forestier de masse totale $m = 12\,\text{tonnes}$ gravit une côte rectiligne de longueur $L = 1{,}0\,\text{km}$ présentant une pente de $5\,\%$ ($\sin(\alpha) = 0{,}05$) à la vitesse constante $v = 36\,\text{km/h}$. Les forces de frottement équivalent à une force unique $f = 2\,000\,\text{N}$ opposée au mouvement ($g = 10\,\text{N/kg}$).

**Questions :**
1. Convertir $m$, $L$ et $v$ dans les unités du Système International. *(3 pts)*
2. Calculer le dénivelé vertical $h$ gravi par le camion. *(3 pts)*
3. Calculer le travail du poids $W(\vec{P})$ et le travail des frottements $W(\vec{f})$ sur toute la côte. *(5 pts)*
4. Déterminer la force motrice $F_m$ développée par le moteur (le camion roule à vitesse constante). *(5 pts)*
5. Calculer la puissance motrice $\mathcal{P}_m$ développée en $\text{kW}$. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $m = 12\,000\,\text{kg}$ ; $L = 1\,000\,\text{m}$ ; $v = 10\,\text{m/s}$ | **3 pts** |
| **Q2** | $h = L \times \sin(\alpha) = 1\,000 \times 0{,}05 = \mathbf{50\,\text{m}}$ | **3 pts** |
| **Q3** | $W(\vec{P}) = -12\,000 \times 10 \times 50 = \mathbf{-6{,}0 \times 10^{6}\,\text{J}}$ ; $W(\vec{f}) = -2\,000 \times 1\,000 = \mathbf{-2{,}0 \times 10^{6}\,\text{J}}$ | **5 pts** |
| **Q4** | $W(\vec{F}_m) = 8{,}0 \times 10^{6}\,\text{J} \Rightarrow F_m = \dfrac{8{,}0 \times 10^{6}}{1\,000} = \mathbf{8\,000\,\text{N}}$ | **5 pts** |
| **Q5** | $\mathcal{P}_m = F_m \times v = 8\,000 \times 10 = 80\,000\,\text{W} = \mathbf{80\,\text{kW}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (signes moteur/résistant et unités SI exacts)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est l'unité légale (SI) du travail d'une force ?  
A. Le watt ($\text{W}$) · B. Le joule ($\text{J}$) · C. Le newton ($\text{N}$) · D. Le volt ($\text{V}$)  
*Réponse :* **B** — $1\,\text{J} = 1\,\text{N}\cdot\text{m}$.

**Question 2 :** Quand le travail d'une force constante est-il **nul** ?  
A. Quand $\alpha = 0^\circ$ · B. Quand $\alpha = 90^\circ$ · C. Quand $\alpha = 180^\circ$ · D. Quand $F$ est grande  
*Réponse :* **B** — $\cos(90^\circ) = 0$.

**Question 3 :** Lors d'une **montée** de dénivelé $h$, le travail du poids est :  
A. $+m\,g\,h$ · B. $-m\,g\,h$ · C. $0$ · D. $m\,g\,h^{2}$  
*Réponse :* **B** — Il s'oppose au déplacement (travail résistant).

**Question 4 :** Le travail d'une force de frottement constante $f$ sur une distance $d$ vaut :  
A. $+f \times d$ · B. $-f \times d$ · C. $0$ · D. $\dfrac{f}{d}$  
*Réponse :* **B** — $\vec{f}$ est opposé au déplacement ($\alpha = 180^\circ$).

**Question 5 :** Quelle formule donne la puissance instantanée d'une force colinéaire à $\vec{v}$ ?  
A. $\mathcal{P} = \dfrac{F}{v}$ · B. $\mathcal{P} = F \times v$ · C. $\mathcal{P} = F + v$ · D. $\mathcal{P} = F \times t$  
*Réponse :* **B** — Exprimée en watts ($\text{W}$).

**Question 6 :** Une force produit $1\,200\,\text{J}$ en $4\,\text{s}$. Sa puissance moyenne vaut :  
A. $300\,\text{W}$ · B. $4\,800\,\text{W}$ · C. $120\,\text{W}$ · D. $3\,000\,\text{W}$  
*Réponse :* **A** — $\mathcal{P}_m = \dfrac{1\,200}{4} = 300\,\text{W}$.

**Question 7 :** Quel est le travail du poids lors d'un déplacement purement horizontal ?  
A. $m\,g\,L$ · B. $-m\,g\,L$ · C. $0\,\text{J}$ · D. $m\,g$  
*Réponse :* **C** — $\vec{P}$ est perpendiculaire au déplacement ($z_A = z_B$).

**Question 8 :** Le travail du poids entre deux points $A$ et $B$ dépend :  
A. De la forme du trajet · B. De la vitesse · C. Uniquement de la différence d'altitude $z_A - z_B$ · D. De la durée  
*Réponse :* **C** — Le poids est une force conservative.
