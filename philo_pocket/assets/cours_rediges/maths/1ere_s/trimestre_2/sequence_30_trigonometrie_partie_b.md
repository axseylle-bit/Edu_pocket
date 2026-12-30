# SÉQUENCE 30 : TRIGONOMÉTRIE (PARTIE B : FORMULES D'ADDITION ET DE DUPLICATION)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 11 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître et appliquer les formules d'addition** pour $\cos(a \pm b)$ et $\sin(a \pm b)$.
2. **Utiliser les formules de duplication** ($\cos(2a)$, $\sin(2a)$) et de **linéarisation** ($\cos^{2} a$, $\sin^{2} a$).
3. **Transformer $a\cos x + b\sin x$** sous la forme $R\cos(x - \varphi)$ (ou $R\sin(x + \psi)$).

---

## I. Activité préparatoire
On souhaite calculer la valeur exacte de $\cos\left(\dfrac{\pi}{12}\right)$.
1. Vérifier que $\dfrac{\pi}{12} = \dfrac{\pi}{3} - \dfrac{\pi}{4}$.
2. $\cos\left(\dfrac{\pi}{3} - \dfrac{\pi}{4}\right)$ est-il égal à $\cos\left(\dfrac{\pi}{3}\right) - \cos\left(\dfrac{\pi}{4}\right)$ ? Vérifier avec les valeurs approchées.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Formules d'addition
Pour tous réels $a$ et $b$ :
- $\cos(a + b) = \cos a \cos b - \sin a \sin b$
- $\cos(a - b) = \cos a \cos b + \sin a \sin b$
- $\sin(a + b) = \sin a \cos b + \cos a \sin b$
- $\sin(a - b) = \sin a \cos b - \cos a \sin b$

### 2. Formules de duplication et de linéarisation
En prenant $b = a$ dans les formules d'addition :
- $\sin(2a) = 2\sin a \cos a$
- $\cos(2a) = \cos^{2} a - \sin^{2} a = 2\cos^{2} a - 1 = 1 - 2\sin^{2} a$

On en déduit les **formules de linéarisation** :
$$\cos^{2} a = \dfrac{1 + \cos(2a)}{2} \quad ; \quad \sin^{2} a = \dfrac{1 - \cos(2a)}{2}$$

### 3. Transformation de $a\cos x + b\sin x$
Si $(a ; b) \neq (0 ; 0)$, on pose $R = \sqrt{a^{2} + b^{2}}$ :
$$a\cos x + b\sin x = R\left(\dfrac{a}{R}\cos x + \dfrac{b}{R}\sin x\right) = R\cos(x - \varphi)$$
où $\varphi$ vérifie $\cos\varphi = \dfrac{a}{R}$ et $\sin\varphi = \dfrac{b}{R}$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer la valeur exacte de $\cos\left(\dfrac{\pi}{12}\right)$ et $\sin\left(\dfrac{\pi}{12}\right)$.  
**Corrigé :** Avec $\dfrac{\pi}{12} = \dfrac{\pi}{3} - \dfrac{\pi}{4}$ :
$$\cos\left(\dfrac{\pi}{12}\right) = \cos\dfrac{\pi}{3}\cos\dfrac{\pi}{4} + \sin\dfrac{\pi}{3}\sin\dfrac{\pi}{4} = \dfrac{1}{2}\cdot\dfrac{\sqrt{2}}{2} + \dfrac{\sqrt{3}}{2}\cdot\dfrac{\sqrt{2}}{2} = \dfrac{\sqrt{2} + \sqrt{6}}{4}$$
$$\sin\left(\dfrac{\pi}{12}\right) = \sin\dfrac{\pi}{3}\cos\dfrac{\pi}{4} - \cos\dfrac{\pi}{3}\sin\dfrac{\pi}{4} = \dfrac{\sqrt{6} - \sqrt{2}}{4}$$

