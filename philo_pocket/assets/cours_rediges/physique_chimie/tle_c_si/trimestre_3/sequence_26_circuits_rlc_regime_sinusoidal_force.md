# SÉQUENCE 26 : CIRCUITS RLC SÉRIE EN RÉGIME SINUSOÏDAL FORCÉ

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 3e Trimestre *(Semaine 25)*  
**Thème :** Électricité — Grandeurs efficaces, impédance $Z$, déphasage $\varphi$, résonance d'intensité ($L C \omega_0^{2} = 1$), facteur de qualité $Q$ et puissance moyenne ($\mathcal{P} = U I \cos\varphi$)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Utiliser la **construction de Fresnel** pour établir l'**impédance $Z$** et le **déphasage $\varphi$** d'un dipôle $(R, L, C)$ série.
- Calculer $Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}}$ et $\tan\varphi = \dfrac{L\omega - \dfrac{1}{C\omega}}{R}$.
- Caractériser la **résonance d'intensité** ($L C \omega_0^{2} = 1$, $Z = R$, $\varphi = 0$), la **bande passante** et le **facteur de qualité $Q$**.
- Calculer la **puissance moyenne** en alternatif : **$\mathcal{P} = U\,I\cos\varphi = R\,I^{2}$** ($\cos\varphi$ : facteur de puissance).

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les grandeurs sinusoïdales ($u = U\sqrt{2}\cos(\omega t)$) et les oscillations libres (Séquence 23).<br>• Pose la question : *« Comment un poste radio sélectionne-t-il une seule station parmi des dizaines d'ondes ? »* | • Relient la sélection d'une fréquence précise au phénomène de **résonance d'intensité**. | **Introduction : Régime forcé**<br>• Un GBF impose sa pulsation $\omega = 2\pi N$ au circuit $(R, L, C)$ série. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Fresnel & Impédance) :** Trace les vecteurs de Fresnel ($R I$, $L\omega I$ à $+90^\circ$, $\dfrac{I}{C\omega}$ à $-90^\circ$) $\Rightarrow Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}}$.<br>• **Activité 2 (Résonance) :** Montre $I = \dfrac{U}{Z}$ max quand $L\omega_0 = \dfrac{1}{C\omega_0}$.<br>• **Activité 3 (Puissance) :** Établit $\mathcal{P} = U I \cos\varphi = R I^{2}$. | • Calculent $Z$, $I$, $\varphi$ et identifient le caractère **inductif** ($\varphi > 0$) ou **capacitif** ($\varphi < 0$).<br>• Calculent $N_0$, $\Delta N$ et $Q$. | **Formules essentielles :**<br>• $U = Z\,I$ avec $Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}}$.<br>• **Résonance :** $L C \omega_0^{2} = 1$, $Z_{\min} = R$, $\varphi = 0$.<br>• **Puissance :** $\mathcal{P} = U\,I\cos\varphi$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Insiste sur le **facteur de qualité $Q = \dfrac{L\omega_0}{R} = \dfrac{N_0}{\Delta N}$** et le danger de la **surtension** à la résonance ($U_C = Q\,U$). | • Recopient le diagramme de Fresnel et les relations de résonance. | **Facteur de qualité :**<br>• $Q = \dfrac{1}{R}\sqrt{\dfrac{L}{C}} = \dfrac{N_0}{\Delta N}$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude complète d'un RLC série alimenté par $U = 12\,\text{V}$ à $N = 50\,\text{Hz}$ puis à $N_0$. | • Calculent $Z$, $I$, $\varphi$, $\mathcal{P}$ et $N_0$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Loi d'Ohm généralisée, impédance $Z$ et déphasage $\varphi$
Pour un circuit $(R, L, C)$ série alimenté par $u(t) = U\sqrt{2}\cos(\omega t + \varphi)$ et parcouru par $i(t) = I\sqrt{2}\cos(\omega t)$ (avec $\omega = 2\pi N$) :
$$U = Z\,I \qquad \text{avec} \qquad Z = \sqrt{R^{2} + \left(L\omega - \dfrac{1}{C\omega}\right)^{2}} \quad (\text{en } \Omega)$$
$$\cos\varphi = \dfrac{R}{Z} \qquad \text{et} \qquad \tan\varphi = \dfrac{L\omega - \dfrac{1}{C\omega}}{R}$$
- Si $L\omega > \dfrac{1}{C\omega}$ : **$\varphi > 0$**, $u$ est en **avance** sur $i$ (circuit **inductif**).
- Si $L\omega < \dfrac{1}{C\omega}$ : **$\varphi < 0$**, $u$ est en **retard** sur $i$ (circuit **capacitif**).

