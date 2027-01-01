# SÉQUENCE 17 : MOUVEMENT D'UNE PARTICULE SOUMISE À UNE FORCE CONSTANTE

**Discipline :** Physique-Chimie  
**Classe :** Terminale C-SI (Tle C-SI) – Lycée  
**Trimestre :** 2e Trimestre *(Semaine 14)*  
**Thème :** Mécanique & Électrostatique — Projectile dans $\vec{g}$ uniforme (portée, flèche), particule chargée dans $\vec{E}$ uniforme (déflexion électrostatique)  
**Programme officiel :** IPN Gabon / IGS (2026–2027)  

---

## I. FICHE PÉDAGOGIQUE OFFICIELLE (Format PPO / IPN Gabon — Lycée)

**Objectifs spécifiques :**
- Établir les **équations horaires** et l'**équation cartésienne parabolique** d'un projectile dans le champ de pesanteur $\vec{g}$ uniforme.
- Calculer la **flèche** (hauteur maximale) et la **portée horizontale** $x_P = \dfrac{v_0^{2}\sin(2\alpha)}{g}$.
- Étudier la **déflexion électrostatique** d'un faisceau d'électrons dans un champ uniforme $\vec{E}$ (analogie complète avec $\vec{g}$).

| ÉTAPES & DURÉE | ACTIVITÉS DE L'ENSEIGNANT(E) | ACTIVITÉS DE L'APPRENANT(E) | TRACE ÉCRITE / SAVOIRS ESSENTIELS |
| :--- | :-v-- | :--- | :--- |
| **1. Rappel & Mise en situation** *(15 min)* | • Rappelle la 2e loi de Newton (Séquence 10).<br>• Pose la question : *« Sous quel angle faut-il lancer un ballon ou un javelot pour atteindre la distance maximale ? »* | • Émettent l'hypothèse de **$45^\circ$**, confirmée par $\sin(2\alpha) = 1$. | **Introduction : Force constante**<br>• Un corps soumis à une force constante $\vec{F}$ a une **accélération constante** $\vec{a} = \dfrac{\vec{F}}{m}$ et une trajectoire **plane parabolique**. |
| **2. Activités d'apprentissage** *(50 min)* | • **Activité 1 (Projectile dans $\vec{g}$) :** Intègre $\vec{a} = \vec{g}$ $\to x(t) = v_0\cos\alpha \cdot t$ et $y(t) = -\dfrac{1}{2}gt^{2} + v_0\sin\alpha \cdot t$.<br>• **Activité 2 (Flèche & Portée) :** Établit $y_S = \dfrac{v_0^{2}\sin^{2}\alpha}{2g}$ et $x_P = \dfrac{v_0^{2}\sin(2\alpha)}{g}$.<br>• **Activité 3 (Champ $\vec{E}$ uniforme) :** Montre la déviation $y_s = \dfrac{|q|E\,\ell^{2}}{2m v_0^{2}}$ puis la trajectoire rectiligne en sortie de plaques. | • Éliminent $t$ pour obtenir $y(x)$.<br>• Calculent la déflexion $Y$ sur un écran placé à la distance $D$. | **Formules du projectile :**<br>• $y(x) = -\dfrac{g}{2v_0^{2}\cos^{2}\alpha}x^{2} + x\tan\alpha$.<br>• **Flèche :** $h = \dfrac{v_0^{2}\sin^{2}\alpha}{2g}$.<br>• **Portée :** $x_P = \dfrac{v_0^{2}\sin(2\alpha)}{g}$ (max à **$45^\circ$**). |
| **3. Synthèse & Trace écrite** *(25 min)* | • Fait le parallèle entre $\vec{a} = \vec{g}$ (projectile) et $\vec{a} = \dfrac{q}{m}\vec{E}$ (particule chargée dans un condensateur plan). | • Recopient le tableau d'analogie et la formule de déflexion $Y$. | **Déflexion sur écran (oscilloscope) :**<br>• $Y = \dfrac{|q|\,\ell\,D}{m\,v_0^{2}\,d}\,U$ ($\propto U$). |
| **4. Évaluation formative** *(30 min)* | • Propose un exercice de lancer de ballon au-dessus d'un filet puis de déviation d'un électron. | • Vérifient si le ballon passe le filet et calculent $Y$. | Correction commentée au tableau. |

---

## II. COURS STRUCTURÉ POUR L'ÉLÈVE

