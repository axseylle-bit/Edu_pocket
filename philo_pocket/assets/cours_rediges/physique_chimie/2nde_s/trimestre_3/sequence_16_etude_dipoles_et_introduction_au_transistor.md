# SÉQUENCE 16 : ÉTUDE EXPÉRIMENTALE DES DIPÔLES ET INTRODUCTION AU TRANSISTOR

**Discipline :** Physique-Chimie  
**Classe :** Seconde S / STI (2nde S) – Lycée  
**Trimestre :** 3e Trimestre  
**Thème :** Électricité / Électronique — Diode Zener, transistor bipolaire NPN, gain en courant et commutation  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Compléter l'étude expérimentale des dipôles (diode, DEL, diode Zener en régulation de tension).
- Identifier les **3 bornes d'un transistor bipolaire NPN** : **Base (B)**, **Collecteur (C)** et **Émetteur (E)** et son symbole.
- Appliquer les **relations fondamentales du transistor** : $I_E = I_B + I_C$ et $I_C = \beta \times I_B$ (régime linéaire).
- Distinguer les **3 régimes de fonctionnement** (**bloqué**, **linéaire/amplificateur**, **saturé**) et leur rôle en **commutation**.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle le rôle de la photorésistance (LDR) et de la diode (Séquence 10).<br>• Pose la question : *« Comment un très faible courant issu d'un capteur peut-il commander l'allumage d'un moteur ou d'un lampadaire puissant ? »* | • Émettent l'idée d'un composant électronique jouant le rôle d'**amplificateur** ou d'**interrupteur commandé**. | **Introduction : Le transistor**<br>• Inventé en 1947, le **transistor** est la brique de base de toute l'électronique moderne (amplificateurs, ordinateurs, téléphones). |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Diode Zener) :** Montre la stabilisation de tension en inverse à la tension Zener $U_Z$.<br>• **Activité 2 (Transistor NPN) :** Présente les 3 bornes ($B, C, E$), la jonction base-émetteur ($U_{BE} \approx 0{,}6\,\text{V}$ quand passant) et mesure $I_B$, $I_C$, $I_E$.<br>• **Activité 3 (Régimes de fonctionnement) :** Fait varier $I_B$ et observe le passage bloqué → linéaire → saturé. | • Vérifient la loi des nœuds $I_E = I_B + I_C$.<br>• Calculent le gain en courant $\beta = \dfrac{I_C}{I_B}$.<br>• Identifient si le transistor est bloqué, linéaire ou saturé selon $U_{BE}$ et $I_C$. | **Lois du transistor NPN :**<br>• $I_E = I_B + I_C$.<br>• Régime linéaire : $I_C = \beta \times I_B$ ($\beta \approx 50$ à $300$).<br>• Bloqué : $U_{BE} < 0{,}6\,\text{V} \Rightarrow I_B = I_C = 0$.<br>• Saturé : $I_C = I_{C,\text{sat}}$ (interrupteur fermé). |
| **3. Synthèse & Trace écrite** *(25 min)* | • Résume le rôle du transistor en **amplificateur** (régime linéaire) et en **commutation** (bloqué / saturé = interrupteur commandé). | • Recopient le symbole normalisé du transistor NPN et le tableau des 3 régimes. | **Règle pratique :**<br>• On place toujours une résistance $R_B$ sur la base pour limiter $I_B$ et protéger le transistor. |
| **4. Évaluation formative** *(30 min)* | • Propose le calcul de $I_B$, $I_C$ et $U_{CE}$ dans un montage à transistor NPN de gain $\beta = 100$. | • Testent d'abord si le transistor est bloqué, linéaire ou saturé avant de conclure. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Complément sur les dipôles : la diode Zener
Une **diode Zener** se comporte comme une diode classique dans le sens direct, mais dans le **sens inverse**, elle devient passante dès que la tension atteint sa **tension Zener** $U_Z$ (ex. $U_Z = 5{,}1\,\text{V}$).
- Elle est utilisée pour **stabiliser / réguler une tension** dans une alimentation électrique.

### 2. Le transistor bipolaire NPN
Un **transistor bipolaire** est un composant électronique à **3 bornes** :
- la **Base ($B$)** : borne de commande (faible courant $I_B$, souvent en $\mu\text{A}$ ou $\text{mA}$),
- le **Collecteur ($C$)** : borne d'entrée du courant principal $I_C$,
- l'**Émetteur ($E$)** : borne de sortie commune (flèche orientée vers l'extérieur pour un NPN).

#### Loi des nœuds appliquée au transistor
$$I_E = I_B + I_C$$
*(Comme $I_B \ll I_C$, on a souvent $I_E \approx I_C$.)*

### 3. Les trois régimes de fonctionnement (NPN)