### 2. Résonance d'intensité et facteur de qualité $Q$
- Elle a lieu lorsque $L\omega_0 = \dfrac{1}{C\omega_0}$, soit **$L C \omega_0^{2} = 1$** ($N_0 = \dfrac{1}{2\pi\sqrt{L C}}$) :
  - $Z$ est minimale (**$Z_{\min} = R$**) et l'intensité $I$ est maximale (**$I_0 = \dfrac{U}{R}$**) ;
  - $u(t)$ et $i(t)$ sont **en phase** ($\varphi = 0$, $\cos\varphi = 1$).
- **Bande passante $\Delta N$** (pour $I \geq \dfrac{I_0}{\sqrt{2}}$) et **facteur de qualité $Q$** :
$$Q = \dfrac{N_0}{\Delta N} = \dfrac{L\omega_0}{R} = \dfrac{1}{R}\sqrt{\dfrac{L}{C}} \qquad \text{et} \qquad \Delta N = \dfrac{R}{2\pi L}$$
  *(À la résonance, $U_C = U_L = Q\,U$ : si $Q > 1$, il y a **surtension**.)*

### 3. Puissance électrique moyenne
$$\mathcal{P} = U\,I\,\cos\varphi = R\,I^{2} \qquad (\text{en watts, W})$$

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Impédance et courant
Un dipôle $(R = 30\,\Omega, L = 0{,}20\,\text{H}, C = 25\,\mu\text{F})$ est soumis à $U = 12\,\text{V}$ de pulsation $\omega = 200\,\text{rad/s}$.
1. Calculer $L\omega$ et $\dfrac{1}{C\omega}$.
2. Calculer l'impédance $Z$ et l'intensité efficace $I$.

### Niveau 2 : Déphasage et puissance
Pour le circuit précédent, calculer $\cos\varphi$, $\varphi$ et la puissance moyenne $\mathcal{P}$ consommée.

### Niveau 3 : Résonance d'intensité
À quelle fréquence $N_0$ ce circuit entre-t-il en résonance d'intensité ? Que vaut alors $I_0$ ?

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $L\omega = 0{,}20 \times 200 = 40\,\Omega$ · $\dfrac{1}{C\omega} = \dfrac{1}{25 \times 10^{-6} \times 200} = 200\,\Omega$.
2. $Z = \sqrt{30^{2} + (40 - 200)^{2}} = \sqrt{900 + 25\,600} \approx \mathbf{162{,}8\,\Omega}$ · $I = \dfrac{12}{162{,}8} \approx \mathbf{0{,}0737\,\text{A}}$.

#### Niveau 2
$\cos\varphi = \dfrac{30}{162{,}8} \approx 0{,}184$ ; comme $L\omega < \dfrac{1}{C\omega}$, $\varphi \approx \mathbf{-79{,}4^\circ}$ (**capacitif**) · $\mathcal{P} = R I^{2} \approx \mathbf{0{,}163\,\text{W}}$.

