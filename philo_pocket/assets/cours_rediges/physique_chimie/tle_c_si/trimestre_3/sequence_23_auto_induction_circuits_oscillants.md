# SÉQUENCE 23 : AUTO-INDUCTION ET CIRCUITS OSCILLANTS (LC / RLC LIBRE)

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 3e Trimestre *(Semaine 20)*  
**Thème :** Électromagnétisme — Inductance $L$, f.é.m. auto-induite ($e = -L\dfrac{di}{dt}$), énergie magnétique ($\dfrac{1}{2}L i^{2}$), circuit $(L, C)$ et oscillations amorties  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Définir l'**auto-induction**, le coefficient d'inductance **$L$** (en henrys, $\text{H}$) et la f.é.m. auto-induite **$e = -L\,\dfrac{di}{dt}$**.
- Exprimer la tension aux bornes d'une bobine réelle $(L, r)$ : **$u_L = L\,\dfrac{di}{dt} + r\,i$** et son énergie magnétique **$E_L = \dfrac{1}{2}\,L\,i^{2}$**.
- Établir l'équation différentielle du **circuit oscillant $(L, C)$ idéal** : **$\ddot{u}_C + \dfrac{1}{L\,C}\,u_C = 0$** et sa période propre **$T_0 = 2\pi\sqrt{L\,C}$** (formule de Thomson).
- Expliquer l'**amortissement** des oscillations dans un circuit $(R, L, C)$ libre.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la loi de Faraday $e = -\dfrac{d\Phi}{dt}$.<br>• Pose la question : *« Pourquoi l'ouverture d'un circuit contenant une grosse bobine produit-elle une étincelle à l'interrupteur ? »* | • Comprennent qu'une variation brutale de $i$ ($\dfrac{di}{dt}$ grand) engendre une forte tension auto-induite $e = -L\dfrac{di}{dt}$. | **Introduction : Auto-induction**<br>• Une bobine s'oppose à toute **variation rapide** du courant $i$ qui la traverse (continuité de $i$). |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Bobine réelle) :** $\Phi_p = L\,i \Rightarrow e = -L\dfrac{di}{dt}$ et $u_L = L\dfrac{di}{dt} + r\,i$, $E_L = \dfrac{1}{2}L i^{2}$.<br>• **Activité 2 (Circuit LC idéal) :** Loi des mailles $u_C + u_L = 0$ avec $i = C\dfrac{du_C}{dt}$ $\Rightarrow \ddot{u}_C + \omega_0^{2} u_C = 0$.<br>• **Activité 3 (Formule de Thomson) :** $T_0 = 2\pi\sqrt{LC}$ et échange d'énergie $E_e \leftrightarrow E_L$. | • Établissent l'équation différentielle en $u_C(t)$ ou $q(t)$.<br>• Calculent $T_0$, $f_0$, $U_{Cm}$ et $I_{\max}$. | **Formules essentielles :**<br>• $u_L = L\dfrac{di}{dt} + r\,i$ · $E_L = \dfrac{1}{2}\,L\,i^{2}$.<br>• **Circuit $(L, C)$ :** $\ddot{u}_C + \dfrac{1}{LC}\,u_C = 0$.<br>• **Thomson :** $T_0 = 2\pi\sqrt{L\,C}$.<br>• **Conservation ($R=0$) :** $\dfrac{1}{2}C u_C^{2} + \dfrac{1}{2}L i^{2} = \text{cte}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Fait le parallèle entre **oscillateur mécanique $(m, k)$** et **oscillateur électrique $(L, C)$** ($L \leftrightarrow m$, $\dfrac{1}{C} \leftrightarrow k$, $q \leftrightarrow x$, $i \leftrightarrow v$). | • Recopient le tableau d'analogie électro-mécanique et les régimes d'amortissement (pseudo-périodique, critique, apériodique). | **Amortissement ($R \neq 0$) :**<br>• L'énergie totale décroît par **effet Joule** ($\mathcal{P}_J = R_{\text{tot}} i^{2}$). |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude complète d'un condensateur chargé ($U_0$) déchargé dans une bobine pure $L$. | • Calculent $T_0$, $E_{\text{tot}}$ et $I_{\max}$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Phénomène d'auto-induction et bobine $(L, r)$
- Le flux propre d'une bobine parcourue par un courant $i$ vaut $\Phi_p = L\,i$ ($L$ : **inductance** en **henrys, $\text{H}$**).
- La force électromotrice auto-induite s'écrit **$e = -L\,\dfrac{di}{dt}$**.
- En convention récepteur, la tension aux bornes d'une bobine réelle $(L, r)$ vaut :
$$u_L = L\,\dfrac{di}{dt} + r\,i \qquad \text{et} \qquad E_L = \dfrac{1}{2}\,L\,i^{2} \quad (\text{en J})$$

