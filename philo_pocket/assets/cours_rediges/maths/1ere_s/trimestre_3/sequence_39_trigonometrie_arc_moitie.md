# SÉQUENCE 39 : TRIGONOMÉTRIE (FORMULES DE L'ARC MOITIÉ)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Exprimer $\cos x$, $\sin x$ et $\tan x$ en fonction de $t = \tan\left(\dfrac{x}{2}\right)$**.
2. **Calculer les valeurs exactes** de lignes trigonométriques d'angles moitié (ex. : $\dfrac{\pi}{8}$, $\dfrac{\pi}{12}$).
3. **Transformer des équations trigonométriques** en équations algébriques à l'aide du paramètre $t = \tan\left(\dfrac{x}{2}\right)$.

---

## I. Activité préparatoire
Soit $x \in \mathbb{R}$ tel que $\cos\left(\dfrac{x}{2}\right) \neq 0$, et posons $t = \tan\left(\dfrac{x}{2}\right)$.
1. Rappeler l'expression de $\cos x$ en fonction de $\cos^{2}\left(\dfrac{x}{2}\right)$ et $\sin^{2}\left(\dfrac{x}{2}\right)$.
2. En divisant numérateur et dénominateur par $\cos^{2}\left(\dfrac{x}{2}\right)$, exprimer $\cos x$ en fonction de $t$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Formules de l'arc moitié
Pour tout réel $x \neq \pi + 2k\pi$ ($k \in \mathbb{Z}$), en posant **$t = \tan\left(\dfrac{x}{2}\right)$**, on a :
$$\cos x = \dfrac{1 - t^{2}}{1 + t^{2}} \quad ; \quad \sin x = \dfrac{2t}{1 + t^{2}} \quad ; \quad \tan x = \dfrac{2t}{1 - t^{2}} \quad \left(\text{si } x \neq \pm\dfrac{\pi}{2} + 2k\pi\right)$$

### 2. Démonstration rapide
- $\cos x = \cos^{2}\left(\dfrac{x}{2}\right) - \sin^{2}\left(\dfrac{x}{2}\right) = \dfrac{\cos^{2}\left(\dfrac{x}{2}\right) - \sin^{2}\left(\dfrac{x}{2}\right)}{\cos^{2}\left(\dfrac{x}{2}\right) + \sin^{2}\left(\dfrac{x}{2}\right)} = \dfrac{1 - \tan^{2}\left(\dfrac{x}{2}\right)}{1 + \tan^{2}\left(\dfrac{x}{2}\right)} = \dfrac{1 - t^{2}}{1 + t^{2}}$.
- $\sin x = 2\sin\left(\dfrac{x}{2}\right)\cos\left(\dfrac{x}{2}\right) = \dfrac{2\sin\left(\dfrac{x}{2}\right)\cos\left(\dfrac{x}{2}\right)}{\cos^{2}\left(\dfrac{x}{2}\right) + \sin^{2}\left(\dfrac{x}{2}\right)} = \dfrac{2t}{1 + t^{2}}$.

