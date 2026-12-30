# SÉQUENCE 39 : COURBES PARAMÉTRÉES PLANES (PARTIE A : CINÉMATIQUE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Calculer les vecteurs vitesse $\overrightarrow{V}(t)$ et accélération $\overrightarrow{A}(t)$** d'un mobile de vecteur position $\overrightarrow{OM}(t) = x(t)\vec{i} + y(t)\vec{j}$.
2. **Interpréter cinématiquement** la trajectoire (mouvement uniforme, rectiligne, circulaire, accélération centripète) et déterminer la tangente en un point régulier.

---

## I. Activité préparatoire
Un point $M$ décrit la trajectoire $x(t) = R\cos(\omega t)$, $y(t) = R\sin(\omega t)$ ($R > 0$, $\omega > 0$).
1. Calculer $\overrightarrow{V}(t)$ et sa norme $\|\overrightarrow{V}(t)\|$.
2. Calculer $\overrightarrow{A}(t)$ et montrer que $\overrightarrow{A}(t) = -\omega^{2}\overrightarrow{OM}(t)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Vecteur position :** $\overrightarrow{OM}(t) = x(t)\vec{i} + y(t)\vec{j}$.
- **Vecteur vitesse (vecteur dérivé) :** $\overrightarrow{V}(t) = \dfrac{d\overrightarrow{OM}}{dt} = x'(t)\vec{i} + y'(t)\vec{j}$ (porté par la tangente à la trajectoire si $\overrightarrow{V}(t) \neq \vec{0}$).
- **Vecteur accélération (vecteur dérivé second) :** $\overrightarrow{A}(t) = \dfrac{d\overrightarrow{V}}{dt} = x''(t)\vec{i} + y''(t)\vec{j}$.
- **Propriétés cinématiques :**
  - Si $\|\overrightarrow{V}(t)\|$ est constante (mouvement uniforme), alors $\overrightarrow{V}(t) \cdot \overrightarrow{A}(t) = 0$ ($\overrightarrow{A} \perp \overrightarrow{V}$).
  - Mouvement rectiligne ssi $\overrightarrow{V}(t)$ garde une direction fixe (ou $\det(\overrightarrow{V}, \overrightarrow{A}) = 0$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Mouvement parabolique (balistique)
Un projectile est lancé avec $\begin{cases} x(t) = 20t \\ y(t) = -5t^{2} + 20t \end{cases}$ ($t \ge 0$, en mètres et secondes).
1. Calculer $\overrightarrow{V}(t)$ et $\overrightarrow{A}(t)$.
2. À quel instant $t_S$ le projectile atteint-il son sommet (tangente horizontale) ? Quelle est sa vitesse en $t_S$ ?

**Corrigé :**
1. $\overrightarrow{V}(t) = (20 ; -10t + 20)$ et $\overrightarrow{A}(t) = (0 ; -10)$ (accélération constante verticale vers le bas).
2. Tangente horizontale $\Leftrightarrow y'(t) = 0 \Leftrightarrow -10t + 20 = 0 \Leftrightarrow t_S = 2\text{ s}$.
   Au sommet $M(40 ; 20)$, la vitesse vaut $\overrightarrow{V}(2) = (20 ; 0)$, de norme $20\text{ m}\cdot\text{s}^{-1}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si un mobile a un mouvement circulaire uniforme de rayon $R$, son vecteur accélération $\overrightarrow{A}(t)$ est :  
A. Nul  
B. Colinéaire à $\overrightarrow{V}(t)$  
C. Centripète et orthogonal à $\overrightarrow{V}(t)$  
D. Constant en direction  
*Réponse correcte :* C — *Explication :* $\|\overrightarrow{V}\|$ constante $\Rightarrow \overrightarrow{A} \perp \overrightarrow{V}$, dirigé vers le centre.

**Question 2 :** Si $\overrightarrow{OM}(t) = (3t + 1 ; 4t - 2)$, alors la norme de la vitesse vaut :  
A. $7$  
B. $5$  
C. $\sqrt{7}$  
D. $25$  
*Réponse correcte :* B — *Explication :* $\overrightarrow{V}(t) = (3 ; 4) \Rightarrow \|\overrightarrow{V}\| = \sqrt{3^{2} + 4^{2}} = 5$.