| Régime | Condition | Conséquences électriques | Usage principal |
| :--- | :--- | :--- | :--- |
| **Bloqué** | $U_{BE} < 0{,}6\,\text{V}$ | $I_B = 0$, $I_C = 0$, $U_{CE} = U_{\text{alim}}$ | **Interrupteur ouvert** |
| **Linéaire** *(amplificateur)* | $U_{BE} \approx 0{,}6\,\text{V}$ et $I_C < I_{C,\text{sat}}$ | **$I_C = \beta \times I_B$** | **Amplificateur de courant** |
| **Saturé** | $U_{BE} \approx 0{,}6\,\text{V}$ et $\beta I_B \geq I_{C,\text{sat}}$ | $U_{CE} \approx 0\,\text{V}$ et $I_C = I_{C,\text{sat}}$ | **Interrupteur fermé** |

- **$\beta$** est le **gain en courant** du transistor (nombre sans unité, typiquement entre $50$ et $300$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Lois de base du transistor NPN
1. Un transistor NPN en régime linéaire est traversé par $I_B = 0{,}40\,\text{mA}$ et $I_C = 48\,\text{mA}$.
   a. Calculer le gain en courant $\beta$ du transistor.
   b. Calculer l'intensité $I_E$ sortant par l'émetteur.
2. Un transistor de gain $\beta = 150$ reçoit un courant de base $I_B = 200\,\mu\text{A}$ (régime linéaire). Calculer $I_C$ en $\text{mA}$.

### Niveau 2 : Détermination du régime de fonctionnement
Un transistor NPN ($\beta = 100$, $U_{BE} = 0{,}6\,\text{V}$) commande une lampe de résistance négligeable en série avec un résistor $R_C = 100\,\Omega$, sous une alimentation $U = 12\,\text{V}$.
1. Calculer le courant de saturation $I_{C,\text{sat}}$ (lorsque $U_{CE} \approx 0\,\text{V}$).
2. Quel régime obtient-on si :
   a. $U_{BE} = 0{,}2\,\text{V}$ ?
   b. $I_B = 0{,}50\,\text{mA}$ ? Calculer alors $I_C$ et $U_{CE}$.
   c. $I_B = 2{,}0\,\text{mA}$ ? Calculer alors $I_C$ et $U_{CE}$.

### Niveau 3 : Commande automatique d'une alarme
On place une résistance $R_B$ en série avec la base d'un transistor NPN ($U_{BE} = 0{,}6\,\text{V}$, $\beta = 100$) alimentée par un capteur délivrant $U_{\text{cap}} = 5{,}6\,\text{V}$.
1. On souhaite obtenir un courant de base $I_B = 0{,}50\,\text{mA}$. Calculer la résistance $R_B$ nécessaire.
2. En déduire l'intensité $I_C$ du courant qui traverse la sirène si le transistor fonctionne en régime linéaire.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. a. $\beta = \dfrac{I_C}{I_B} = \dfrac{48}{0{,}40} = \mathbf{120}$.  
   b. $I_E = I_B + I_C = 0{,}40 + 48 = \mathbf{48{,}4\,\text{mA}}$.
2. Conversion : $I_B = 200\,\mu\text{A} = 0{,}200\,\text{mA}$.  
   $I_C = \beta \times I_B = 150 \times 0{,}200 = \mathbf{30\,\text{mA}}$.

#### Niveau 2
1. $I_{C,\text{sat}} = \dfrac{U}{R_C} = \dfrac{12}{100} = 0{,}12\,\text{A} = \mathbf{120\,\text{mA}}$.
2. a. $U_{BE} = 0{,}2\,\text{V} < 0{,}6\,\text{V} \Rightarrow$ **régime bloqué** ($I_B = I_C = 0$, $U_{CE} = 12\,\text{V}$).  
   b. $\beta \times I_B = 100 \times 0{,}50 = 50\,\text{mA} < 120\,\text{mA} \Rightarrow$ **régime linéaire**.  
      $I_C = 50\,\text{mA} = 0{,}050\,\text{A}$ ; $U_{CE} = U - R_C I_C = 12 - 100 \times 0{,}050 = \mathbf{7{,}0\,\text{V}}$.  
   c. $\beta \times I_B = 100 \times 2{,}0 = 200\,\text{mA} \geq 120\,\text{mA} \Rightarrow$ **régime saturé**.  
      $I_C = I_{C,\text{sat}} = \mathbf{120\,\text{mA}}$ et $U_{CE} \approx \mathbf{0\,\text{V}}$.

#### Niveau 3
1. $U_{R_B} = U_{\text{cap}} - U_{BE} = 5{,}6 - 0{,}6 = 5{,}0\,\text{V}$.  
   $R_B = \dfrac{U_{R_B}}{I_B} = \dfrac{5{,}0}{0{,}50 \times 10^{-3}} = \mathbf{10\,000\,\Omega}$ ($10\,\text{k}\Omega$).
2. $I_C = \beta \times I_B = 100 \times 0{,}50 = \mathbf{50\,\text{mA}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Commande d'un relais d'éclairage — Barème analytique sur 20 points)
Un transistor NPN ($\beta = 80$, $U_{BE} = 0{,}6\,\text{V}$) commande une bobine de relais de résistance $R_C = 150\,\Omega$ branchée sous $U = 12\,\text{V}$. Le circuit de base est alimenté par une tension de commande $U_e = 4{,}6\,\text{V}$ à travers une résistance $R_B = 4{,}0\,\text{k}\Omega$.

**Questions :**
1. Nommer les trois bornes du transistor NPN et écrire la relation liant $I_B$, $I_C$ et $I_E$. *(3 pts)*
2. Calculer l'intensité $I_B$ du courant de base (en $\text{mA}$). *(4 pts)*
3. Calculer l'intensité de saturation $I_{C,\text{sat}}$ du circuit collecteur. *(4 pts)*
4. En comparant $\beta \times I_B$ et $I_{C,\text{sat}}$, déterminer le **régime de fonctionnement** du transistor et en déduire $I_C$ et $U_{CE}$. *(5 pts)*
5. Quelle est la valeur minimale de $I_B$ permettant tout juste de saturer ce transistor ? En déduire la valeur maximale de $R_B$ correspondante. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | Base ($B$), Collecteur ($C$), Émetteur ($E$) · $I_E = I_B + I_C$ | **3 pts** |
| **Q2** | $I_B = \dfrac{U_e - U_{BE}}{R_B} = \dfrac{4{,}6 - 0{,}6}{4\,000} = 1{,}0 \times 10^{-3}\,\text{A} = \mathbf{1{,}0\,\text{mA}}$ | **4 pts** |
| **Q3** | $I_{C,\text{sat}} = \dfrac{U}{R_C} = \dfrac{12}{150} = 0{,}080\,\text{A} = \mathbf{80\,\text{mA}}$ | **4 pts** |
| **Q4** | $\beta \times I_B = 80 \times 1{,}0 = 80\,\text{mA} = I_{C,\text{sat}}$ ⇒ **régime saturé** (limite saturation) : $I_C = 80\,\text{mA}$, $U_{CE} \approx 0\,\text{V}$ | **5 pts** |
| **Q5** | $I_{B,\min} = \dfrac{I_{C,\text{sat}}}{\beta} = \dfrac{80}{80} = 1{,}0\,\text{mA}$ ; $R_{B,\max} = \dfrac{4{,}0}{1{,}0 \times 10^{-3}} = \mathbf{4\,000\,\Omega}$ ($4{,}0\,\text{k}\Omega$) | **4 pts** |
| **TOTAL** | **Note sur 20 (rigoureuse distinction des régimes et unités)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelles sont les trois bornes d'un transistor bipolaire ?  
A. Anode, Cathode, Grille · B. Base, Collecteur, Émetteur · C. Phase, Neutre, Terre · D. Plus, Moins, Masse  
*Réponse :* **B** — Notées $B$, $C$ et $E$.

**Question 2 :** Quelle relation vérifient toujours les trois courants d'un transistor ?  
A. $I_B = I_C + I_E$ · B. $I_C = I_B + I_E$ · C. $I_E = I_B + I_C$ · D. $I_B = I_C = I_E$  
*Réponse :* **C** — Loi des nœuds appliquée au transistor.

**Question 3 :** En régime linéaire, un transistor NPN vérifie :  
A. $I_C = \beta \times I_B$ · B. $I_B = \beta \times I_C$ · C. $I_C = 0$ · D. $U_{CE} = U_{\text{alim}}$  
*Réponse :* **A** — $\beta$ est le gain en courant.

**Question 4 :** Lorsque $U_{BE} < 0{,}6\,\text{V}$, le transistor NPN est :  
A. Saturé · B. Bloqué · C. Linéaire · D. Détruit  
*Réponse :* **B** — Il se comporte comme un interrupteur ouvert.

**Question 5 :** Un transistor saturé se comporte entre $C$ et $E$ comme un :  
A. Interrupteur ouvert · B. Interrupteur fermé ($U_{CE} \approx 0$) · C. Générateur · D. Isolant  
*Réponse :* **B** — C'est le fonctionnement en commutation.

**Question 6 :** Si $I_B = 0{,}2\,\text{mA}$ et $\beta = 100$ (régime linéaire), que vaut $I_C$ ?  
A. $2\,\text{mA}$ · B. $20\,\text{mA}$ · C. $50\,\text{mA}$ · D. $500\,\text{mA}$  
*Réponse :* **B** — $I_C = 100 \times 0{,}2 = 20\,\text{mA}$.

**Question 7 :** Quel est le rôle principal d'une diode Zener polarisée en inverse ?  
A. Produire du courant · B. Stabiliser une tension · C. Mesurer une température · D. Émettre de la lumière  
*Réponse :* **B** — Elle maintient une tension quasi constante égale à $U_Z$.

**Question 8 :** Pourquoi place-t-on une résistance $R_B$ en série avec la base du transistor ?  
A. Pour limiter $I_B$ et protéger la jonction $B$-$E$ · B. Pour annuler $\beta$ · C. Pour doubler $U_{BE}$ · D. Pour court-circuiter la pile  
*Réponse :* **A** — Un courant de base excessif détruirait le transistor.
