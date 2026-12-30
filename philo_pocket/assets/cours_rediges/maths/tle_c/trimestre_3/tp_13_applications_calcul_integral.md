# TP 13 : APPLICATIONS DU CALCUL INTÉGRAL (VOLUMES, INERTIE, VALEUR EFFICACE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 9 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Calculer le volume d'un solide** par intégration de l'aire de sa section ou par rotation autour de $(Ox)$ ($V = \pi \displaystyle\int_{a}^{b} [f(x)]^{2}\,dx$).
2. **Déterminer le centre d'inertie $G(x_G ; y_G)$** d'une plaque homogène et le moment d'inertie.
3. **Calculer la valeur efficace** d'un signal périodique en électricité ($I_{\text{eff}} = \sqrt{\dfrac{1}{T}\displaystyle\int_{0}^{T} [i(t)]^{2}\,dt}$).

---

## I. Activité préparatoire
Un courant alternatif sinusoïdal a pour intensité $i(t) = I_{\max}\sin(\omega t)$ de période $T = \dfrac{2\pi}{\omega}$.
En utilisant $\sin^{2}(\theta) = \dfrac{1 - \cos(2\theta)}{2}$, calculer $\dfrac{1}{T}\displaystyle\int_{0}^{T} [i(t)]^{2}\,dt$, puis $I_{\text{eff}}$.

---

## II. Formulaire des applications

- **Volume d'un solide de révolution (rotation autour de $(Ox)$) :** $V = \pi \displaystyle\int_{a}^{b} [f(x)]^{2}\,dx$.
- **Centre d'inertie $G(x_G ; y_G)$** d'une plaque plane homogène comprise entre $\mathcal{C}_f$ ($f \ge 0$), $(Ox)$ et $x = a, x = b$ (d'aire $\mathcal{A} = \displaystyle\int_{a}^{b} f(x)\,dx$) :
  $$x_G = \dfrac{1}{\mathcal{A}}\int_{a}^{b} x\,f(x)\,dx, \qquad y_G = \dfrac{1}{2\mathcal{A}}\int_{a}^{b} [f(x)]^{2}\,dx$$
- **Intensité efficace d'un signal $T$-périodique $i(t)$ :**
  $$I_{\text{eff}} = \sqrt{\dfrac{1}{T}\int_{0}^{T} [i(t)]^{2}\,dt}$$

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Volume d'un ellipsoïde et valeur efficace
1. Calculer le volume engendré par la rotation autour de $(Ox)$ de la demi-ellipse $y = \dfrac{b}{a}\sqrt{a^{2} - x^{2}}$ ($-a \le x \le a$).
2. Vérifier l'activité préparatoire : $I_{\text{eff}} = \dfrac{I_{\max}}{\sqrt{2}}$.

**Corrigé :**
1. $V = \pi \displaystyle\int_{-a}^{a} \dfrac{b^{2}}{a^{2}}(a^{2} - x^{2})\,dx = 2\pi\dfrac{b^{2}}{a^{2}}\int_{0}^{a} (a^{2} - x^{2})\,dx = 2\pi\dfrac{b^{2}}{a^{2}}\left[a^{2}x - \dfrac{x^{3}}{3}\right]_{0}^{a} = 2\pi\dfrac{b^{2}}{a^{2}} \cdot \dfrac{2a^{3}}{3} = \dfrac{4}{3}\pi a b^{2}$.
2. $\dfrac{1}{T}\displaystyle\int_{0}^{T} I_{\max}^{2}\sin^{2}(\omega t)\,dt = \dfrac{I_{\max}^{2}}{T}\int_{0}^{T} \dfrac{1 - \cos(2\omega t)}{2}\,dt = \dfrac{I_{\max}^{2}}{2T}\left[t - \dfrac{\sin(2\omega t)}{2\omega}\right]_{0}^{T} = \dfrac{I_{\max}^{2}}{2}$ (car $\sin(2\omega T) = \sin(4\pi) = 0$).
   Donc $I_{\text{eff}} = \sqrt{\dfrac{I_{\max}^{2}}{2}} = \dfrac{I_{\max}}{\sqrt{2}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Le volume du cône engendré par $y = \dfrac{R}{h}x$ sur $[0 ; h]$ autour de $(Ox)$ vaut :  
A. $\pi R^{2} h$  
B. $\dfrac{1}{3}\pi R^{2} h$  
C. $\dfrac{1}{2}\pi R^{2} h$  
D. $\dfrac{4}{3}\pi R^{2} h$  
*Réponse correcte :* B — *Explication :* $\pi\displaystyle\int_{0}^{h} \dfrac{R^{2}}{h^{2}}x^{2}\,dx = \dfrac{1}{3}\pi R^{2}h$.

**Question 2 :** L'intensité efficace d'un courant sinusoïdal d'amplitude $I_{\max} = 10\sqrt{2}\text{ A}$ est :  
A. $20\text{ A}$  
B. $10\text{ A}$  
C. $5\text{ A}$  
D. $10\sqrt{2}\text{ A}$  
*Réponse correcte :* B — *Explication :* $\dfrac{10\sqrt{2}}{\sqrt{2}} = 10\text{ A}$.
