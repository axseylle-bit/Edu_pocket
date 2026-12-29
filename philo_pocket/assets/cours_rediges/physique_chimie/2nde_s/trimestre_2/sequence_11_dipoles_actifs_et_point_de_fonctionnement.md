# SÉQUENCE 11 : DIPÔLES ACTIFS ET POINT DE FONCTIONNEMENT

**Discipline :** Physique-Chimie  
**Classe :** Seconde S / STI (2nde S) – Lycée  
**Trimestre :** 2e Trimestre  
**Thème :** Électricité — Générateurs, loi d'Ohm pour un générateur, loi de Pouillet et point de fonctionnement  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Reconnaître un **dipôle actif** (générateur ou récepteur actif) à partir de sa caractéristique $U = f(I)$.
- Déterminer la **force électromotrice** $E$ (f.é.m.) et la **résistance interne** $r$ d'un générateur linéaire, et appliquer $U_{PN} = E - r \times I$.
- Calculer le **courant de court-circuit** $I_{\text{cc}} = \dfrac{E}{r}$ et expliquer pourquoi un court-circuit est dangereux.
- Déterminer le **point de fonctionnement** $F(I_F ; U_F)$ d'un circuit (graphiquement et par le calcul) et appliquer la **loi de Pouillet**.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la caractéristique d'un dipôle passif (passe par $(0 ; 0)$, Séquence 10).<br>• Mesure la tension à vide d'une pile ($4{,}5\,\text{V}$), puis lorsqu'elle alimente une lampe ($3{,}9\,\text{V}$) : *« Pourquoi la tension aux bornes de la pile baisse-t-elle quand elle débite du courant ? »* | • Constatent que la tension diminue lorsque $I$ augmente et formulent l'hypothèse d'une résistance propre à l'intérieur de la pile. | **Introduction : Les dipôles actifs**<br>• Un **dipôle actif** a une caractéristique $U = f(I)$ qui **ne passe pas par l'origine**.<br>• Pour un générateur réel, $U_{PN}$ diminue lorsque $I$ augmente. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Caractéristique d'une pile) :** Relève $(I ; U_{PN})$ avec un rhéostat et trace $U_{PN} = f(I)$. Identifie l'ordonnée à l'origine ($E$) et la pente ($-r$).<br>• **Activité 2 (Point de fonctionnement) :** Superpose sur le même repère la caractéristique du générateur et celle d'un dipôle passif (résistor ou lampe). Repère le point d'intersection $F(I_F ; U_F)$.<br>• **Activité 3 (Loi de Pouillet) :** Montre que pour $U_{PN} = E - r \times I = R \times I$, on obtient $I = \dfrac{E}{R + r}$. | • Déterminent graphiquement $E$ (en $\text{V}$) et $r = -\dfrac{\Delta U}{\Delta I}$ (en $\Omega$).<br>• Lisent les coordonnées $(I_F ; U_F)$ du point de fonctionnement.<br>• Vérifient par le calcul la cohérence avec la lecture graphique. | **Générateur linéaire (convention générateur) :**<br>• $U_{PN} = E - r \times I$.<br>• Court-circuit ($U_{PN} = 0$) : $I_{\text{cc}} = \dfrac{E}{r}$.<br>**Loi de Pouillet :**<br>• $I = \dfrac{E}{R + r}$.<br>**Point de fonctionnement :** intersection des deux caractéristiques. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Distingue la **convention générateur** (flèches $U$ et $I$ de même sens) de la **convention récepteur** (flèches opposées).<br>• Évoque aussi brièvement le récepteur actif ($U_{AB} = E' + r' \times I$). | • Recopient les schémas des deux conventions et le tableau comparatif. | **Danger du court-circuit :**<br>• Comme $r$ est très faible, $I_{\text{cc}} = \dfrac{E}{r}$ est très grand $\Rightarrow$ échauffement rapide et risque d'incendie. |
| **4. Évaluation formative** *(30 min)* | • Propose la détermination de $E$, $r$ et du point de fonctionnement avec un résistor $R = 10\,\Omega$. | • Calculent $r$, $I_{\text{cc}}$, $I_F$ et $U_F$ avec leurs unités. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Définition d'un dipôle actif
Un **dipôle actif** est un dipôle dont la caractéristique intensité-tension $U = f(I)$ **ne passe pas par l'origine** $(0 ; 0)$ :
- **Générateur** (pile, batterie, dynamo, panneau solaire) : il fournit de l'énergie électrique au circuit (ex. une pile de $1{,}5\,\text{V}$ conserve une tension non nulle même lorsque $I = 0$).
- **Récepteur actif** (moteur électrique, électrolyseur) : il consomme de l'énergie électrique et transforme une partie en une autre forme non uniquement thermique (mécanique ou chimique).

