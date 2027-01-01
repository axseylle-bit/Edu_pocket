# SÉQUENCE 19 : BILAN ÉNERGÉTIQUE D'UN CIRCUIT ÉLECTRIQUE

**Discipline :** Physique-Chimie  
**Classe :** Première S-SI (1ère S-SI) – Lycée  
**Trimestre :** 2e Trimestre *(Semaine 20)*  
**Thème :** Électricité — Loi de Pouillet, association de dipôles en série, bilan de puissance et rendement global d'un circuit  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Établir et appliquer la **loi de Pouillet** dans un circuit en série : $I = \dfrac{\sum E - \sum E'}{\sum R + \sum r + \sum r'}$.
- Réaliser le **bilan complet des puissances et des énergies** dans un circuit comportant générateur(s), conducteur(s) ohmique(s) et récepteur(s) actif(s).
- Calculer le **rendement global** d'un circuit électrique et identifier les sources de pertes thermiques.

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :--- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle les lois d'Ohm des générateurs et récepteurs (Séquence 12).<br>• Pose la question : *« Comment calculer le courant et les pertes dans un circuit mêlant batterie, câbles résistifs et moteur ? »* | • Relient la **loi des mailles** à la **conservation de la puissance électrique**. | **Introduction : Bilan d'un circuit**<br>• Dans un circuit fermé, la puissance électrique totale produite est égale à la somme des puissances utiles et dissipées par effet Joule. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Loi de Pouillet) :** Applique la loi des mailles à une boucle série et isole $I$.<br>• **Activité 2 (Conservation de puissance) :** Multiplie par $I$ : $\sum E\,I = \sum E'\,I + \sum R_{\text{tot}}\,I^{2}$.<br>• **Activité 3 (Condition de fonctionnement) :** Discute le démarrage d'un moteur ($\sum E > \sum E'$). | • Calculent $I$ puis la tension aux bornes de chaque dipôle.<br>• Vérifient numériquement l'égalité exacte entre puissances fournies et puissances consommées. | **Loi de Pouillet :**<br>• $I = \dfrac{\sum E - \sum E'}{\sum R_{\text{tot}}}$ (si $\sum E > \sum E'$, sinon $I = 0$).<br>**Rendement global :**<br>• $\eta_{\text{global}} = \dfrac{\sum E'\,I}{\sum E\,I} = \dfrac{\sum E'}{\sum E}$. |
| **3. Synthèse & Trace écrite** *(25 min)* | • Résume le diagramme de flux énergétique (énergie chimique → électrique → mécanique + chaleur). | • Recopient la loi de Pouillet et l'équation de bilan énergétique. | **Bilan énergétique ($\Delta t$) :**<br>• $\sum E\,I\,\Delta t = \sum E'\,I\,\Delta t + \sum R_{\text{tot}}\,I^{2}\,\Delta t$. |
| **4. Évaluation formative** *(30 min)* | • Propose un circuit série avec batterie, résistance de protection et électrolyseur. | • Calculent $I$, le bilan des puissances et le rendement global. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Loi de Pouillet (circuit série à une maille)
Dans une maille unique comprenant des générateurs $(E_i, r_i)$ branchés dans le même sens, des récepteurs actifs $(E'_j, r'_j)$ et des conducteurs ohmiques $R_k$, la loi des mailles donne $\sum (E_i - r_i I) = \sum (E'_j + r'_j I) + \sum R_k I$, d'où la **loi de Pouillet** :
$$I = \dfrac{\sum E_i - \sum E'_j}{\sum R_k + \sum r_i + \sum r'_j} \qquad (\text{condition : } \sum E_i > \sum E'_j)$$
*(Si $\sum E_i \leq \sum E'_j$, un moteur ou électrolyseur ne peut pas fonctionner : le courant est bloqué.)*

### 2. Bilan de puissance et rendement global
En multipliant la loi des mailles par l'intensité $I$ :
$$\underbrace{\sum E_i\,I}_{\mathcal{P}_{\text{totale fournie}}} = \underbrace{\sum E'_j\,I}_{\mathcal{P}_{\text{utile (non thermique)}}} + \underbrace{\left(\sum R_k + \sum r_i + \sum r'_j\right) I^{2}}_{\mathcal{P}_{\text{Joule totale}}}$$
- Le **rendement global du circuit** (ratio entre la puissance utile transformée par les récepteurs actifs et la puissance totale fournie par les générateurs) vaut :
$$\eta_{\text{global}} = \dfrac{\mathcal{P}_{\text{utile}}}{\mathcal{P}_{\text{totale}}} = \dfrac{\sum E'_j}{\sum E_i}$$
- **Moteur bloqué** ($E' = 0$) : toute la puissance est convertie en chaleur par effet Joule ($\mathcal{P}_J = R_{\text{tot}} I^{2}$), d'où le risque de **surchauffe et d'incendie**.

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Circuit simple avec générateur et résistance
Un générateur ($E = 9{,}0\,\text{V}$, $r = 1{,}0\,\Omega$) alimente une résistance $R = 8{,}0\,\Omega$.
1. Calculer l'intensité $I$ par la loi de Pouillet.
2. Faire le bilan des puissances ($\mathcal{P}_{\text{tot}}$, $\mathcal{P}_{J,R}$, $\mathcal{P}_{J,r}$).

### Niveau 2 : Circuit avec électrolyseur
On branche en série une batterie ($E = 12\,\text{V}$, $r = 0{,}5\,\Omega$), un résistor $R = 1{,}5\,\Omega$ et un électrolyseur ($E' = 4{,}0\,\text{V}$, $r' = 2{,}0\,\Omega$).
1. Calculer l'intensité $I$ du courant.
2. Calculer le rendement global du circuit $\eta_{\text{global}}$.

### Niveau 3 : Blocage mécanique d'un moteur
Un moteur ($E' = 6{,}0\,\text{V}$, $r' = 2{,}0\,\Omega$) est alimenté par un générateur ($E = 12\,\text{V}$, $r = 1{,}0\,\Omega$).
1. Calculer le courant $I_1$ en fonctionnement normal et la puissance Joule dans le moteur.
2. On bloque accidentellement l'arbre du moteur ($E' = 0$). Calculer le nouveau courant $I_2$ et la puissance Joule dissipée dans le moteur. Conclure.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
1. $I = \dfrac{9{,}0}{8{,}0 + 1{,}0} = \mathbf{1{,}0\,\text{A}}$.
2. $\mathcal{P}_{\text{tot}} = 9{,}0\,\text{W}$ · $\mathcal{P}_{J,R} = 8{,}0\,\text{W}$ · $\mathcal{P}_{J,r} = 1{,}0\,\text{W}$ ($8 + 1 = 9\,\text{W}$).

#### Niveau 2
1. $I = \dfrac{12 - 4{,}0}{0{,}5 + 1{,}5 + 2{,}0} = \dfrac{8{,}0}{4{,}0} = \mathbf{2{,}0\,\text{A}}$.
2. $\eta_{\text{global}} = \dfrac{E'}{E} = \dfrac{4{,}0}{12} \approx \mathbf{33{,}3\,\%}$.

#### Niveau 3
1. $I_1 = \dfrac{12 - 6}{1 + 2} = \mathbf{2{,}0\,\text{A}}$ · $\mathcal{P}_{J1} = 2 \times 2^{2} = \mathbf{8{,}0\,\text{W}}$.
2. $I_2 = \dfrac{12}{1 + 2} = \mathbf{4{,}0\,\text{A}}$ · $\mathcal{P}_{J2} = 2 \times 4^{2} = \mathbf{32\,\text{W}}$ (**quadruplée** → risque de griller le moteur).

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Installation d'éclairage + pompe — Barème analytique sur 20 points)
Une installation solaire simplifiée comporte un générateur continu ($E = 24\,\text{V}$, $r = 1{,}0\,\Omega$) branché en série avec des câbles de résistance totale $R_c = 1{,}0\,\Omega$ et une pompe électrique ($E' = 16\,\text{V}$, $r' = 2{,}0\,\Omega$). L'installation fonctionne pendant $\Delta t = 30\,\text{min}$ ($1\,800\,\text{s}$).

**Questions :**
1. Calculer l'intensité $I$ du courant qui circule dans le circuit en utilisant la loi de Pouillet. *(4 pts)*
2. Calculer la tension aux bornes du générateur $U_G$ et la tension aux bornes de la pompe $U_P$. *(4 pts)*
3. Dresser le bilan complet des puissances ($\mathcal{P}_{\text{tot}}$, $\mathcal{P}_{\text{utile}}$, $\mathcal{P}_{J,G}$, $\mathcal{P}_{J,c}$, $\mathcal{P}_{J,P}$) et vérifier leur conservation. *(5 pts)*
4. Calculer l'énergie électrique totale $W_{\text{tot}}$ fournie pendant $30\,\text{min}$ (en $\text{kJ}$). *(4 pts)*
5. Calculer le rendement global de l'installation $\eta_{\text{global}}$. *(3 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $I = \dfrac{E - E'}{r + R_c + r'} = \dfrac{24 - 16}{1{,}0 + 1{,}0 + 2{,}0} = \dfrac{8}{4} = \mathbf{2{,}0\,\text{A}}$ | **4 pts** |
| **Q2** | $U_G = 24 - 1{,}0 \times 2{,}0 = \mathbf{22\,\text{V}}$ ; $U_P = 16 + 2{,}0 \times 2{,}0 = \mathbf{20\,\text{V}}$ *(chute dans câbles : $2\,\text{V}$)* | **4 pts** |
| **Q3** | $\mathcal{P}_{\text{tot}} = 24 \times 2 = \mathbf{48\,\text{W}}$ ; $\mathcal{P}_u = 16 \times 2 = \mathbf{32\,\text{W}}$ ; $\mathcal{P}_{J,G} = 4\,\text{W}$ ; $\mathcal{P}_{J,c} = 4\,\text{W}$ ; $\mathcal{P}_{J,P} = 8\,\text{W}$ ; vérif. : $32 + 4 + 4 + 8 = 48\,\text{W}$ | **5 pts** |
| **Q4** | $W_{\text{tot}} = \mathcal{P}_{\text{tot}} \times \Delta t = 48 \times 1\,800 = 86\,400\,\text{J} = \mathbf{86{,}4\,\text{kJ}}$ | **4 pts** |
| **Q5** | $\eta_{\text{global}} = \dfrac{32}{48} = \dfrac{16}{24} \approx \mathbf{66{,}7\,\%}$ | **3 pts** |
| **TOTAL** | **Note sur 20 (loi de Pouillet, bilan énergétique et rendement global)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Que permet de calculer la loi de Pouillet dans un circuit série ?  
A. La résistance · B. L'intensité $I$ du courant · C. La masse · D. Le volume  
*Réponse :* **B** — $I = (\sum E - \sum E') / \sum R_{\text{tot}}$.

**Question 2 :** À quelle condition un récepteur actif de f.c.é.m. $E'$ peut-il fonctionner ?  
A. $E > E'$ · B. $E < E'$ · C. $E = 0$ · D. $R = 0$  
*Réponse :* **A** — Sinon aucun courant utile ne circule.

**Question 3 :** Que se passe-t-il pour la f.c.é.m. $E'$ d'un moteur électrique lorsqu'on bloque son axe ?  
A. Elle double · B. Elle s'annule ($E' = 0$) · C. Elle reste constante · D. Elle devient infinie  
*Réponse :* **B** — Le moteur se comporte comme une simple résistance $r'$.

**Question 4 :** Dans un circuit série avec un générateur $E$ et un récepteur $E'$, le rendement global vaut :  
A. $\dfrac{E}{E}'$ · B. $E'/E$ · C. $\dfrac{r}{r}'$ · D. $E \times E'$  
*Réponse :* **B** — Ratio des puissances utile et totale.

**Question 5 :** Quelle grandeur est **toujours conservée** dans un circuit électrique ?  
A. La tension · B. La puissance électrique (et l'énergie) · C. La résistance · D. La température  
*Réponse :* **B** — $\mathcal{P}_{\text{fournie}} = \mathcal{P}_{\text{utile}} + \mathcal{P}_{\text{Joule}}$.

**Question 6 :** Pourquoi transporte-t-on l'électricité sous très haute tension ?  
A. Pour augmenter $I$ · B. Pour diminuer $I$ et réduire les pertes Joule $R I^{2}$ · C. Pour refroidir les pylônes · D. Pour augmenter $R$  
*Réponse :* **B** — À puissance égale, réduire $I$ divise fortement $R I^{2}$.

**Question 7 :** La chute de tension dans un câble de résistance $R_c$ parcouru par $I$ vaut :  
A. $R_c / I$ · B. $R_c \cdot I$ · C. $R_c \cdot I^{2}$ · D. $I / R_c$  
*Réponse :* **B** — Loi d'Ohm.

**Question 8 :** L'énergie dissipée par effet Joule pendant $\Delta t$ dans une résistance totale $R_t$ s'écrit :  
A. $R_t I \Delta t$ · B. $R_t I^{2} \Delta t$ · C. $R_t^{2} I \Delta t$ · D. $R_t I^{2} / \Delta t$  
*Réponse :* **B** — En joules ($\text{J}$).
