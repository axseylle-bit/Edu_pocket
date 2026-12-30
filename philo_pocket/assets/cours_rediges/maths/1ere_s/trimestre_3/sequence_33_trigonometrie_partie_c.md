# SÉQUENCE 33 : TRIGONOMÉTRIE (PARTIE C : TRANSFORMATIONS SOMMES-PRODUITS ET TANGENTE)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Transformer un produit en somme** et une **somme en produit** de sinus ou de cosinus.
2. **Maîtriser la fonction tangente** et les formules d'addition et de duplication pour $\tan(a \pm b)$ et $\tan(2a)$.
3. **Factoriser des expressions trigonométriques** pour résoudre des équations.

---

## I. Activité préparatoire
1. Additionner et soustraire les formules $\cos(a + b)$ et $\cos(a - b)$. Que obtient-on pour $\cos a \cos b$ et $\sin a \sin b$ ?
2. En posant $p = a + b$ et $q = a - b$, exprimer $a$ et $b$ en fonction de $p$ et $q$, puis en déduire une factorisation de $\cos p + \cos q$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Transformation de produits en sommes
Pour tous réels $a$ et $b$ :
- $\cos a \cos b = \dfrac{1}{2}[\cos(a + b) + \cos(a - b)]$
- $\sin a \sin b = \dfrac{1}{2}[\cos(a - b) - \cos(a + b)]$
- $\sin a \cos b = \dfrac{1}{2}[\sin(a + b) + \sin(a - b)]$

### 2. Transformation de sommes en produits
Pour tous réels $p$ et $q$ :
- $\cos p + \cos q = 2\cos\left(\dfrac{p + q}{2}\right)\cos\left(\dfrac{p - q}{2}\right)$
- $\cos p - \cos q = -2\sin\left(\dfrac{p + q}{2}\right)\sin\left(\dfrac{p - q}{2}\right)$
- $\sin p + \sin q = 2\sin\left(\dfrac{p + q}{2}\right)\cos\left(\dfrac{p - q}{2}\right)$
- $\sin p - \sin q = 2\sin\left(\dfrac{p - q}{2}\right)\cos\left(\dfrac{p + q}{2}\right)$

### 3. Formules avec la tangente
Pour $x \neq \dfrac{\pi}{2} + k\pi$, $\tan x = \dfrac{\sin x}{\cos x}$ et $1 + \tan^{2} x = \dfrac{1}{\cos^{2} x}$.  
Sous réserve d'existence :
$$\tan(a + b) = \dfrac{\tan a + \tan b}{1 - \tan a \tan b} \quad ; \quad \tan(a - b) = \dfrac{\tan a - \tan b}{1 + \tan a \tan b} \quad ; \quad \tan(2a) = \dfrac{2\tan a}{1 - \tan^{2} a}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Factoriser $S(x) = \sin(3x) + \sin(x)$ et résoudre $S(x) = 0$ sur $[0 ; \pi]$.  
**Corrigé :**
$$S(x) = 2\sin\left(\dfrac{3x + x}{2}\right)\cos\left(\dfrac{3x - x}{2}\right) = 2\sin(2x)\cos x$$
$S(x) = 0 \Leftrightarrow \sin(2x) = 0$ ou $\cos x = 0$.  
Sur $[0 ; \pi]$ : $\sin(2x) = 0 \Rightarrow 2x \in \{0 ; \pi ; 2\pi\} \Rightarrow x \in \left\{0 ; \dfrac{\pi}{2} ; \pi\right\}$, et $\cos x = 0 \Rightarrow x = \dfrac{\pi}{2}$.  
Donc $S = \left\{0 ; \dfrac{\pi}{2} ; \pi\right\}$.

