# SÉQUENCE 10 : CONDUCTEURS OHMIQUES ET ÉTUDE D'AUTRES DIPÔLES PASSIFS

**Discipline :** Physique-Chimie  
**Classe :** Seconde S / STI (2nde S) – Lycée  
**Trimestre :** 2e Trimestre  
**Thème :** Électricité — Loi d'Ohm, association de conducteurs ohmiques, diode, DEL et dipôles passifs  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Tracer et exploiter la **caractéristique intensité-tension** $U = f(I)$ d'un dipôle passif (conducteur ohmique, lampe, diode, DEL).
- Énoncer et appliquer la **loi d'Ohm** ($U = R \times I$) et calculer une **résistance équivalente** (associations en série et en dérivation).
- Distinguer un **dipôle passif linéaire** d'un **dipôle passif non linéaire** et un **dipôle symétrique** d'un **dipôle polarisé (asymétrique)**.
- Utiliser la règle du **diviseur de tension** et expliquer le rôle d'une résistance de protection en série avec une DEL.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les lois de l'intensité et de la tension (Séquences 08–09).<br>• Pose la question : *« Pourquoi place-t-on toujours une résistance en série avec une petite DEL témoin sur un chargeur ou un tableau électrique ? »* | • Émettent l'hypothèse qu'une DEL ne supporte qu'un courant limité et que la résistance réduit l'intensité. | **Introduction : Les dipôles passifs**<br>• Un **dipôle passif** ne produit pas de courant : sa caractéristique passe par l'origine $(0 ; 0)$ et pour $I = 0$, $U = 0$. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Caractéristique d'un conducteur ohmique) :** Relève les couples $(I ; U)$ et trace $U = f(I)$. Fait calculer le rapport $\dfrac{U}{I}$.<br>• **Activité 2 (Associations) :** Mesure la résistance équivalente de deux résistors en série puis en dérivation.<br>• **Activité 3 (Autres dipôles passifs) :** Compare les caractéristiques de la lampe à incandescence, de la diode à jonction, de la DEL et de la CTN/LDR. | • Vérifient que la caractéristique du conducteur ohmique est une droite passant par l'origine : $R = \dfrac{U}{I}$.<br>• Appliquent $R_{\text{éq}} = R_1 + R_2$ et $\dfrac{1}{R_{\text{éq}}} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$.<br>• Identifient le sens passant et le sens bloquant d'une diode et sa tension de seuil $U_s$. | **Loi d'Ohm :** $U = R \times I$ ($R$ en $\Omega$).<br>**Associations :**<br>• Série : $R_{\text{éq}} = R_1 + R_2$.<br>• Dérivation : $\dfrac{1}{R_{\text{éq}}} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$ (soit $R_{\text{éq}} = \dfrac{R_1 \times R_2}{R_1 + R_2}$).<br>**Diviseur de tension :** $U_2 = U \times \dfrac{R_2}{R_1 + R_2}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Classe les dipôles passifs en **linéaires / non linéaires** et **symétriques / asymétriques**.<br>• Rappelle que la **conductance** vaut $G = \dfrac{1}{R}$ (en siemens, $\text{S}$). | • Recopient le tableau comparatif et les symboles normalisés des dipôles passifs. | **Conversions usuelles :**<br>• $1\,\text{k}\Omega = 10^{3}\,\Omega$ · $1\,\text{M}\Omega = 10^{6}\,\Omega$.<br>• Tension de seuil diode silicium : $U_s \approx 0{,}6\,\text{V}$ à $0{,}7\,\text{V}$. |
| **4. Évaluation formative** *(30 min)* | • Propose le calcul d'une résistance équivalente mixte et le dimensionnement de la résistance de protection d'une DEL. | • Résolvent pas-à-pas en respectant les unités légales (SI). | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Définition et caractéristique d'un dipôle passif
Un **dipôle passif** est un composant électrique qui transforme toute l'énergie électrique qu'il reçoit en une autre forme d'énergie (thermique, lumineuse, mécanique) et ne peut pas délivrer de courant de lui-même :
- Sa **caractéristique intensité-tension** $U = f(I)$ (ou $I = g(U)$) passe **toujours par l'origine** $(0 ; 0)$.
- Il est dit **symétrique** si son comportement est identique quel que soit le sens de branchement (ex. conducteur ohmique, lampe).
- Il est dit **polarisé (asymétrique)** si son comportement dépend du sens de branchement (ex. diode, DEL).

