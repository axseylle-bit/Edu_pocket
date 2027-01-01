# SÉQUENCE 24 : CIRCUITS RLC SÉRIE EN RÉGIME SINUSOÏDAL FORCÉ

**Discipline :** Physique-Chimie  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3e Trimestre *(Semaine 25)*  
**Thème :** Électricité — Impédance $Z$, construction de Fresnel, déphasage $\varphi$, résonance d'intensité ($L C \omega_0^{2} = 1$), facteur de qualité $Q$ et puissance $\mathcal{P} = U I \cos\varphi$  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Calculer l'**impédance $Z$** et le **déphasage $\varphi$** d'un circuit $(R, L, C)$ série alimenté par une tension sinusoïdale de pulsation $\omega = 2\pi N$.
- Caractériser la **résonance d'intensité** ($L C \omega_0^{2} = 1$, $Z = R$, $\varphi = 0$) et calculer la **bande passante $\Delta N$** et le **facteur de qualité $Q$**.
- Calculer la **puissance électrique moyenne** : **$\mathcal{P} = U\,I\cos\varphi = R\,I^{2}$**.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les grandeurs efficaces ($U = U_{\max}/\sqrt{2}$) et la formule de Thomson.<br>• Pose la question : *« Comment régler un circuit pour qu'il laisse passer un maximum de courant à une fréquence précise ? »* | • Relient ce maximum d'intensité à la **résonance** ($Z$ minimale). | **Introduction : Régime forcé**<br>• Le GBF impose la fréquence $N$ et la pulsation $\omega = 2\pi N$ au circuit $(R, L, C)$ série. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Impédance & Fresnel) :** $Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}}$ ; $\cos\varphi = \dfrac{R}{Z}$ ; $\tan\varphi = \dfrac{L\omega - \dfrac{1}{C\omega}}{R}$.<br>• **Activité 2 (Résonance) :** $L C \omega_0^{2} = 1 \Rightarrow Z = R$, $I_0 = \dfrac{U}{R}$, $\varphi = 0$.<br>• **Activité 3 (Facteur de qualité & Puissance) :** $Q = \dfrac{N_0}{\Delta N} = \dfrac{L\omega_0}{R}$, $\mathcal{P} = U I \cos\varphi$. | • Calculent $Z$, $I$, $\varphi$ et $\mathcal{P}$.<br>• Déterminent si le circuit est inductif ($\varphi > 0$) ou capacitif ($\varphi < 0$). | **Formules essentielles :**<br>• $U = Z\,I$ · $\cos\varphi = \dfrac{R}{Z}$.<br>• **Résonance :** $N_0 = \dfrac{1}{2\pi\sqrt{L C}}$, $I_0 = \dfrac{U}{R}$.<br>• **Puissance :** $\mathcal{P} = U\,I\cos\varphi = R\,I^{2}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Rappelle le phénomène de **surtension** à la résonance ($U_C = Q\,U$). | • Recopient la construction de Fresnel et les relations de résonance. | **Surtension :**<br>• À la résonance, $U_C = U_L = Q\,U$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un RLC série alimenté par $U = 24\,\text{V}$ à $50\,\text{Hz}$ puis à $N_0$. | • Calculent $Z$, $I$, $\varphi$, $\mathcal{P}$ et $Q$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Impédance $Z$ et déphasage $\varphi$
$$U = Z\,I \qquad Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}} \qquad \cos\varphi = \dfrac{R}{Z} \qquad \tan\varphi = \dfrac{L\omega - \dfrac{1}{C\omega}}{R}$$
- $L\omega > \dfrac{1}{C\omega} \implies \varphi > 0$ (**inductif**, $u$ en avance sur $i$).
- $L\omega < \dfrac{1}{C\omega} \implies \varphi < 0$ (**capacitif**, $u$ en retard sur $i$).

### 2. Résonance d'intensité et puissance moyenne
- **Résonance ($L C \omega_0^{2} = 1$, $N_0 = \dfrac{1}{2\pi\sqrt{LC}}$) :** $Z_{\min} = R$, $I_0 = \dfrac{U}{R}$, $\varphi = 0$.
- **Facteur de qualité :** $Q = \dfrac{N_0}{\Delta N} = \dfrac{L\omega_0}{R} = \dfrac{1}{R}\sqrt{\dfrac{L}{C}}$.
- **Puissance active moyenne :** $\mathcal{P} = U\,I\,\cos\varphi = R\,I^{2}$ ($\cos\varphi$ : facteur de puissance).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Résonance d'intensité
Un circuit $(R = 25\,\Omega, L = 0{,}10\,\text{H}, C = 10\,\mu\text{F})$ est alimenté sous $U = 10\,\text{V}$. Calculer la fréquence de résonance $N_0$ et l'intensité maximale $I_0$.

### Niveau 2 : Facteur de qualité
Calculer le facteur de qualité $Q$ et la bande passante $\Delta N$ du circuit précédent.

### Niveau 3 : Puissance en alternatif
Un moteur monophasé alimenté sous $U = 220\,\text{V}$ absorbe $I = 5{,}0\,\text{A}$ avec un facteur de puissance $\cos\varphi = 0{,}80$. Calculer la puissance moyenne $\mathcal{P}$ reçue.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$N_0 = \dfrac{1}{2\pi\sqrt{0{,}10 \times 10^{-5}}} \approx \mathbf{159{,}2\,\text{Hz}}$ · $I_0 = \dfrac{U}{R} = \dfrac{10}{25} = \mathbf{0{,}40\,\text{A}}$.