#### Niveau 3
$N_0 = \dfrac{1}{2\pi\sqrt{0{,}20 \times 25 \times 10^{-6}}} \approx \mathbf{71{,}2\,\text{Hz}}$ · $I_0 = \dfrac{U}{R} = \dfrac{12}{30} = \mathbf{0{,}40\,\text{A}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Étude complète d'un circuit RLC série — Barème analytique sur 20 points)
Un circuit série comprend un résistor $R = 20\,\Omega$, une bobine idéale $L = 0{,}10\,\text{H}$ et un condensateur $C = 10\,\mu\text{F}$. Il est alimenté par un GBF délivrant une tension efficace constante $U = 10\,\text{V}$ de fréquence réglable $N$.

**Questions :**
1. Calculer la fréquence de résonance $N_0$ et l'intensité efficace maximale $I_0$ correspondante. *(4 pts)*
2. Calculer le facteur de qualité $Q$ et la largeur de la bande passante $\Delta N$. *(4 pts)*
3. Calculer la tension efficace $U_C$ aux bornes du condensateur à la résonance et commenter. *(4 pts)*
4. On règle la fréquence à $N = 100\,\text{Hz}$ ($\omega = 200\pi\,\text{rad/s}$). Calculer $Z$ et l'intensité $I$. *(4 pts)*
5. Calculer le déphasage $\varphi$ à $100\,\text{Hz}$ et la puissance moyenne $\mathcal{P}$ absorbée. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $N_0 = \dfrac{1}{2\pi\sqrt{0{,}10 \times 10^{-5}}} = \dfrac{1\,000}{2\pi} \approx \mathbf{159{,}2\,\text{Hz}}$ ; $I_0 = \dfrac{10}{20} = \mathbf{0{,}50\,\text{A}}$ | **4 pts** |
| **Q2** | $Q = \dfrac{1}{20}\sqrt{\dfrac{0{,}10}{10^{-5}}} = \mathbf{5{,}0}$ ; $\Delta N = \dfrac{N_0}{Q} \approx \mathbf{31{,}8\,\text{Hz}}$ | **4 pts** |
| **Q3** | $U_C = Q\,U = 5{,}0 \times 10 = \mathbf{50\,\text{V}} > U$ (**phénomène de surtension**) | **4 pts** |
| **Q4** | $L\omega \approx 62{,}8\,\Omega$, $\dfrac{1}{C\omega} \approx 159{,}2\,\Omega \Rightarrow Z = \sqrt{20^{2} + (62{,}8 - 159{,}2)^{2}} \approx \mathbf{98{,}4\,\Omega}$ ; $I \approx \mathbf{0{,}102\,\text{A}}$ | **4 pts** |
| **Q5** | $\tan\varphi = \dfrac{-96{,}4}{20} = -4{,}82 \Rightarrow \varphi \approx \mathbf{-78{,}3^\circ}$ ($\mathbf{-1{,}37\,\text{rad}}$) ; $\mathcal{P} = R I^{2} \approx \mathbf{0{,}21\,\text{W}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (impédance, résonance, surtension et puissance RLC)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** À la résonance d'intensité d'un circuit $(R, L, C)$ série, l'impédance $Z$ vaut :  
A. $0$ · B. $R$ (minimale) · C. $L\omega$ · D. $\infty$  
*Réponse :* **B** — L'intensité est donc maximale.

**Question 2 :** Quelle relation est vérifiée à la résonance d'intensité ?  
A. $L C \omega_0 = 1$ · B. $L C \omega_0^{2} = 1$ · C. $L \omega_0^{2} = C$ · D. $R C \omega_0 = 1$  
*Réponse :* **B** — Formule de Thomson.

**Question 3 :** À la résonance d'intensité, le déphasage $\varphi$ entre $u(t)$ et $i(t)$ vaut :  
A. $+\dfrac{\pi}{2}$ · B. $-\dfrac{\pi}{2}$ · C. $0$ (en phase) · D. $\pi$  
*Réponse :* **C** — $\cos\varphi = 1$.

**Question 4 :** L'expression de la puissance électrique moyenne en régime sinusoïdal est :  
A. $U\,I$ · B. $U\,I\cos\varphi$ · C. $U\,I\sin\varphi$ · D. $U^{2}/Z$  
*Réponse :* **B** — Seule la résistance dissipe de la puissance active.

**Question 5 :** Comment appelle-t-on le terme $\cos\varphi$ ?  
A. L'impédance · B. Le facteur de puissance · C. Le facteur de qualité · D. La réactance  
*Réponse :* **B** — Compris entre $0$ et $1$.

**Question 6 :** Que vaut la tension $U_C$ aux bornes du condensateur à la résonance ?  
A. $\dfrac{U}{Q}$ · B. $Q\,U$ · C. $0$ · D. $U$  
*Réponse :* **B** — Peut dépasser $U$ (surtension).

**Question 7 :** Si $L\omega > \dfrac{1}{C\omega}$, le circuit est :  
A. Résistif · B. Inductif ($\varphi > 0$) · C. Capacitif ($\varphi < 0$) · D. À la résonance  
*Réponse :* **B** — $u$ est en avance sur $i$.

**Question 8 :** La bande passante $\Delta N$ est liée au facteur de qualité $Q$ par :  
A. $Q = N_0 \cdot \Delta N$ · B. $Q = N_0 / \Delta N$ · C. $Q = \Delta N / N_0$ · D. $Q = N_0 + \Delta N$  
*Réponse :* **B** — Plus $Q$ est grand, plus la résonance est aiguë (sélective).