### 1. Projectile dans le champ de pesanteur uniforme $\vec{g}$
Un projectile lancé depuis $O(0,0)$ avec $\vec{v}_0$ faisant un angle $\alpha$ avec l'horizontale ($Ox$) subit uniquement $\vec{P} = m\vec{g}$ :
$$\vec{a} = \vec{g} \implies \begin{cases} x(t) = (v_0\cos\alpha)\,t \\ y(t) = -\dfrac{1}{2}\,g\,t^{2} + (v_0\sin\alpha)\,t \end{cases}$$
- **Équation de trajectoire (parabole) :**
$$y(x) = -\dfrac{g}{2\,v_0^{2}\cos^{2}\alpha}\,x^{2} + x\tan\alpha$$
- **Flèche (altitude max) :** $y_S = \dfrac{v_0^{2}\sin^{2}\alpha}{2\,g}$ · **Portée ($y=0$) :** $x_P = \dfrac{v_0^{2}\sin(2\alpha)}{g}$ (maximale pour **$\alpha = 45^\circ$**).

### 2. Particule chargée dans un champ électrique uniforme $\vec{E}$
Un électron ($q = -e$) entre horizontalement ($\vec{v}_0 = v_0\vec{i}$) entre deux plaques de longueur $\ell$, distantes de $d$, soumises à une tension $U$ ($E = \dfrac{U}{d}$).
- **Trajectoire entre les plaques (parabolique) :** $y(x) = \dfrac{e\,U}{2\,m\,d\,v_0^{2}}\,x^{2}$.
- **En sortie des plaques ($x > \ell$) :** la particule n'est plus soumise à $\vec{E}$ $\Rightarrow$ mouvement **rectiligne uniforme** (principe d'inertie) jusqu'à l'écran situé à la distance $D$ du centre des plaques : **$Y = \dfrac{e\,\ell\,D}{m\,d\,v_0^{2}}\,U$**.

---

## III. TRAVAUX DIRIGÉS PROGRESSIFS (TD) — [Palier Essentiel]

### Niveau 1 : Portée et flèche
Un ballon est tiré depuis le sol avec $v_0 = 20\,\text{m/s}$ sous un angle $\alpha = 30^\circ$ ($g = 10\,\text{m/s}^{2}$). Calculer la flèche $y_S$ et la portée horizontale $x_P$.

### Niveau 2 : Angle de portée maximale
Pour $v_0 = 20\,\text{m/s}$, quel angle $\alpha$ donne la portée maximale ? Calculer cette portée maximale.

### Niveau 3 : Déviation d'électrons
Expliquer pourquoi la déviation $Y$ sur l'écran d'un oscilloscope est directement proportionnelle à la tension $U$ appliquée aux plaques de déviation.

---

### Solutions détaillées des Travaux Dirigés

#### Niveau 1
$y_S = \dfrac{20^{2} \times (0{,}5)^{2}}{2 \times 10} = \mathbf{5{,}0\,\text{m}}$ · $x_P = \dfrac{20^{2} \times \sin 60^\circ}{10} = 40 \times 0{,}866 \approx \mathbf{34{,}6\,\text{m}}$.

#### Niveau 2
$\sin(2\alpha) = 1 \Rightarrow \alpha = \mathbf{45^\circ}$ · $x_{P,\max} = \dfrac{400}{10} = \mathbf{40\,\text{m}}$.

#### Niveau 3
$Y = \left(\dfrac{e\,\ell\,D}{m\,d\,v_0^{2}}\right) U = k\,U$ où $k$ est une constante géométrique et cinématique : l'oscilloscope est donc un **voltmètre lumineux** linéaire.

---

## IV. PROBLÈME DE SYNTHÈSE & QCM — [Palier Confort]

### Problème de synthèse (Déflexion électrostatique dans un tube cathodique — Barème analytique sur 20 points)
Un électron ($m = 9{,}1 \times 10^{-31}\,\text{kg}$, $q = -e = -1{,}6 \times 10^{-19}\,\text{C}$) pénètre en $O$ avec une vitesse horizontale $\vec{v}_0$ ($v_0 = 2{,}0 \times 10^{7}\,\text{m/s}$) entre deux plaques horizontales de longueur $\ell = 6{,}0\,\text{cm}$, distantes de $d = 2{,}0\,\text{cm}$, soumises à une tension $U = 100\,\text{V}$ (plaque supérieure positive).