### 2. Loi d'Ohm pour un générateur linéaire
La caractéristique $U_{PN} = f(I)$ d'une pile ou d'une batterie est une **droite décroissante** d'équation :
$$U_{PN} = E - r \times I$$
- **$E$** : **force électromotrice (f.é.m.)**, exprimée en **volts** ($\text{V}$). C'est la tension **à vide** ($I = 0$), c'est-à-dire l'ordonnée à l'origine de la droite.
- **$r$** : **résistance interne**, exprimée en **ohms** ($\Omega$). Son opposé ($-r$) est le coefficient directeur de la droite :
$$r = -\dfrac{U_2 - U_1}{I_2 - I_1}$$
- **$U_{PN}$** : tension aux bornes du générateur en **volts** ($\text{V}$) *(convention générateur : flèche $U_{PN}$ et flèche $I$ dans le même sens)*.

#### Courant de court-circuit ($I_{\text{cc}}$)
Lorsqu'on relie directement les bornes $P$ et $N$ par un fil conducteur de résistance négligeable, la tension s'annule ($U_{PN} = 0$) :
$$0 = E - r \times I_{\text{cc}} \qquad \Longrightarrow \qquad I_{\text{cc}} = \dfrac{E}{r}$$
> Comme la résistance interne $r$ est généralement très faible, $I_{\text{cc}}$ atteint une valeur très élevée, ce qui provoque un **échauffement dangereux** du générateur et des fils.

#### Cas du générateur idéal de tension
Si la résistance interne est négligeable ($r = 0$), la tension aux bornes reste constante quelle que soit l'intensité débitée : $U_{PN} = E$.

### 3. Association de générateurs
- **En série (en concordance) :** deux générateurs $(E_1, r_1)$ et $(E_2, r_2)$ branchés pôle $+$ sur pôle $-$ équivalent à un générateur unique :
  $$E_{\text{éq}} = E_1 + E_2 \qquad \text{et} \qquad r_{\text{éq}} = r_1 + r_2$$