### 2. Circuit oscillant idéal $(L, C)$ : oscillations libres non amorties
En associant un condensateur $C$ chargé (tension $U_0$) à une bobine pure ($r = 0$) :
$$u_C + u_L = 0 \quad \text{avec } i = -\dfrac{dq}{dt} = -C\,\dfrac{du_C}{dt} \quad \text{(ou } u_C = L\,\dfrac{di}{dt}\text{)} \implies \ddot{u}_C + \dfrac{1}{L\,C}\,u_C = 0$$
- **Solution :** $u_C(t) = U_0\cos(\omega_0 t + \varphi)$ avec **$\omega_0 = \dfrac{1}{\sqrt{L\,C}}$** et **période propre de Thomson** :
$$T_0 = 2\pi\sqrt{L\,C}$$
- **Conservation de l'énergie totale :** $E_{\text{tot}} = \dfrac{1}{2}C\,u_C^{2} + \dfrac{1}{2}L\,i^{2} = \dfrac{1}{2}C\,U_0^{2} = \dfrac{1}{2}L\,I_{\max}^{2}$.

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Bobine et énergie magnétique
Une bobine ($L = 0{,}40\,\text{H}$, $r = 5{,}0\,\Omega$) est traversée par un courant passant linéairement de $0$ à $2{,}0\,\text{A}$ en $0{,}10\,\text{s}$.
1. Calculer la f.é.m. auto-induite $e$ pendant cette phase.
2. Calculer l'énergie magnétique $E_L$ stockée à $i = 2{,}0\,\text{A}$.

### Niveau 2 : Période propre de Thomson
Un circuit $(L, C)$ comprend $L = 10\,\text{mH}$ et $C = 1{,}0\,\mu\text{F}$. Calculer $T_0$ et la fréquence propre $f_0$.

### Niveau 3 : Courant maximal d'un circuit oscillant
On charge un condensateur $C = 2{,}0\,\mu\text{F}$ sous $U_0 = 12\,\text{V}$, puis on le relie à une bobine pure $L = 50\,\text{mH}$. Calculer $I_{\max}$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $e = -L\dfrac{\Delta i}{\Delta t} = -0{,}40 \times \dfrac{2{,}0}{0{,}10} = \mathbf{-8{,}0\,\text{V}}$.
2. $E_L = \dfrac{1}{2} \times 0{,}40 \times 2{,}0^{2} = \mathbf{0{,}80\,\text{J}}$.

#### Niveau 2
$T_0 = 2\pi\sqrt{10 \times 10^{-3} \times 1{,}0 \times 10^{-6}} = 2\pi \times 10^{-4} \approx \mathbf{6{,}28 \times 10^{-4}\,\text{s}}$ · $f_0 \approx \mathbf{1\,592\,\text{Hz}}$.

#### Niveau 3
Conservation de l'énergie : $\dfrac{1}{2} L I_{\max}^{2} = \dfrac{1}{2} C U_0^{2} \Rightarrow I_{\max} = U_0\sqrt{\dfrac{C}{L}} = 12\sqrt{\dfrac{2{,}0 \times 10^{-6}}{50 \times 10^{-3}}} = 12 \times 6{,}32 \times 10^{-3} \approx \mathbf{0{,}076\,\text{A}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Circuit oscillant LC et amortissement — Barème analytique sur 20 points)
Un condensateur de capacité $C = 4{,}0\,\mu\text{F}$ est chargé sous une tension continue $U_0 = 10\,\text{V}$, puis déchargé à $t = 0$ dans une bobine idéale d'inductance $L = 10\,\text{mH}$ ($r = 0$).