#### Niveau 2
$Q = \dfrac{1}{25}\sqrt{\dfrac{0{,}10}{10^{-5}}} = \mathbf{4{,}0}$ · $\Delta N = \dfrac{159{,}2}{4{,}0} \approx \mathbf{39{,}8\,\text{Hz}}$.

#### Niveau 3
$\mathcal{P} = 220 \times 5{,}0 \times 0{,}80 = \mathbf{880\,\text{W}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Circuit RLC série à $50\,\text{Hz}$ et à la résonance — Barème analytique sur 20 points)
Un dipôle série comprend une résistance $R = 40\,\Omega$, une bobine idéale $L = 0{,}20\,\text{H}$ et un condensateur $C = 20\,\mu\text{F}$. On l'alimente sous une tension efficace $U = 24\,\text{V}$ de fréquence $N = 50\,\text{Hz}$ ($\omega = 100\pi \approx 314\,\text{rad/s}$).

**Questions :**
1. Calculer $L\omega$ et $\dfrac{1}{C\omega}$ à $50\,\text{Hz}$. *(4 pts)*
2. Calculer l'impédance $Z$ et l'intensité efficace $I$ du courant. *(4 pts)*
3. Calculer le déphasage $\varphi$ et préciser si le circuit est inductif ou capacitif à $50\,\text{Hz}$. *(4 pts)*
4. Calculer la puissance moyenne $\mathcal{P}$ consommée par le circuit à $50\,\text{Hz}$. *(4 pts)*
5. Quelle fréquence $N_0$ faut-il imposer pour obtenir la résonance d'intensité ? Calculer $I_0$ et $\mathcal{P}_0$ à la résonance. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $L\omega = 0{,}20 \times 314 = \mathbf{62{,}8\,\Omega}$ ; $\dfrac{1}{C\omega} = \dfrac{1}{20 \times 10^{-6} \times 314} \approx \mathbf{159{,}2\,\Omega}$ | **4 pts** |
| **Q2** | $Z = \sqrt{40^{2} + (62{,}8 - 159{,}2)^{2}} \approx \mathbf{104{,}4\,\Omega}$ ; $I = \dfrac{24}{104{,}4} \approx \mathbf{0{,}23\,\text{A}}$ | **4 pts** |
| **Q3** | $\tan\varphi = \dfrac{-96{,}4}{40} = -2{,}41 \Rightarrow \varphi \approx \mathbf{-67{,}5^\circ}$ (**capacitif**, car $L\omega < \dfrac{1}{C}\omega$) | **4 pts** |
| **Q4** | $\mathcal{P} = R I^{2} = 40 \times 0{,}23^{2} \approx \mathbf{2{,}12\,\text{W}}$ | **4 pts** |
| **Q5** | $N_0 = \dfrac{1}{2\pi\sqrt{0{,}20 \times 20 \times 10^{-6}}} \approx \mathbf{79{,}6\,\text{Hz}}$ ; $I_0 = \dfrac{24}{40} = \mathbf{0{,}60\,\text{A}}$ ; $\mathcal{P}_0 = 40 \times 0{,}60^{2} = \mathbf{14{,}4\,\text{W}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (impédance, Fresnel, puissance et résonance RLC)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** À la résonance d'intensité d'un circuit $(R, L, C)$ série, l'impédance $Z$ est égale à :  
A. $0$ · B. $R$ · C. $L\omega$ · D. $1/(C\omega)$  
*Réponse :* **B** — Valeur minimale de $Z$.

**Question 2 :** La condition de résonance d'intensité est :  
A. $L C \omega_0 = 1$ · B. $L C \omega_0^{2} = 1$ · C. $R L \omega_0 = 1$ · D. $L\omega_0 = R$  
*Réponse :* **B** — $L\omega_0 = 1/(C\omega_0)$.

**Question 3 :** À la résonance d'intensité, le facteur de puissance $\cos\varphi$ vaut :  
A. $0$ · B. $0{,}5$ · C. $1$ · D. $-1$  
*Réponse :* **C** — $u$ et $i$ sont en phase ($\varphi = 0$).

**Question 4 :** La puissance moyenne en régime sinusoïdal est :  
A. $U I$ · B. $U I \cos\varphi$ · C. $U I \sin\varphi$ · D. $\dfrac{U}{I}$  
*Réponse :* **B** — Égale à $R I^{2}$.

**Question 5 :** Si $L\omega < \dfrac{1}{C\omega}$, le circuit est :  
A. Inductif · B. Capacitif ($\varphi < 0$) · C. Résistif · D. Ouvert  
*Réponse :* **B** — L'effet du condensateur domine.

**Question 6 :** Que vaut le facteur de qualité $Q$ en fonction de $N_0$ et de la bande passante $\Delta N$ ?  
A. $N_0 \cdot \Delta N$ · B. $N_0 / \Delta N$ · C. $\Delta N / N_0$ · D. $1 / N_0$  
*Réponse :* **B** — Plus $Q$ est élevé, plus la bande est étroite.

**Question 7 :** L'unité légale de l'impédance $Z$ est :  
A. Le volt ($\text{V}$) · B. L'ohm ($\Omega$) · C. Le henry ($\text{H}$) · D. Le watt ($\text{W}$)  
*Réponse :* **B** — Rapport $\dfrac{U}{I}$.

**Question 8 :** À la résonance, la tension efficace aux bornes du condensateur vaut :  
A. $0$ · B. $Q \cdot U$ · C. $\dfrac{U}{Q}$ · D. $\dfrac{U}{2}$  
*Réponse :* **B** — Phénomène de surtension si $Q > 1$.