**Exercice 2 :** Écrire $\cos x + \sqrt{3}\sin x$ sous la forme $R\cos(x - \varphi)$.  
**Corrigé :** $R = \sqrt{1^{2} + (\sqrt{3})^{2}} = \sqrt{4} = 2$.  
$\cos x + \sqrt{3}\sin x = 2\left(\dfrac{1}{2}\cos x + \dfrac{\sqrt{3}}{2}\sin x\right) = 2\cos\left(x - \dfrac{\pi}{3}\right)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\cos(a + b)$ est égal à :  
A. $\cos a + \cos b$  
B. $\cos a \cos b + \sin a \sin b$  
C. $\cos a \cos b - \sin a \sin b$  
D. $\sin a \cos b + \cos a \sin b$  
*Réponse correcte :* C — Attention au signe moins pour $\cos(a + b)$.

**Question 2 :** $\sin(2a)$ est égal à :  
A. $2\sin a$  
B. $2\sin a \cos a$  
C. $\cos^{2} a - \sin^{2} a$  
D. $\sin^{2} a + \cos^{2} a$  
*Réponse correcte :* B — Formule de duplication du sinus.

**Question 3 :** Laquelle de ces expressions n'est PAS égale à $\cos(2a)$ ?  
A. $\cos^{2} a - \sin^{2} a$  
B. $2\cos^{2} a - 1$  
C. $1 - 2\sin^{2} a$  
D. $2\sin^{2} a - 1$  
*Réponse correcte :* D — $2\sin^{2} a - 1 = -\cos(2a)$.

**Question 4 :** La formule de linéarisation de $\cos^{2} x$ est :  
A. $\dfrac{1 - \cos(2x)}{2}$  
B. $\dfrac{1 + \cos(2x)}{2}$  
C. $\dfrac{1 + \sin(2x)}{2}$  
D. $1 - \sin^{2} x$  
*Réponse correcte :* B — Découle de $\cos(2x) = 2\cos^{2} x - 1$.

**Question 5 :** Que vaut $\cos\left(\dfrac{\pi}{8}\right)^{2} - \sin\left(\dfrac{\pi}{8}\right)^{2}$ ?  
A. $0$  
B. $\dfrac{\sqrt{2}}{2}$  
C. $\dfrac{1}{2}$  
D. $1$  
*Réponse correcte :* B — C'est $\cos\left(2 \times \dfrac{\pi}{8}\right) = \cos\left(\dfrac{\pi}{4}\right) = \dfrac{\sqrt{2}}{2}$.

**Question 6 :** $2\sin\left(\dfrac{\pi}{12}\right)\cos\left(\dfrac{\pi}{12}\right)$ vaut :  
A. $\dfrac{1}{2}$  
B. $\dfrac{\sqrt{3}}{2}$  
C. $\dfrac{\sqrt{2}}{2}$  
D. $1$  
*Réponse correcte :* A — C'est $\sin\left(2 \times \dfrac{\pi}{12}\right) = \sin\left(\dfrac{\pi}{6}\right) = \dfrac{1}{2}$.

**Question 7 :** $\sqrt{3}\cos x - \sin x$ s'écrit sous la forme $2\cos(x + \varphi)$ avec $\varphi$ égal à :  
A. $\dfrac{\pi}{6}$  
B. $\dfrac{\pi}{3}$  
C. $-\dfrac{\pi}{6}$  
D. $\dfrac{\pi}{4}$  
*Réponse correcte :* A — $\cos\left(x + \dfrac{\pi}{6}\right) = \dfrac{\sqrt{3}}{2}\cos x - \dfrac{1}{2}\sin x$.

**Question 8 :** Que vaut $\sin(a + b) + \sin(a - b)$ ?  
A. $2\sin a \cos b$  
B. $2\cos a \sin b$  
C. $2\cos a \cos b$  
D. $0$  
*Réponse correcte :* A — Les termes $\cos a \sin b$ s'annulent par addition.
