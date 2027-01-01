# TP 7 : ÉCRITURES COMPLEXES DES TRANSFORMATIONS DU PLAN

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 11 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Écrire l'expression complexe $z' = f(z)$** d'une translation, d'une homothétie, d'une rotation et d'une réflexion par rapport à $(Ox)$ ou $(Oy)$.
2. **Reconnaître la nature et les éléments caractéristiques** d'une transformation donnée par $z' = az + b$ ($a \in \mathbb{C}^{*}$, $b \in \mathbb{C}$).

---

## I. Activité préparatoire
On considère la transformation $f$ du plan complexe qui à tout point $M(z)$ associe $M'(z')$ tel que $z' = iz + 1 - i$.
1. Résoudre l'équation $z = iz + 1 - i$ pour trouver le point invariant $\Omega(\omega)$.
2. Exprimer $z' - \omega$ en fonction de $z - \omega$, puis reconnaître la nature de $f$.

---

## II. Formulaire des écritures complexes

| Transformation | Éléments caractéristiques | Écriture complexe |
| :--- | :--- | :--- |
| **Translation** | Vecteur $\vec{u}$ d'affixe $b$ | $z' = z + b$ |
| **Homothétie** | Centre $\Omega(\omega)$, rapport $k \in \mathbb{R}^{*}$ | $z' - \omega = k(z - \omega)$ |
| **Rotation** | Centre $\Omega(\omega)$, angle $\theta$ | $z' - \omega = e^{i\theta}(z - \omega)$ |
| **Réflexion d'axe $(Ox)$** | Axe réel | $z' = \overline{z}$ |
| **Réflexion d'axe $(Oy)$** | Axe imaginaire | $z' = -\overline{z}$ |

**Reconnaissance de $z' = az + b$ ($a \in \mathbb{C}^{*}$) :**
- Si **$a = 1$** : translation de vecteur d'affixe $b$.
- Si **$a \neq 1$** : il existe un unique point invariant $\Omega$ d'affixe $\omega = \dfrac{b}{1 - a}$, et $z' - \omega = a(z - \omega)$ :
  - Si $a \in \mathbb{R}^{*} \setminus \{1\}$ : homothétie de centre $\Omega$ et de rapport $k = a$.
  - Si $|a| = 1$ ($a = e^{i\theta} \neq 1$) : rotation de centre $\Omega$ et d'angle $\theta = \arg(a)$.
  - Cas général ($|a| = k \neq 1$, $\arg(a) = \theta$) : similitude directe de centre $\Omega$, rapport $k = |a|$, angle $\theta = \arg(a)$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Identification de transformations
Reconnaître la nature et les éléments caractéristiques des transformations suivantes :
1. $z' = -2z + 6 - 3i$
2. $z' = \dfrac{1 + i\sqrt{3}}{2}z + 1$

**Corrigé :**
1. $a = -2 \in \mathbb{R}^{*} \setminus \{1\}$ : c'est une **homothétie** de rapport $k = -2$.
   Point invariant : $\omega = \dfrac{b}{1 - a} = \dfrac{6 - 3i}{1 - (-2)} = \dfrac{6 - 3i}{3} = 2 - i$. Donc centre $\Omega(2 ; -1)$.
2. $a = \dfrac{1}{2} + i\dfrac{\sqrt{3}}{2} = e^{i\dfrac{\pi}{3}}$, donc $|a| = 1$ et $\arg(a) = \dfrac{\pi}{3}$ : c'est une **rotation** d'angle $\theta = \dfrac{\pi}{3}$.
   Point invariant : $\omega = \dfrac{1}{1 - \left(\dfrac{1}{2} + i\dfrac{\sqrt{3}}{2}\right)} = \dfrac{1}{\dfrac{1}{2} - i\dfrac{\sqrt{3}}{2}} = \dfrac{1}{e^{-i\dfrac{\pi}{3}}} = e^{i\dfrac{\pi}{3}} = \dfrac{1}{2} + i\dfrac{\sqrt{3}}{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La transformation d'écriture complexe $z' = -z + 4i$ est :  
A. Une translation  
B. Une symétrie centrale de centre $\Omega(0 ; 2)$  
C. Une rotation d'angle $\dfrac{\pi}{2}$  
D. Une réflexion  
*Réponse correcte :* B — *Explication :* $a = -1 = e^{i\pi}$ (homothétie de rapport $-1$ ou rotation d'angle $\pi$, soit symétrie centrale) de centre $\omega = \dfrac{4i}{1 - (-1)} = 2i$.

**Question 2 :** L'écriture complexe de la rotation de centre $O$ et d'angle $-\dfrac{\pi}{2}$ est :  
A. $z' = iz$  
B. $z' = -iz$  
C. $z' = -z$  
D. $z' = \overline{z}$  
*Réponse correcte :* B — *Explication :* $e^{-i\dfrac{\pi}{2}} = -i$.