**Questions :**
1. Donner la direction, le sens et la norme du vecteur champ $\vec{E}$ et de la force électrique $\vec{F}$ subie par l'électron. *(4 pts)*
2. Établir les équations horaires $x(t)$ et $y(t)$ de l'électron entre les plaques (axe $Oy$ vers le haut). *(4 pts)*
3. Établir l'équation cartésienne $y(x)$ de la trajectoire entre les plaques. *(4 pts)*
4. Calculer l'ordonnée $y_S$ de l'électron à la sortie des plaques ($x = \ell$). *(4 pts)*
5. Vérifier que l'électron ne touche pas la plaque supérieure ($y_S < \dfrac{d}{2}$) et qualifier son mouvement après la sortie des plaques. *(4 pts)*

#### Barème analytique et éléments de corrigé (20 points)
| Question | Éléments de réponse attendus | Points |
| :--- | :--- | :---: |
| **Q1** | $\vec{E}$ vertical **vers le bas**, $E = \dfrac{100}{0{,}020} = \mathbf{5\,000\,\text{V/m}}$ ; $\vec{F} = -e\vec{E}$ vertical **vers le haut**, $F = \mathbf{8{,}0 \times 10^{-16}\,\text{N}}$ | **4 pts** |
| **Q2** | $x(t) = v_0\,t$ ; $y(t) = \dfrac{e\,E}{2\,m}\,t^{2}$ | **4 pts** |
| **Q3** | $y(x) = \dfrac{e\,E}{2\,m\,v_0^{2}}\,x^{2}$ (**parabole**) | **4 pts** |
| **Q4** | $y_S = \dfrac{1{,}6 \times 10^{-19} \times 5\,000}{2 \times 9{,}1 \times 10^{-31} \times (2{,}0 \times 10^{7})^{2}} \times (0{,}060)^{2} \approx \mathbf{3{,}96 \times 10^{-3}\,\text{m}}$ ($3{,}96\,\text{mm}$) | **4 pts** |
| **Q5** | $3{,}96\,\text{mm} < 10\,\text{mm}$ ($\dfrac{d}{2}$) : il sort sans heurter la plaque ; ensuite mouvement **rectiligne uniforme** | **4 pts** |
| **TOTAL** | **Note sur 20 (déflexion électrostatique et mouvement parabolique)** | **20 pts** |

---

### Mini-Quiz interactif (8 questions QCM)

**Question 1 :** Quelle est la nature de la trajectoire d'un projectile lancé obliquement dans $\vec{g}$ uniforme (air négligé) ?  
A. Rectiligne · B. Circulaire · C. Parabolique · D. Sinusoïdale  
*Réponse :* **C** — $\vec{a} = \vec{g}$ constante.

**Question 2 :** Pour un lancement depuis le sol, quel angle $\alpha$ maximise la portée horizontale ?  
A. $30^\circ$ · B. $45^\circ$ · C. $60^\circ$ · D. $90^\circ$  
*Réponse :* **B** — Car $\sin(2 \times 45^\circ) = 1$.

**Question 3 :** La composante horizontale $v_x$ de la vitesse d'un projectile dans le vide est :  
A. Croissante · B. Décroissante · C. Constante ($v_0\cos\alpha$) · D. Nulle  
*Réponse :* **C** — Aucune force horizontale n'agit.

**Question 4 :** Quel est le mouvement d'un électron juste après sa sortie d'un condensateur plan ?  
A. Parabolique · B. Rectiligne uniforme · C. Circulaire · D. Arrêté  
*Réponse :* **B** — Principe d'inertie ($\vec{E} = \vec{0}$).

**Question 5 :** Quelle force s'exerce sur une particule de charge $q$ dans un champ uniforme $\vec{E}$ ?  
A. $q\,\vec{v}\wedge\vec{E}$ · B. $q\,\vec{E}$ · C. $m\,\vec{E}$ · D. $\dfrac{E}{q}$  
*Réponse :* **B** — Force constante indépendante de la vitesse.

**Question 6 :** L'expression de la flèche (hauteur maximale) d'un projectile est :  
A. $v_0^{2}\sin^{2}\alpha / (2g)$ · B. $v_0^{2}\sin(2\alpha) / g$ · C. $v_0/g$ · D. $g\,v_0$  
*Réponse :* **A** — Obtenue lorsque $v_y = 0$.

**Question 7 :** Entre deux plaques horizontales (plaque haute $+$), un électron est dévié :  
A. Vers le bas · B. Vers le haut · C. Tout droit · D. En arrière  
*Réponse :* **B** — Attiré par la plaque positive.

**Question 8 :** La déviation $Y$ sur un écran d'oscilloscope est proportionnelle à :  
A. $U$ · B. $U^{2}$ · C. $\dfrac{1}{U}$ · D. $\sqrt{U}$  
*Réponse :* **A** — Propriété exploitée pour mesurer des tensions.
