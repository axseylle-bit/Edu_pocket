# SÉQUENCE 47 : SIMILITUDES PLANES DIRECTES (PARTIE C : COMPOSÉE, RÉCIPROQUE, DÉCOMPOSITION)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 6 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer la composée $s_2 \circ s_1$** de deux similitudes directes (rapport $k_1 k_2$, angle $\theta_1 + \theta_2$, recherche du centre).
2. **Déterminer la réciproque $s^{-1}$** d'une similitude directe et **décomposer** une similitude directe.

---

## I. Activité préparatoire
Soient $s_1 : z' = 2i z + 1$ et $s_2 : z' = \dfrac{1}{2}z - 3i$.
1. Calculer l'écriture complexe de $s_2 \circ s_1$ et celle de $s_1^{-1}$.
2. Vérifier que le rapport de $s_2 \circ s_1$ est $k_1 k_2 = 1$ et que $s_2 \circ s_1$ est une rotation.

---

## II. Cours structuré et Savoirs fondamentaux

- **Structure de groupe :** L'ensemble des similitudes directes du plan muni de la composition $\circ$ est un groupe (non commutatif en général).
- **Composée :** Si $s_1$ ($z' = a_1 z + b_1$) et $s_2$ ($z' = a_2 z + b_2$), alors $s_2 \circ s_1$ a pour écriture $z'' = (a_2 a_1)z + (a_2 b_1 + b_2)$ :
  - rapport $k = k_1 k_2$, angle $\theta \equiv \theta_1 + \theta_2\;[2\pi]$.
  - Si $a_1 a_2 = 1$, c'est une **translation** (ou $\text{Id}$).
  - Si $s_1$ et $s_2$ ont le **même centre $\Omega$**, alors $s_2 \circ s_1 = s_1 \circ s_2$ (centre $\Omega$, rapport $k_1 k_2$, angle $\theta_1 + \theta_2$).
- **Réciproque :** La réciproque de $s(\Omega, k, \theta)$ est $s^{-1}\left(\Omega, \dfrac{1}{k}, -\theta\right)$ (analytiquement $z = \dfrac{1}{a}z' - \dfrac{b}{a}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Composée et triangle rectangle
Soit $s_1 = r\left(A, \dfrac{\pi}{2}\right)$ et $s_2 = h(B, 2)$ avec $A(1 ; 0)$ et $B(0 ; 1)$.
Déterminer l'écriture complexe et le centre $\Omega$ de $f = s_2 \circ s_1$.

**Corrigé :**
- $s_1$ : $z_1 - 1 = i(z - 1) \Leftrightarrow z_1 = iz + 1 - i$.
- $s_2$ : $z' - i = 2(z_1 - i) \Leftrightarrow z' = 2z_1 - i$.
- $f = s_2 \circ s_1$ : $z' = 2(iz + 1 - i) - i = 2iz + 2 - 3i$.
C'est une similitude directe de rapport $k = |2i| = 2$ et d'angle $\theta = \dfrac{\pi}{2}\;[2\pi]$.
Centre $\Omega$ : $\omega = \dfrac{2 - 3i}{1 - 2i} = \dfrac{(2 - 3i)(1 + 2i)}{1 + 4} = \dfrac{2 + 4i - 3i + 6}{5} = \dfrac{8 + i}{5}$, soit $\Omega\left(\dfrac{8}{5} ; \dfrac{1}{5}\right)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La composée de deux similitudes directes de rapports $3$ et $\dfrac{1}{3}$ et d'angles $\dfrac{\pi}{4}$ et $-\dfrac{\pi}{4}$ est :  
A. Une homothétie  
B. Une translation (ou $\text{Id}$)  
C. Une rotation d'angle $\dfrac{\pi}{2}$  
D. Une symétrie glissée  
*Réponse correcte :* B — *Explication :* $k = 3 \times \dfrac{1}{3} = 1$ et $\theta = \dfrac{\pi}{4} - \dfrac{\pi}{4} = 0$, donc $a_1 a_2 = 1$.

**Question 2 :** L'écriture complexe de la réciproque de $z' = 2iz + 4$ est :  
A. $z = -\dfrac{i}{2}z' + 2i$  
B. $z = \dfrac{1}{2i}z' + 4$  
C. $z = -2iz' - 4$  
D. $z = \dfrac{i}{2}z' - 2i$  
*Réponse correcte :* A — *Explication :* $2iz = z' - 4 \Rightarrow z = \dfrac{z' - 4}{2i} = -\dfrac{i}{2}(z' - 4) = -\dfrac{i}{2}z' + 2i$.