- **En dérivation (générateurs identiques) :** $E_{\text{éq}} = E$ et $r_{\text{éq}} = \dfrac{r}{2}$ (l'autonomie double).

### 4. Point de fonctionnement d'un circuit et loi de Pouillet
Lorsqu'un générateur $(E, r)$ est branché aux bornes d'un dipôle passif (ex. conducteur ohmique $R$ ou lampe), le couple $(I_F ; U_F)$ qui s'établit réellement dans le circuit est appelé **point de fonctionnement** $F$.

#### A. Méthode graphique (valable même pour les dipôles non linéaires)
On trace dans le **même repère** les caractéristiques $U = f(I)$ du générateur et du dipôle passif. Le **point d'intersection $F(I_F ; U_F)$** donne directement l'intensité et la tension de fonctionnement.

#### B. Méthode analytique — Loi de Pouillet (circuit série à un générateur et un résistor $R$)
À l'intersection, la tension du générateur est égale à la tension du résistor ($U_{PN} = U_R$) :
$$E - r \times I_F = R \times I_F \qquad \Longrightarrow \qquad I_F = \dfrac{E}{R + r}$$
Puis on en déduit la tension de fonctionnement : $U_F = R \times I_F$ (ou $U_F = E - r \times I_F$).

> **Pour aller plus loin (récepteur actif) :** un moteur ou un électrolyseur de f.c.é.m. $E'$ et de résistance interne $r'$ obéit à $U_{AB} = E' + r' \times I$. En série avec $(E, r)$ et $R$ : $I = \dfrac{E - E'}{R + r + r'}$ (si $E > E'$).

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Caractéristiques d'une pile et court-circuit
1. Une pile a une f.é.m. $E = 4{,}5\,\text{V}$ et une résistance interne $r = 1{,}5\,\Omega$.
   a. Calculer la tension $U_{PN}$ à ses bornes lorsqu'elle débite un courant $I = 0{,}40\,\text{A}$.
   b. Calculer son intensité de court-circuit $I_{\text{cc}}$.
2. On associe en série (concordance) trois piles identiques de caractéristiques $(E = 1{,}5\,\text{V} ; r = 0{,}8\,\Omega)$. Déterminer $E_{\text{éq}}$ et $r_{\text{éq}}$ de la batterie ainsi formée.

### Niveau 2 : Loi de Pouillet et point de fonctionnement
Un générateur linéaire de caractéristiques $(E = 12\,\text{V} ; r = 2{,}0\,\Omega)$ alimente un conducteur ohmique de résistance $R = 10\,\Omega$.
1. Calculer l'intensité $I_F$ du courant qui circule dans le circuit à l'aide de la loi de Pouillet.
2. Calculer la tension $U_F$ aux bornes du résistor par deux méthodes différentes.
3. Quelles sont les coordonnées du point de fonctionnement $F$ ?

### Niveau 3 : Exploitation de mesures sur une batterie de 12 V
On relève deux points sur la caractéristique d'une batterie d'automobile utilisée à Libreville :
- Pour $I_1 = 2{,}0\,\text{A}$, on mesure $U_1 = 12{,}4\,\text{V}$.
- Pour $I_2 = 10{,}0\,\text{A}$, on mesure $U_2 = 11{,}6\,\text{V}$.
1. Calculer la résistance interne $r$ de la batterie.
2. En déduire sa force électromotrice $E$.
3. Quelle serait la tension aux bornes de la batterie lors d'un démarrage où le démarreur appelle $I_3 = 50\,\text{A}$ ?

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. a. $U_{PN} = E - r \times I = 4{,}5 - 1{,}5 \times 0{,}40 = 4{,}5 - 0{,}60 = 3{,}9\,\text{V}$.  
   b. $I_{\text{cc}} = \dfrac{E}{r} = \dfrac{4{,}5}{1{,}5} = 3{,}0\,\text{A}$.
2. Association en série (concordance) :  
   $E_{\text{éq}} = 3 \times 1{,}5 = 4{,}5\,\text{V}$ et $r_{\text{éq}} = 3 \times 0{,}8 = 2{,}4\,\Omega$.

#### Niveau 2
1. Loi de Pouillet : $I_F = \dfrac{E}{R + r} = \dfrac{12}{10 + 2{,}0} = \dfrac{12}{12} = 1{,}0\,\text{A}$.
2. - Méthode 1 (résistor) : $U_F = R \times I_F = 10 \times 1{,}0 = 10\,\text{V}$.
   - Méthode 2 (générateur) : $U_F = E - r \times I_F = 12 - 2{,}0 \times 1{,}0 = 10\,\text{V}$.
3. Point de fonctionnement : **$F(1{,}0\,\text{A} ; 10\,\text{V})$**.

#### Niveau 3
1. $r = -\dfrac{U_2 - U_1}{I_2 - I_1} = -\dfrac{11{,}6 - 12{,}4}{10{,}0 - 2{,}0} = -\dfrac{-0{,}8}{8{,}0} = 0{,}10\,\Omega$.
2. $E = U_1 + r \times I_1 = 12{,}4 + 0{,}10 \times 2{,}0 = 12{,}6\,\text{V}$.
3. Pour $I_3 = 50\,\text{A}$ : $U_3 = E - r \times I_3 = 12{,}6 - 0{,}10 \times 50 = 12{,}6 - 5{,}0 = 7{,}6\,\text{V}$.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Alimentation d'un petit ventilateur de laboratoire — Barème analytique sur 20 points)
Pour alimenter un petit circuit d'essai, un élève utilise un générateur linéaire $(E ; r)$ dont on a relevé les mesures suivantes :

| $I$ ($\text{A}$) | $0$ | $0{,}50$ | $1{,}0$ | $1{,}5$ | $2{,}0$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $U_{PN}$ ($\text{V}$) | $9{,}0$ | $8{,}0$ | $7{,}0$ | $6{,}0$ | $5{,}0$ |

On branche aux bornes de ce générateur deux conducteurs ohmiques identiques $R_1 = R_2 = 14\,\Omega$ montés **en dérivation**.

**Questions :**
1. Lire la force électromotrice $E$ du générateur et justifier pourquoi il s'agit d'un dipôle actif linéaire. *(3 pts)*
2. Calculer sa résistance interne $r$ et en déduire l'équation de sa caractéristique $U_{PN} = f(I)$. *(5 pts)*
3. Calculer l'intensité de court-circuit $I_{\text{cc}}$ du générateur. *(3 pts)*
4. Calculer la résistance équivalente $R_{\text{éq}}$ de l'association en dérivation de $R_1$ et $R_2$. *(3 pts)*
5. Déterminer les coordonnées $(I_F ; U_F)$ du point de fonctionnement du circuit et calculer l'intensité $I_1$ traversant chaque résistor. *(6 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | À vide ($I = 0$), $E = 9{,}0\,\text{V} \neq 0$ ⇒ dipôle actif ; $\dfrac{\Delta U}{\Delta I}$ constant ⇒ linéaire | **3 pts** |
| **Q2** | $r = -\dfrac{5{,}0 - 9{,}0}{2{,}0 - 0} = 2{,}0\,\Omega$ ; équation : **$U_{PN} = 9{,}0 - 2{,}0 \times I$** | **5 pts** |
| **Q3** | $I_{\text{cc}} = \dfrac{E}{r} = \dfrac{9{,}0}{2{,}0} = 4{,}5\,\text{A}$ | **3 pts** |
| **Q4** | $R_{\text{éq}} = \dfrac{14 \times 14}{14 + 14} = \dfrac{196}{28} = 7{,}0\,\Omega$ | **3 pts** |
| **Q5** | $I_F = \dfrac{9{,}0}{7{,}0 + 2{,}0} = 1{,}0\,\text{A}$ ; $U_F = 7{,}0 \times 1{,}0 = 7{,}0\,\text{V}$ ⇒ $F(1{,}0\,\text{A} ; 7{,}0\,\text{V})$ ; comme $R_1 = R_2$, $I_1 = I_2 = \dfrac{1{,}0}{2} = 0{,}50\,\text{A}$ | **6 pts** |
| **TOTAL** | **Note sur 20 (méthode, vérifications et unités exactes exigées)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Comment reconnaît-on un dipôle actif sur sa caractéristique $U = f(I)$ ?  
A. Elle passe par $(0 ; 0)$ · B. Elle ne passe pas par $(0 ; 0)$ · C. Elle est toujours horizontale · D. Elle est toujours verticale  
*Réponse :* **B** — Pour $I = 0$, sa tension à vide $E$ n'est pas nulle.

**Question 2 :** Dans $U_{PN} = E - r \times I$, que représente la grandeur $E$ ?  
A. La résistance interne · B. La force électromotrice (tension à vide) · C. L'intensité de court-circuit · D. La puissance  
*Réponse :* **B** — $E$ s'exprime en volts ($\text{V}$).

**Question 3 :** Si un générateur débite une intensité $I$ plus grande, sa tension $U_{PN}$ :  
A. Augmente · B. Diminue · C. Reste nulle · D. Devient infinie  
*Réponse :* **B** — À cause de la chute de tension interne $r \times I$.

**Question 4 :** Quelle est la formule de l'intensité de court-circuit $I_{\text{cc}}$ ?  
A. $E \times r$ · B. $\dfrac{r}{E}$ · C. $\dfrac{E}{r}$ · D. $E - r$  
*Réponse :* **C** — On pose $U_{PN} = 0$ dans $U_{PN} = E - r \times I$.

**Question 5 :** Que représente le point de fonctionnement $F(I_F ; U_F)$ ?  
A. L'origine du repère · B. Le point d'intersection des deux caractéristiques · C. Le point de court-circuit · D. La tension maximale  
*Réponse :* **B** — Il vérifie simultanément l'équation du générateur et celle du dipôle passif.

**Question 6 :** D'après la loi de Pouillet, un générateur $(E = 6\,\text{V}, r = 1\,\Omega)$ branché sur $R = 5\,\Omega$ débite :  
A. $0{,}5\,\text{A}$ · B. $1{,}0\,\text{A}$ · C. $1{,}2\,\text{A}$ · D. $6{,}0\,\text{A}$  
*Réponse :* **B** — $I = \dfrac{6}{5 + 1} = 1{,}0\,\text{A}$.

**Question 7 :** Deux piles identiques $(1{,}5\,\text{V} ; 0{,}5\,\Omega)$ branchées en série (concordance) donnent :  
A. $(1{,}5\,\text{V} ; 0{,}5\,\Omega)$ · B. $(3{,}0\,\text{V} ; 1{,}0\,\Omega)$ · C. $(3{,}0\,\text{V} ; 0{,}25\,\Omega)$ · D. $(1{,}5\,\text{V} ; 1{,}0\,\Omega)$  
*Réponse :* **B** — En série, $E$ et $r$ s'additionnent.

**Question 8 :** Quelle est l'unité de la résistance interne $r$ d'une pile ?  
A. Le volt ($\text{V}$) · B. L'ampère ($\text{A}$) · C. L'ohm ($\Omega$) · D. Le coulomb ($\text{C}$)  
*Réponse :* **C** — C'est une résistance électrique.