### 3. Application aux équations trigonométriques
Pour résoudre $a\cos x + b\sin x = c$ par cette méthode :
1. Vérifier d'abord si $x = \pi \pmod{2\pi}$ est solution (cas où $t$ n'est pas défini).
2. Sinon, poser $t = \tan\left(\dfrac{x}{2}\right)$ : on obtient une équation du second degré en $t$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Calculer la valeur exacte de $t = \tan\left(\dfrac{\pi}{8}\right)$.  
**Corrigé :** Pour $x = \dfrac{\pi}{4}$, on a $\tan x = 1$. Or $\tan\left(\dfrac{\pi}{4}\right) = \dfrac{2t}{1 - t^{2}} = 1 \Rightarrow 1 - t^{2} = 2t \Rightarrow t^{2} + 2t - 1 = 0$.  
$\Delta = 4 + 4 = 8$, d'où $t = \dfrac{-2 \pm 2\sqrt{2}}{2} = -1 \pm \sqrt{2}$.  
Comme $\dfrac{\pi}{8} \in \left]0 ; \dfrac{\pi}{2}\right[$, $t > 0$, donc $\tan\left(\dfrac{\pi}{8}\right) = \sqrt{2} - 1$.

**Exercice 2 :** Si $\tan\left(\dfrac{x}{2}\right) = 3$, calculer $\cos x$ et $\sin x$.  
**Corrigé :** $\cos x = \dfrac{1 - 3^{2}}{1 + 3^{2}} = \dfrac{-8}{10} = -\dfrac{4}{5}$ et $\sin x = \dfrac{2 \times 3}{1 + 3^{2}} = \dfrac{6}{10} = \dfrac{3}{5}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** En posant $t = \tan\left(\dfrac{x}{2}\right)$, $\cos x$ est égal à :  
A. $\dfrac{2t}{1 + t^{2}}$  
B. $\dfrac{1 - t^{2}}{1 + t^{2}}$  
C. $\dfrac{1 + t^{2}}{1 - t^{2}}$  
D. $\dfrac{2t}{1 - t^{2}}$  
*Réponse correcte :* B — $\cos x = \dfrac{1 - t^{2}}{1 + t^{2}}$.

**Question 2 :** En posant $t = \tan\left(\dfrac{x}{2}\right)$, $\sin x$ est égal à :  
A. $\dfrac{1 - t^{2}}{1 + t^{2}}$  
B. $\dfrac{2t}{1 - t^{2}}$  
C. $\dfrac{2t}{1 + t^{2}}$  
D. $\dfrac{t}{1 + t^{2}}$  
*Réponse correcte :* C — $\sin x = \dfrac{2t}{1 + t^{2}}$.

**Question 3 :** Si $t = \tan\left(\dfrac{x}{2}\right) = 2$, alors $\sin x$ vaut :  
A. $\dfrac{4}{5}$  
B. $-\dfrac{3}{5}$  
C. $\dfrac{4}{3}$  
D. $\dfrac{2}{5}$  
*Réponse correcte :* A — $\dfrac{2 \times 2}{1 + 4} = \dfrac{4}{5}$.

**Question 4 :** Si $t = \tan\left(\dfrac{x}{2}\right) = 2$, alors $\cos x$ vaut :  
A. $\dfrac{3}{5}$  
B. $-\dfrac{3}{5}$  
C. $\dfrac{4}{5}$  
D. $-\dfrac{4}{5}$  
*Réponse correcte :* B — $\dfrac{1 - 4}{1 + 4} = -\dfrac{3}{5}$.

**Question 5 :** Pour quelle valeur de $x \in ]-\pi ; \pi]$ le paramètre $t = \tan\left(\dfrac{x}{2}\right)$ n'existe-t-il pas ?  
A. $x = 0$  
B. $x = \dfrac{\pi}{2}$  
C. $x = \pi$  
D. $x = -\dfrac{\pi}{2}$  
*Réponse correcte :* C — En $x = \pi$, $\dfrac{x}{2} = \dfrac{\pi}{2}$ et $\tan\left(\dfrac{\pi}{2}\right)$ n'est pas défini.

**Question 6 :** Que vaut $\tan\left(\dfrac{\pi}{8}\right)$ ?  
A. $\sqrt{2} + 1$  
B. $\sqrt{2} - 1$  
C. $\dfrac{\sqrt{2}}{2}$  
D. $2 - \sqrt{3}$  
*Réponse correcte :* B — Solution positive de $t^{2} + 2t - 1 = 0$.

**Question 7 :** Vérifier que $\left(\dfrac{1 - t^{2}}{1 + t^{2}}\right)^{2} + \left(\dfrac{2t}{1 + t^{2}}\right)^{2}$ vaut toujours :  
A. $t^{2}$  
B. $0$  
C. $1$  
D. $2$  
*Réponse correcte :* C — C'est l'identité $\cos^{2} x + \sin^{2} x = 1$.

**Question 8 :** Si $t = 1$, alors $x \in ]-\pi ; \pi]$ vaut :  
A. $\dfrac{\pi}{4}$  
B. $\dfrac{\pi}{2}$  
C. $\pi$  
D. $0$  
*Réponse correcte :* B — $\tan\left(\dfrac{x}{2}\right) = 1 \Rightarrow \dfrac{x}{2} = \dfrac{\pi}{4} \Rightarrow x = \dfrac{\pi}{2}$.