**Exercice 2 :** Sachant que $\tan a = 2$, calculer $\tan(2a)$.  
**Corrigé :** $\tan(2a) = \dfrac{2 \times 2}{1 - 2^{2}} = \dfrac{4}{-3} = -\dfrac{4}{3}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\cos p + \cos q$ est égal à :  
A. $2\cos\left(\dfrac{p + q}{2}\right)\cos\left(\dfrac{p - q}{2}\right)$  
B. $2\sin\left(\dfrac{p + q}{2}\right)\sin\left(\dfrac{p - q}{2}\right)$  
C. $-2\sin\left(\dfrac{p + q}{2}\right)\sin\left(\dfrac{p - q}{2}\right)$  
D. $\cos(p + q)$  
*Réponse correcte :* A — Formule de transformation somme-produit du cosinus.

**Question 2 :** $\sin(3x) - \sin(x)$ vaut :  
A. $2\sin(x)\cos(2x)$  
B. $2\sin(2x)\cos(x)$  
C. $-2\sin(x)\cos(2x)$  
D. $\sin(2x)$  
*Réponse correcte :* A — $2\sin\left(\dfrac{3x - x}{2}\right)\cos\left(\dfrac{3x + x}{2}\right) = 2\sin(x)\cos(2x)$.

**Question 3 :** Que vaut $1 + \tan^{2} x$ ?  
A. $\dfrac{1}{\sin^{2} x}$  
B. $\dfrac{1}{\cos^{2} x}$  
C. $\cos^{2} x$  
D. $\dfrac{1}{\tan^{2} x}$  
*Réponse correcte :* B — $1 + \dfrac{\sin^{2} x}{\cos^{2} x} = \dfrac{\cos^{2} x + \sin^{2} x}{\cos^{2} x} = \dfrac{1}{\cos^{2} x}$.

**Question 4 :** Si $\tan a = 1$ et $\tan b = \dfrac{1}{2}$, alors $\tan(a + b)$ vaut :  
A. $\dfrac{3}{2}$  
B. $3$  
C. $1$  
D. $\dfrac{1}{3}$  
*Réponse correcte :* B — $\dfrac{1 + 0{,}5}{1 - 0{,}5} = \dfrac{1{,}5}{0{,}5} = 3$.

**Question 5 :** Que vaut $\cos\left(\dfrac{\pi}{12}\right)\cos\left(\dfrac{5\pi}{12}\right)$ ?  
A. $\dfrac{1}{4}$  
B. $\dfrac{1}{2}$  
C. $\dfrac{\sqrt{3}}{4}$  
D. $0$  
*Réponse correcte :* A — $\dfrac{1}{2}\left[\cos\left(\dfrac{\pi}{2}\right) + \cos\left(-\dfrac{\pi}{3}\right)\right] = \dfrac{1}{2}\left(0 + \dfrac{1}{2}\right) = \dfrac{1}{4}$.

**Question 6 :** La fonction tangente n'est pas définie pour :  
A. $x = 0$  
B. $x = \pi$  
C. $x = \dfrac{\pi}{2}$  
D. $x = \dfrac{\pi}{4}$  
*Réponse correcte :* C — $\cos\left(\dfrac{\pi}{2}\right) = 0$, donc le dénominateur s'annule.

**Question 7 :** $\sin a \cos b$ est égal à :  
A. $\dfrac{1}{2}[\sin(a + b) + \sin(a - b)]$  
B. $\dfrac{1}{2}[\cos(a + b) + \cos(a - b)]$  
C. $\dfrac{1}{2}[\sin(a + b) - \sin(a - b)]$  
D. $\sin(a + b)$  
*Réponse correcte :* A — Formule de transformation produit-somme.

**Question 8 :** La valeur de $\tan\left(\dfrac{\pi}{4}\right)$ est :  
A. $0$  
B. $\dfrac{\sqrt{2}}{2}$  
C. $1$  
D. $\sqrt{3}$  
*Réponse correcte :* C — $\sin\left(\dfrac{\pi}{4}\right) = \cos\left(\dfrac{\pi}{4}\right) = \dfrac{\sqrt{2}}{2}$.