### 2. Le conducteur ohmique et la loi d'Ohm
La caractéristique $U = f(I)$ d'un **conducteur ohmique** (résistor) est une **droite passant par l'origine** : c'est un dipôle passif **linéaire** et **symétrique**.

> **Loi d'Ohm :** La tension $U$ aux bornes d'un conducteur ohmique est proportionnelle à l'intensité $I$ du courant qui le traverse :
> $$U = R \times I \qquad \Longleftrightarrow \qquad I = \dfrac{U}{R} \qquad \Longleftrightarrow \qquad R = \dfrac{U}{I}$$
- **$U$** : tension en **volts** ($\text{V}$).
- **$I$** : intensité en **ampères** ($\text{A}$).
- **$R$** : **résistance électrique** en **ohms** ($\Omega$).
- **Conductance $G$** : inverse de la résistance, exprimée en **siemens** ($\text{S}$) : $G = \dfrac{1}{R}$ (d'où $I = G \times U$).

### 3. Associations de conducteurs ohmiques
#### A. Association en série
Deux conducteurs ohmiques de résistances $R_1$ et $R_2$ branchés en série équivalent à un seul conducteur ohmique de résistance :
$$R_{\text{éq}} = R_1 + R_2$$
**Conséquence — Pont diviseur de tension :** Si l'ensemble est soumis à une tension totale $U$, la tension aux bornes de $R_2$ vaut :
$$U_2 = U \times \dfrac{R_2}{R_1 + R_2}$$

#### B. Association en dérivation (parallèle)
Deux conducteurs ohmiques de résistances $R_1$ et $R_2$ branchés en dérivation équivalent à un seul conducteur ohmique tel que :
$$\dfrac{1}{R_{\text{éq}}} = \dfrac{1}{R_1} + \dfrac{1}{R_2} \qquad \text{soit} \qquad R_{\text{éq}} = \dfrac{R_1 \times R_2}{R_1 + R_2}$$
*(Remarque : en dérivation, la résistance équivalente $R_{\text{éq}}$ est toujours **inférieure** à la plus petite des résistances associées.)*

### 4. Étude d'autres dipôles passifs (non linéaires)
| Dipôle passif | Caractère | Particularités essentielles |
| :--- | :--- | :--- |
| **Lampe à incandescence** | Symétrique, **non linéaire** | Lorsque $I$ augmente, le filament chauffe et sa résistance augmente : la courbe s'incurve. |
| **Diode à jonction** | **Asymétrique** (polarisée), non linéaire | Sens **bloquant** ($I \approx 0$) ; sens **passant** dès la **tension de seuil** $U_s \approx 0{,}6\,\text{V}$ (silicium). |
| **DEL (diode électroluminescente)** | **Asymétrique**, non linéaire | S'illumine dans le sens passant dès $U_s \approx 1{,}6\,\text{V}$ à $2{,}2\,\text{V}$ ; nécessite toujours une **résistance de protection** en série. |
| **Thermistance (CTN)** | Symétrique, sensible à $T$ | Sa résistance **diminue** lorsque la température augmente (capteur thermique). |
| **Photorésistance (LDR)** | Symétrique, sensible à la lumière | Sa résistance **diminue** lorsque l'éclairement augmente (éclairage public automatique). |

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Loi d'Ohm et associations simples
1. Un conducteur ohmique de résistance $R = 220\,\Omega$ est parcouru par un courant $I = 50\,\text{mA}$. Calculer la tension $U$ à ses bornes.
2. Calculer la conductance $G$ (en $\text{S}$) d'un résistor de résistance $R = 250\,\Omega$.
3. On associe deux résistors $R_1 = 30\,\Omega$ et $R_2 = 60\,\Omega$ :
   a. Calculer la résistance équivalente $R_s$ lorsqu'ils sont branchés **en série**.
   b. Calculer la résistance équivalente $R_p$ lorsqu'ils sont branchés **en dérivation**.

### Niveau 2 : Diviseur de tension et association mixte
On réalise le montage suivant sous une tension continue $U = 12\,\text{V}$ :
- Un conducteur ohmique $R_1 = 100\,\Omega$ est branché **en série** avec un bloc composé de $R_2 = 150\,\Omega$ et $R_3 = 300\,\Omega$ branchés **en dérivation**.
1. Calculer la résistance équivalente $R_{23}$ du bloc en dérivation, puis la résistance totale $R_{\text{tot}}$ du circuit.
2. Calculer l'intensité principale $I$ débitée par le générateur.
3. En déduire la tension $U_1$ aux bornes de $R_1$, puis la tension $U_{23}$ aux bornes de $R_2$ et $R_3$.

### Niveau 3 : Protection d'une DEL témoin
Un technicien installe une DEL rouge (tension de seuil $U_{\text{DEL}} = 2{,}0\,\text{V}$, intensité nominale $I = 20\,\text{mA}$) sur le tableau de commande d'un groupe électrogène alimenté en $U = 12\,\text{V}$ à Franceville.
1. Expliquer pourquoi on ne peut pas brancher directement la DEL aux bornes de la batterie $12\,\text{V}$.
2. On place un conducteur ohmique de résistance $R$ en série avec la DEL. Calculer la tension $U_R$ aux bornes de $R$.
3. En appliquant la loi d'Ohm, calculer la valeur de la résistance de protection $R$ nécessaire.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. Conversion : $I = 50\,\text{mA} = 0{,}050\,\text{A}$.  
   $U = R \times I = 220 \times 0{,}050 = 11\,\text{V}$.
2. $G = \dfrac{1}{R} = \dfrac{1}{250} = 4{,}0 \times 10^{-3}\,\text{S}$ (soit $4{,}0\,\text{mS}$).
3. a. En série : $R_s = R_1 + R_2 = 30 + 60 = 90\,\Omega$.  
   b. En dérivation : $R_p = \dfrac{R_1 \times R_2}{R_1 + R_2} = \dfrac{30 \times 60}{30 + 60} = \dfrac{1\,800}{90} = 20\,\Omega$.

#### Niveau 2
1. $R_{23} = \dfrac{R_2 \times R_3}{R_2 + R_3} = \dfrac{150 \times 300}{150 + 300} = \dfrac{45\,000}{450} = 100\,\Omega$.  
   Résistance totale : $R_{\text{tot}} = R_1 + R_{23} = 100 + 100 = 200\,\Omega$.
2. Intensité principale : $I = \dfrac{U}{R_{\text{tot}}} = \dfrac{12}{200} = 0{,}060\,\text{A} = 60\,\text{mA}$.
3. Tension aux bornes de $R_1$ : $U_1 = R_1 \times I = 100 \times 0{,}060 = 6{,}0\,\text{V}$.  
   Tension aux bornes du bloc en dérivation : $U_{23} = U - U_1 = 12 - 6{,}0 = 6{,}0\,\text{V}$ (confirmé par le diviseur de tension car $R_1 = R_{23}$).

#### Niveau 3
1. Branchée directement sous $12\,\text{V}$ ($> 2{,}0\,\text{V}$), la DEL serait traversée par un courant très intense qui la détruirait instantanément.
2. Loi d'additivité des tensions : $U = U_R + U_{\text{DEL}} \Rightarrow U_R = 12 - 2{,}0 = 10\,\text{V}$.
3. Conversion : $I = 20\,\text{mA} = 0{,}020\,\text{A}$.  
   Loi d'Ohm : $R = \dfrac{U_R}{I} = \dfrac{10}{0{,}020} = \mathbf{500\,\Omega}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Capteur crépusculaire à photorésistance — Barème analytique sur 20 points)
Un circuit de commande d'éclairage automatique utilise un pont diviseur de tension alimenté par une source continue $U = 9{,}0\,\text{V}$. Il associe en série :
- une résistance fixe $R_1 = 1\,000\,\Omega$ ($1\,\text{k}\Omega$),
- une **photorésistance (LDR)** de résistance $R_2$.

La tension de sortie $U_2$ est mesurée aux bornes de la photorésistance $R_2$.
- **En plein jour :** $R_2 = 200\,\Omega$.
- **La nuit :** $R_2 = 8\,000\,\Omega$ ($8\,\text{k}\Omega$).

**Questions :**
1. Rappeler pourquoi la photorésistance est classée parmi les dipôles passifs symétriques. *(3 pts)*
2. Établir l'expression littérale de la tension de sortie $U_2$ en fonction de $U$, $R_1$ et $R_2$ (diviseur de tension). *(4 pts)*
3. Calculer l'intensité $I_{\text{jour}}$ du courant et la tension $U_{2,\text{jour}}$ en plein jour. *(5 pts)*
4. Calculer l'intensité $I_{\text{nuit}}$ du courant et la tension $U_{2,\text{nuit}}$ la nuit. *(5 pts)*
5. Le relais qui allume la lampe se déclenche dès que $U_2 \geq 6{,}0\,\text{V}$. Vérifier que la lampe s'allume la nuit et reste éteinte le jour. *(3 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | Elle ne produit pas de courant (sa caractéristique passe par $(0 ; 0)$) et son comportement ne dépend pas du sens de branchement | **3 pts** |
| **Q2** | $I = \dfrac{U}{R_1 + R_2}$ et $U_2 = R_2 \times I \Rightarrow U_2 = U \times \dfrac{R_2}{R_1 + R_2}$ | **4 pts** |
| **Q3** | $R_{\text{tot,jour}} = 1\,200\,\Omega$ ; $I_{\text{jour}} = \dfrac{9{,}0}{1\,200} = 7{,}5 \times 10^{-3}\,\text{A}$ ($7{,}5\,\text{mA}$) ; $U_{2,\text{jour}} = 9{,}0 \times \dfrac{200}{1\,200} = 1{,}5\,\text{V}$ | **5 pts** |
| **Q4** | $R_{\text{tot,nuit}} = 9\,000\,\Omega$ ; $I_{\text{nuit}} = \dfrac{9{,}0}{9\,000} = 1{,}0 \times 10^{-3}\,\text{A}$ ($1{,}0\,\text{mA}$) ; $U_{2,\text{nuit}} = 9{,}0 \times \dfrac{8\,000}{9\,000} = 8{,}0\,\text{V}$ | **5 pts** |
| **Q5** | Le jour : $1{,}5\,\text{V} < 6{,}0\,\text{V}$ (lampe éteinte). La nuit : $8{,}0\,\text{V} \geq 6{,}0\,\text{V}$ (relais déclenché, lampe allumée) | **3 pts** |
| **TOTAL** | **Note sur 20 (formules littérales et unités exactes exigées)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** La caractéristique $U = f(I)$ d'un conducteur ohmique est :  
A. Une courbe parabolique · B. Une droite horizontale · C. Une droite passant par l'origine · D. Un segment vertical  
*Réponse :* **C** — C'est un dipôle passif linéaire ($U = R \times I$).

**Question 2 :** Quelle est l'unité légale (SI) de la conductance $G = \dfrac{1}{R}$ ?  
A. L'ohm ($\Omega$) · B. Le siemens ($\text{S}$) · C. Le volt ($\text{V}$) · D. Le watt ($\text{W}$)  
*Réponse :* **B** — $1\,\text{S} = 1\,\Omega^{-1}$.

**Question 3 :** Deux résistors de $100\,\Omega$ branchés **en dérivation** ont une résistance équivalente de :  
A. $200\,\Omega$ · B. $100\,\Omega$ · C. $50\,\Omega$ · D. $25\,\Omega$  
*Réponse :* **C** — $R_{\text{éq}} = \dfrac{100 \times 100}{100 + 100} = 50\,\Omega$.

**Question 4 :** Un conducteur ohmique de $40\,\Omega$ est soumis à $U = 12\,\text{V}$. Que vaut $I$ ?  
A. $0{,}30\,\text{A}$ · B. $3{,}33\,\text{A}$ · C. $480\,\text{A}$ · D. $0{,}03\,\text{A}$  
*Réponse :* **A** — $I = \dfrac{U}{R} = \dfrac{12}{40} = 0{,}30\,\text{A}$.

**Question 5 :** Quelle est la particularité principale d'une diode à jonction ?  
A. Elle produit du courant · B. Elle ne laisse passer le courant que dans un sens · C. Sa résistance est nulle dans les deux sens · D. Elle émet de la lumière blanche  
*Réponse :* **B** — C'est un dipôle passif asymétrique (polarisé).

**Question 6 :** Pourquoi place-t-on toujours un résistor en série avec une DEL ?  
A. Pour augmenter sa tension · B. Pour limiter l'intensité et éviter de la griller · C. Pour inverser le sens du courant · D. Pour la recharger  
*Réponse :* **B** — La résistance de protection limite $I$ à sa valeur nominale.

**Question 7 :** Comment évolue la résistance d'une photorésistance (LDR) lorsqu'on l'éclaire davantage ?  
A. Elle augmente · B. Elle diminue · C. Elle reste constante · D. Elle devient négative  
*Réponse :* **B** — Plus l'éclairement est fort, plus la LDR devient conductrice.

**Question 8 :** Dans un pont diviseur série ($R_1 = 200\,\Omega$, $R_2 = 600\,\Omega$) sous $U = 16\,\text{V}$, que vaut $U_2$ ?  
A. $4\,\text{V}$ · B. $8\,\text{V}$ · C. $12\,\text{V}$ · D. $16\,\text{V}$  
*Réponse :* **C** — $U_2 = 16 \times \dfrac{600}{200 + 600} = 16 \times \dfrac{3}{4} = 12\,\text{V}$.
