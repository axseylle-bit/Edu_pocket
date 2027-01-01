# SÉQUENCE 22 : CIRCUITS OSCILLANTS (LC ET RLC LIBRE)

**Discipline :** Physique-Chimie  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2e Trimestre *(Semaine 19)*  
**Thème :** Électricité — Décharge oscillante dans un circuit $(L, C)$ idéal, équation différentielle, formule de Thomson $T_0 = 2\pi\sqrt{LC}$, échange d'énergie et amortissement  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Établir l'**équation différentielle** d'un circuit oscillant $(L, C)$ idéal : $\ddot{u}_C + \dfrac{1}{L\,C}\,u_C = 0$.
- Calculer la **période propre** **$T_0 = 2\pi\sqrt{L\,C}$** (formule de Thomson) et la fréquence propre $f_0 = \dfrac{1}{T_0}$.
- Décrire le transfert périodique entre **énergie électrique** ($E_e = \dfrac{1}{2}Cu_C^{2}$) et **énergie magnétique** ($E_L = \dfrac{1}{2}Li^{2}$).
- Expliquer les régimes d'**amortissement** dans un circuit $(R, L, C)$ réel.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle l'énergie d'un condensateur ($\dfrac{1}{2}Cu^{2}$) et d'une bobine ($\dfrac{1}{2}Li^{2}$).<br>• Pose la question : *« Que se passe-t-il lorsqu'on décharge un condensateur dans une bobine ? »* | • Prévoient un **échange périodique d'énergie** entre le condensateur et la bobine (**oscillations électriques**). | **Introduction : Circuit oscillant**<br>• Association d'un condensateur $C$ et d'une bobine $L$ produisant un courant oscillant. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Équation diff.) :** $u_C + L\dfrac{di}{dt} = 0$ avec $i = C\dfrac{du_C}{dt}$ $\Rightarrow \ddot{u}_C + \dfrac{1}{LC}u_C = 0$.<br>• **Activité 2 (Thomson) :** $T_0 = 2\pi\sqrt{LC}$, analogie avec le pendule élastique.<br>• **Activité 3 (Énergie & Amortissement) :** Conservation pour $R = 0$ ; dissipation par effet Joule pour $R \neq 0$. | • Établissent l'équation différentielle et trouvent $T_0$.<br>• Calculent $I_{\max}$ à partir de $\dfrac{1}{2}CU_0^{2} = \dfrac{1}{2}LI_{\max}^{2}$. | **Formules essentielles :**<br>• **$\ddot{u}_C + \dfrac{1}{LC}\,u_C = 0$**.<br>• **Thomson :** **$T_0 = 2\pi\sqrt{L\,C}$**.<br>• **Conservation :** $\dfrac{1}{2}Cu_C^{2} + \dfrac{1}{2}Li^{2} = \text{cte}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Distingue les 3 régimes du RLC libre : **pseudo-périodique** ($R$ faible), **critique**, **apériodique** ($R$ élevée). | • Recopient les courbes d'oscillations libres et les formules d'énergie. | **Amortissement :**<br>• Dû à la résistance totale $R$ du circuit (**effet Joule**). |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude complète d'un oscillateur LC puis l'effet d'une résistance série. | • Calculent $T_0$, $E_{\text{tot}}$ et $I_{\max}$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Équation différentielle et période propre (circuit $(L, C)$ idéal)
Lorsqu'un condensateur $C$ chargé sous $U_0$ est relié à une bobine idéale $L$, la loi des mailles donne :
$$u_C + L\,\dfrac{di}{dt} = 0 \quad \text{avec } i = C\,\dfrac{du_C}{dt} \implies \ddot{u}_C + \omega_0^{2}\,u_C = 0 \qquad \left(\omega_0 = \dfrac{1}{\sqrt{L\,C}}\right)$$
- **Solution :** $u_C(t) = U_0\cos(\omega_0 t)$ (pour $u_C(0) = U_0$ et $i(0) = 0$).
- **Période propre (formule de Thomson) :** **$T_0 = \dfrac{2\pi}{\omega_0} = 2\pi\sqrt{L\,C}$**.

### 2. Échange d'énergie et amortissement
- **Si $R = 0$ (idéal) :** $E_{\text{tot}} = \dfrac{1}{2}C\,u_C^{2} + \dfrac{1}{2}L\,i^{2} = \dfrac{1}{2}C\,U_0^{2} = \dfrac{1}{2}L\,I_{\max}^{2} = \text{cte}$.
- **Si $R \neq 0$ (réel) :** l'énergie totale diminue par **effet Joule** : les oscillations sont **amorties** (régime pseudo-périodique si $R$ est faible, apériodique si $R$ est grande).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Période et fréquence
Calculer la période propre $T_0$ et la fréquence propre $f_0$ d'un circuit $(L = 25\,\text{mH}, C = 4{,}0\,\mu\text{F})$.

### Niveau 2 : Détermination de $L$
Pour accorder un circuit sur $f_0 = 1\,000\,\text{Hz}$ avec $C = 1{,}0\,\mu\text{F}$, quelle inductance $L$ faut-il choisir ?

### Niveau 3 : Courant maximal
Un condensateur $C = 10\,\mu\text{F}$ chargé sous $U_0 = 6{,}0\,\text{V}$ se décharge dans une bobine pure $L = 40\,\text{mH}$. Calculer $I_{\max}$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$T_0 = 2\pi\sqrt{25 \times 10^{-3} \times 4{,}0 \times 10^{-6}} = 2\pi\sqrt{10^{-7}} \approx \mathbf{1{,}99 \times 10^{-3}\,\text{s}}$ · $f_0 \approx \mathbf{503\,\text{Hz}}$.

