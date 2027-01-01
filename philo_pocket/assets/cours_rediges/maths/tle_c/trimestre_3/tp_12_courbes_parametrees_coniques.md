# TP 12 : REPRÉSENTATIONS PARAMÉTRIQUES DES CONIQUES

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 8 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Établir et utiliser une représentation paramétrique** d'une ellipse ($\begin{cases} x = a\cos t \\ y = b\sin t \end{cases}$), d'une parabole ($\begin{cases} x = \dfrac{t^{2}}{2p} \\ y = t \end{cases}$) et d'une hyperbole ($\begin{cases} x = \dfrac{a}{\cos t} \\ y = b\tan t \end{cases}$ ou $\text{ch}, \text{sh}$).
2. **Passer d'une représentation paramétrique à l'équation cartésienne** (élimination du paramètre $t$) et réciproquement.

---

## I. Activité préparatoire
On donne la courbe paramétrée $\begin{cases} x(t) = 1 + 4\cos(t) \\ y(t) = -2 + 3\sin(t) \end{cases}$ ($t \in [0 ; 2\pi]$).
1. Exprimer $\cos(t)$ et $\sin(t)$ en fonction de $x$ et $y$.
2. À l'aide de $\cos^{2}(t) + \sin^{2}(t) = 1$, trouver l'équation cartésienne de la courbe et identifier sa nature.

---

## II. Tableau des paramétrages canoniques

| Conique | Équation cartésienne réduite | Représentation paramétrique classique |
| :--- | :--- | :--- |
| **Ellipse** | $\dfrac{x^{2}}{a^{2}} + \dfrac{y^{2}}{b^{2}} = 1$ | $\begin{cases} x(t) = a\cos(t) \\ y(t) = b\sin(t) \end{cases},\quad t \in [0 ; 2\pi[$ |
| **Parabole** | $y^{2} = 2px$ | $\begin{cases} x(t) = \dfrac{t^{2}}{2p} \\ y(t) = t \end{cases},\quad t \in \mathbb{R}$ |
| **Hyperbole** | $\dfrac{x^{2}}{a^{2}} - \dfrac{y^{2}}{b^{2}} = 1$ | $\begin{cases} x(t) = \dfrac{a}{\cos(t)} \\ y(t) = b\tan(t) \end{cases},\quad t \in \left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[ \cup \left]\dfrac{\pi}{2} ; \dfrac{3\pi}{2}\right[$ |

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Reconnaissance et tangente paramétrée
1. Identifier la courbe définie par $\begin{cases} x(t) = \dfrac{2}{\cos t} \\ y(t) = 3\tan t \end{cases}$ pour $t \in \left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$.
2. Donner un vecteur directeur de la tangente au point de paramètre $t = \dfrac{\pi}{4}$.

**Corrigé :**
1. $\dfrac{x}{2} = \dfrac{1}{\cos t}$ et $\dfrac{y}{3} = \tan t$. Or $\dfrac{1}{\cos^{2} t} - \tan^{2} t = 1$, donc :
   $$\dfrac{x^{2}}{4} - \dfrac{y^{2}}{9} = 1$$
   Comme $\cos t > 0$ sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$, $x > 0$ : c'est la **branche droite ($x > 0$) de l'hyperbole** $\dfrac{x^{2}}{4} - \dfrac{y^{2}}{9} = 1$.
2. $x'(t) = \dfrac{2\sin t}{\cos^{2} t}$ et $y'(t) = \dfrac{3}{\cos^{2} t}$.
   En $t = \dfrac{\pi}{4}$ : $x'\left(\dfrac{\pi}{4}\right) = \dfrac{2(\sqrt{2}/2)}{\dfrac{1}{2}} = 2\sqrt{2}$ et $y'\left(\dfrac{\pi}{4}\right) = \dfrac{3}{\dfrac{1}{2}} = 6$.
   La tangente est dirigée par $\overrightarrow{V}\left(2\sqrt{2} ; 6\right)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La courbe paramétrée $x(t) = 5\cos(t)$, $y(t) = 2\sin(t)$ ($t \in \mathbb{R}$) est :  
A. Une parabole  
B. Une hyperbole  
C. Une ellipse de demi-axes $5$ et $2$  
D. Un cercle de rayon $5$  
*Réponse correcte :* C — *Explication :* $\dfrac{x^{2}}{25} + \dfrac{y^{2}}{4} = \cos^{2} t + \sin^{2} t = 1$.

**Question 2 :** L'identité trigonométrique permettant d'éliminer $t$ dans le paramétrage $x = \dfrac{a}{\cos t}$, $y = b\tan t$ est :  
A. $\cos^{2} t + \sin^{2} t = 1$  
B. $\dfrac{1}{\cos^{2} t} - \tan^{2} t = 1$  
C. $\sin(2t) = 2\sin t\cos t$  
D. $\tan t = \dfrac{\sin t}{\cos t}$  
*Réponse correcte :* B — *Explication :* $\dfrac{1}{\cos^{2} t} = 1 + \tan^{2} t \Leftrightarrow \dfrac{1}{\cos^{2} t} - \tan^{2} t = 1$.
