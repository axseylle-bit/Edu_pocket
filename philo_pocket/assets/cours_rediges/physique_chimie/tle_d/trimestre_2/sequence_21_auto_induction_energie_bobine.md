# SÉQUENCE 21 : AUTO-INDUCTION ET ÉNERGIE D'UNE BOBINE

**Discipline :** Physique-Chimie  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2e Trimestre *(Semaine 19)*  
**Thème :** Électromagnétisme — Phénomène d'auto-induction, inductance $L$, f.é.m. auto-induite ($e = -L\dfrac{di}{dt}$), tension $u_L = L\dfrac{di}{dt} + r i$ et énergie magnétique ($\dfrac{1}{2}L i^{2}$)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Définir le **phénomène d'auto-induction** et l'**inductance propre $L$** d'une bobine (en **henrys, $\text{H}$**).
- Calculer la **f.é.m. auto-induite** **$e = -L\,\dfrac{di}{dt}$** et la tension aux bornes d'une bobine réelle : **$u_L = L\,\dfrac{di}{dt} + r\,i$**.
- Calculer l'**énergie magnétique emmagasinée** dans une bobine : **$E_L = \dfrac{1}{2}\,L\,i^{2}$**.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Observe à l'oscilloscope l'allumage retardé d'une lampe en série avec une bobine.<br>• Pose la question : *« Pourquoi le courant ne s'établit-il pas instantanément dans une bobine ? »* | • Comprennent que la bobine **s'oppose aux variations brusques du courant $i$**. | **Introduction : Auto-induction**<br>• La variation de $i(t)$ crée une variation de flux propre $\Phi_p = L\,i$ qui induit une f.é.m. $e = -L\dfrac{di}{dt}$. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (F.é.m. auto-induite) :** $e = -L\dfrac{di}{dt}$ ; $u_L = L\dfrac{di}{dt} + r\,i$.<br>• **Activité 2 (Régime permanent) :** En courant continu constant ($\dfrac{di}{dt} = 0$), $u_L = r\,i$ (simple résistance).<br>• **Activité 3 (Énergie magnétique) :** Établit $E_L = \dfrac{1}{2}L\,i^{2}$. | • Calculent $e$ et $u_L$ pour une rampe de courant $i(t)$.<br>• Calculent l'énergie stockée $E_L$ (ex. bobine d'IRM ou allumage). | **Formules essentielles :**<br>• $e = -L\,\dfrac{di}{dt}$ ($L$ en **$\text{H}$**).<br>• $u_L = L\,\dfrac{di}{dt} + r\,i$.<br>• **$E_L = \dfrac{1}{2}\,L\,i^{2}$** ($\text{J}$). |
| **3. Synthèse & Trace écrite** *(25 min)* | • Souligne la **continuité du courant $i(t)$** dans une bobine (et le rôle de la diode de roue libre à l'ouverture). | • Recopient le schéma conventionnel $(L, r)$ et les formules. | **Régime continu constant :**<br>• $\dfrac{di}{dt} = 0 \implies e = 0$ et $u_L = r\,i$. |
| **4. Évaluation formative** *(30 min)* | • Propose l'étude d'un signal triangulaire $i(t)$ traversant une bobine réelle $(L, r)$. | • Calculent $u_L(t)$ sur chaque phase et $E_{L,\max}$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Auto-induction et tension aux bornes d'une bobine $(L, r)$
- Lorsqu'un courant variable $i(t)$ traverse une bobine d'inductance **$L$** (en **henrys, $\text{H}$**), elle est le siège d'une **f.é.m. auto-induite** :
$$e = -L\,\dfrac{di}{dt}$$
- En convention récepteur, pour une bobine réelle de résistance interne $r$ :
$$u_L = L\,\dfrac{di}{dt} + r\,i$$
  - En **courant continu constant** ($\dfrac{di}{dt} = 0$) : $u_L = r\,i$ (et $u_L = 0$ si bobine idéale $r = 0$).

### 2. Énergie magnétique d'une bobine
Une bobine d'inductance $L$ traversée par un courant $i$ stocke une énergie magnétique :
$$E_L = \dfrac{1}{2}\,L\,i^{2} \qquad (\text{en joules, J})$$

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : F.é.m. auto-induite
Le courant dans une bobine idéale ($L = 0{,}25\,\text{H}$) passe de $0$ à $4{,}0\,\text{A}$ en $50\,\text{ms}$. Calculer la f.é.m. auto-induite $e$ et la tension $u_L$.

### Niveau 2 : Bobine réelle
Une bobine ($L = 0{,}50\,\text{H}$, $r = 10\,\Omega$) est traversée par un courant croissant selon $i(t) = 4t$ (en $\text{A}$). Calculer $u_L$ à $t = 0{,}50\,\text{s}$.

### Niveau 3 : Énergie magnétique
Calculer l'énergie stockée dans une bobine d'inductance $L = 0{,}80\,\text{H}$ parcourue par $I = 2{,}5\,\text{A}$.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$e = -0{,}25 \times \dfrac{4{,}0}{0{,}050} = \mathbf{-20\,\text{V}}$ · $u_L = -e = \mathbf{+20\,\text{V}}$.

#### Niveau 2
$\dfrac{di}{dt} = 4\,\text{A/s}$ ; à $t = 0{,}50\,\text{s}$, $i = 2{,}0\,\text{A} \Rightarrow u_L = 0{,}50(4) + 10(2{,}0) = 2{,}0 + 20 = \mathbf{22\,\text{V}}$.

#### Niveau 3
$E_L = \dfrac{1}{2} \times 0{,}80 \times 2{,}5^{2} = \mathbf{2{,}5\,\text{J}}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Réponse d'une bobine à un courant triangulaire — Barème analytique sur 20 points)
Une bobine idéale ($L = 0{,}20\,\text{H}$, $r = 0$) est parcourue par un courant périodique $i(t)$ en dents de scie :
- De $t = 0$ à $t = 10\,\text{ms}$, $i(t)$ croît linéairement de $0$ à $0{,}50\,\text{A}$.
- De $t = 10\,\text{ms}$ à $t = 20\,\text{ms}$, $i(t)$ décroît linéairement de $0{,}50\,\text{A}$ à $0$.

**Questions :**
1. Déterminer la vitesse de variation $\dfrac{di}{dt}$ sur $[0\,;\,10\,\text{ms}]$ puis sur $[10\,\text{ms}\,;\,20\,\text{ms}]$. *(4 pts)*
2. En déduire les valeurs de la tension $u_L(t)$ aux bornes de la bobine idéale sur chaque intervalle. *(5 pts)*
3. Tracer sommairement l'allure de $u_L(t)$ sur une période ($0$ à $20\,\text{ms}$). *(3 pts)*
4. Calculer l'énergie magnétique maximale $E_{L,\max}$ stockée dans la bobine (à $t = 10\,\text{ms}$). *(4 pts)*
5. Que vaudrait $u_L$ si la bobine était traversée par un courant continu constant $I = 0{,}50\,\text{A}$, avec une résistance interne $r = 8{,}0\,\Omega$ ? *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $[0\,;\,10\,\text{ms}]$ : $\dfrac{0{,}50}{0{,}010} = \mathbf{+50\,\text{A/s}}$ ; $[10\,;\,20\,\text{ms}]$ : $\dfrac{-0{,}50}{0{,}010} = \mathbf{-50\,\text{A/s}}$ | **4 pts** |
| **Q2** | $[0\,;\,10\,\text{ms}]$ : $u_L = 0{,}20 \times 50 = \mathbf{+10\,\text{V}}$ ; $[10\,;\,20\,\text{ms}]$ : $u_L = 0{,}20 \times (-50) = \mathbf{-10\,\text{V}}$ | **5 pts** |
| **Q3** | Signal créneau carré alternatif symétrique ($+10\,\text{V}$ puis $-10\,\text{V}$) | **3 pts** |
| **Q4** | $E_{L,\max} = \dfrac{1}{2} \times 0{,}20 \times 0{,}50^{2} = \mathbf{0{,}025\,\text{J}}$ ($25\,\text{mJ}$) | **4 pts** |
| **Q5** | $\dfrac{di}{dt} = 0 \Rightarrow u_L = r\,I = 8{,}0 \times 0{,}50 = \mathbf{4{,}0\,\text{V}}$ | **4 pts** |
| **TOTAL** | **Note sur 20 (auto-induction, signal carré et énergie d'une bobine)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** L'unité légale de l'inductance $L$ d'une bobine est :  
A. Le farad ($\text{F}$) · B. Le henry ($\text{H}$) · C. Le tesla ($\text{T}$) · D. Le weber ($\text{Wb}$)  
*Réponse :* **B** — Symbole $\text{H}$.

**Question 2 :** L'expression de la f.é.m. auto-induite dans une bobine est :  
A. $-L\,i$ · B. $-L\,\dfrac{di}{dt}$ · C. $\dfrac{1}{2} L i^{2}$ · D. $r\,i$  
*Réponse :* **B** — S'oppose aux variations de $i$.

**Question 3 :** En courant continu **constant**, une bobine idéale ($r = 0$) se comporte comme :  
A. Un interrupteur ouvert · B. Un fil conducteur ($u_L = 0$) · C. Un condensateur · D. Une pile  
*Réponse :* **B** — Car $\dfrac{di}{dt} = 0$.

**Question 4 :** L'énergie magnétique emmagasinée dans une bobine vaut :  
A. $\dfrac{1}{2} L i$ · B. $\dfrac{1}{2} L i^{2}$ · C. $L i^{2}$ · D. $\dfrac{1}{2} r i^{2}$  
*Réponse :* **B** — En joules ($\text{J}$).

**Question 5 :** Si l'intensité $i$ dans une bobine double, son énergie magnétique $E_L$ :  
A. Double · B. Quadruple · C. Reste constante · D. Est divisée par $2$  
*Réponse :* **B** — Car $E_L \propto i^{2}$.

**Question 6 :** La tension aux bornes d'une bobine réelle $(L, r)$ en convention récepteur est :  
A. $u_L = L\dfrac{di}{dt} - r\,i$ · B. $u_L = L\dfrac{di}{dt} + r\,i$ · C. $u_L = r\dfrac{di}{dt}$ · D. $u_L = L\,i$  
*Réponse :* **B** — Terme inductif + terme résistif.

**Question 7 :** Pourquoi apparaît-il une étincelle à l'ouverture d'un circuit inductif ?  
A. $i$ est nul · B. La chute brutale de $i$ ($\dfrac{di}{dt}$ très grand) crée une forte surtension · C. Le condensateur se vide · D. $r$ devient nul  
*Réponse :* **B** — Auto-induction.

**Question 8 :** Au cours du temps, l'intensité $i(t)$ dans une bobine ne peut jamais subir de :  
A. Croissance · B. Discontinuité brutale (saut instantané) · C. Décroissance · D. Valeur nulle  
*Réponse :* **B** — La bobine assure la continuité du courant.