#### Niveau 2
$L = \dfrac{1}{4\pi^{2} f_0^{2} C} = \dfrac{1}{4\pi^{2} \times 10^{6} \times 10^{-6}} \approx \mathbf{2{,}53 \times 10^{-2}\,\text{H}}$ ($25{,}3\,\text{mH}$).

#### Niveau 3
$\dfrac{1}{2} L I_{\max}^{2} = \dfrac{1}{2} C U_0^{2} \Rightarrow I_{\max} = 6{,}0\sqrt{\dfrac{10 \times 10^{-6}}{40 \times 10^{-3}}} = 6{,}0 \times \dfrac{1}{63{,}2} \approx \mathbf{0{,}095\,\text{A}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Oscillateur électrique LC — Barème analytique sur 20 points)
Un condensateur de capacité $C = 1{,}0\,\mu\text{F}$ est chargé sous une tension continue $U_0 = 12\,\text{V}$, puis branché à $t = 0$ aux bornes d'une bobine idéale d'inductance $L = 0{,}10\,\text{H}$.

**Questions :**
1. Établir l'équation différentielle vérifiée par la tension $u_C(t)$. *(5 pts)*
2. Calculer la pulsation propre $\omega_0$ et la période propre $T_0$. *(4 pts)*
3. Écrire l'expression numérique de $u_C(t)$ (avec $u_C(0) = 12\,\text{V}$ et $i(0) = 0$). *(4 pts)*
4. Calculer l'énergie totale $E_{\text{tot}}$ du circuit oscillant et en déduire $I_{\max}$. *(4 pts)*
5. À quel instant $t_1$ (après $t = 0$) l'énergie est-elle entièrement sous forme **magnétique** pour la première fois ? *(3 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $u_C + L\dfrac{di}{dt} = 0$ avec $i = C\dfrac{du_C}{dt} \Rightarrow \mathbf{\ddot{u}_C + \dfrac{1}{LC}\,u_C = 0}$ | **5 pts** |
| **Q2** | $\omega_0 = \dfrac{1}{\sqrt{0{,}10 \times 10^{-6}}} \approx \mathbf{3\,162\,\text{rad/s}}$ ; $T_0 = \dfrac{2\pi}{3\,162} \approx \mathbf{1{,}99 \times 10^{-3}\,\text{s}}$ ($2{,}0\,\text{ms}$) | **4 pts** |
| **Q3** | $u_C(t) = \mathbf{12\cos(3\,162\,t)}$ (en $\text{V}$) | **4 pts** |
| **Q4** | $E_{\text{tot}} = \dfrac{1}{2} C U_0^{2} = \mathbf{7{,}2 \times 10^{-5}\,\text{J}}$ ; $I_{\max} = \sqrt{\dfrac{2 E_{\text{tot}}}{L}} \approx \mathbf{0{,}038\,\text{A}}$ ($38\,\text{mA}$) | **4 pts** |
| **Q5** | Quand $u_C = 0$, soit $t_1 = \dfrac{T_0}{4} \approx \mathbf{5{,}0 \times 10^{-4}\,\text{s}}$ ($0{,}50\,\text{ms}$) | **3 pts** |
| **TOTAL** | **Note sur 20 (circuit oscillant LC et échanges d'énergie)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** L'équation différentielle d'un circuit $(L, C)$ idéal est :  
A. $\ddot{u}_C - \dfrac{1}{LC}u_C = 0$ · B. $\ddot{u}_C + \dfrac{1}{LC}u_C = 0$ · C. $\dot{u}_C + RC u_C = 0$ · D. $u_C = 0$  
*Réponse :* **B** — Oscillateur harmonique électrique.

**Question 2 :** La période propre d'un circuit $(L, C)$ (formule de Thomson) vaut :  
A. $2\pi\sqrt{\dfrac{L}{C}}$ · B. $2\pi\sqrt{L\,C}$ · C. $2\pi L C$ · D. $\sqrt{LC}$  
*Réponse :* **B** — En secondes ($\text{s}$).

**Question 3 :** Si l'on multiplie $L$ par $4$, la période propre $T_0$ :  
A. Double · B. Quadruple · C. Est divisée par $2$ · D. Reste constante  
*Réponse :* **A** — $T_0 \propto \sqrt{L}$.

**Question 4 :** Dans un circuit $(L, C)$ idéal, l'énergie totale $E_e + E_L$ :  
A. Augmente · B. Diminue · C. Se conserve · D. S'annule  
*Réponse :* **C** — Aucune résistance pour dissiper de la chaleur.

**Question 5 :** Lorsque $u_C = 0$ dans un circuit $(L, C)$ idéal, toute l'énergie est sous forme :  
A. Électrique · B. Magnétique ($\dfrac{1}{2} L I_{\max}^{2}$) · C. Thermique · D. Chimique  
*Réponse :* **B** — L'intensité passe par son maximum.

**Question 6 :** Qu'est-ce qui provoque l'amortissement des oscillations dans un circuit $(R, L, C)$ libre ?  
A. Le condensateur · B. L'effet Joule dans la résistance $R$ · C. L'inductance $L$ · D. Les fils parfaits  
*Réponse :* **B** — Dissipation thermique.

**Question 7 :** Si la résistance $R$ d'un circuit $(R, L, C)$ libre est très élevée, le régime devient :  
A. Sinusoïdal · B. Apériodique (plus d'oscillations) · C. Infini · D. Résonant  
*Réponse :* **B** — Retour à zéro sans oscillation.

**Question 8 :** La période propre $T_0$ dépend-elle de la tension initiale $U_0$ ?  
A. Oui · B. Non · C. Seulement si $U_0 > 10\,\text{V}$ · D. Parfois  
*Réponse :* **B** — $T_0$ dépend uniquement de $L$ et $C$.