**Questions :**
1. Établir l'équation différentielle vérifiée par la tension $u_C(t)$ aux bornes du condensateur. *(5 pts)*
2. Calculer la pulsation propre $\omega_0$ et la période propre $T_0$ des oscillations. *(4 pts)*
3. Écrire l'expression numérique de $u_C(t)$ et de $i(t) = -C\dfrac{du_C}{dt}$ (pour $u_C(0) = U_0$ et $i(0) = 0$). *(4 pts)*
4. Calculer l'énergie totale $E_{\text{tot}}$ du circuit et en déduire l'intensité maximale $I_{\max}$. *(4 pts)*
5. On remplace la bobine idéale par une bobine réelle de résistance $r = 10\,\Omega$ : décrire l'allure de $u_C(t)$ et expliquer la perte d'énergie. *(3 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $u_C + L\dfrac{di}{dt} = 0$ avec $i = C\dfrac{du_C}{dt}$ (convention adaptée) $\Rightarrow \mathbf{\ddot{u}_C + \dfrac{1}{LC}u_C = 0}$ | **5 pts** |
| **Q2** | $\omega_0 = \dfrac{1}{\sqrt{10^{-2} \times 4 \times 10^{-6}}} = \mathbf{5\,000\,\text{rad/s}}$ ; $T_0 = \dfrac{2\pi}{5\,000} \approx \mathbf{1{,}26 \times 10^{-3}\,\text{s}}$ | **4 pts** |
| **Q3** | $u_C(t) = \mathbf{10\cos(5\,000\,t)}$ ($\text{V}$) ; $i(t) = \mathbf{0{,}20\sin(5\,000\,t)}$ ($\text{A}$) | **4 pts** |
| **Q4** | $E_{\text{tot}} = \dfrac{1}{2} C U_0^{2} = \mathbf{2{,}0 \times 10^{-4}\,\text{J}}$ ; $I_{\max} = \mathbf{0{,}20\,\text{A}}$ | **4 pts** |
| **Q5** | Oscillations **pseudo-périodiques amorties** ; l'énergie est dissipée par **effet Joule** dans $r$ | **3 pts** |
| **TOTAL** | **Note sur 20 (auto-induction, équation différentielle LC et énergie)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est l'unité légale de l'inductance $L$ d'une bobine ?  
A. Le weber ($\text{Wb}$) · B. Le henry ($\text{H}$) · C. Le farad ($\text{F}$) · D. Le tesla ($\text{T}$)  
*Réponse :* **B** — Symbole $\text{H}$.

**Question 2 :** L'expression de la f.é.m. auto-induite aux bornes d'une bobine est :  
A. $-L\,i$ · B. $-L\,\dfrac{di}{dt}$ · C. $L\,i^{2}$ · D. $-L\,\int i\,dt$  
*Réponse :* **B** — Nulle en courant continu permanent.

**Question 3 :** Quelle est l'énergie magnétique emmagasinée dans une bobine d'inductance $L$ ?  
A. $\dfrac{1}{2} L i$ · B. $\dfrac{1}{2} L i^{2}$ · C. $L i^{2}$ · D. $\dfrac{1}{2} L^{2} i$  
*Réponse :* **B** — En joules ($\text{J}$).

**Question 4 :** La période propre d'un circuit oscillant idéal $(L, C)$ (formule de Thomson) vaut :  
A. $2\pi\sqrt{\dfrac{L}{C}}$ · B. $2\pi\sqrt{L\,C}$ · C. $2\pi L C$ · D. $\dfrac{1}{2\pi\sqrt{LC}}$  
*Réponse :* **B** — Formule fondamentale.

**Question 5 :** Si l'on multiplie par $4$ la capacité $C$ d'un circuit $(L, C)$, sa période propre $T_0$ :  
A. Double · B. Quadruple · C. Est divisée par $2$ · D. Reste constante  
*Réponse :* **A** — Car $T_0 \propto \sqrt{C}$.

**Question 6 :** Dans un circuit $(L, C)$ idéal, lorsque $u_C$ est maximale, l'intensité $i$ vaut :  
A. $I_{\max}$ · B. $0$ · C. $I_{\max}/2$ · D. $-I_{\max}$  
*Réponse :* **B** — Toute l'énergie est sous forme électrique.

**Question 7 :** Quelle est la cause de l'amortissement des oscillations dans un circuit $(R, L, C)$ libre ?  
A. La capacité $C$ · B. L'effet Joule dans la résistance $R$ · C. L'inductance $L$ · D. Le générateur  
*Réponse :* **B** — Dissipation thermique.

**Question 8 :** Au cours du temps, l'intensité $i$ traversant une bobine est toujours une fonction :  
A. Discontinue · B. Continue · C. Constante · D. Nulle  
*Réponse :* **B** — La bobine s'oppose aux discontinuités de courant.
