# SÉQUENCE 8 : GÉNÉRALITÉS SUR LES FONCTIONS (PARTIE B : LIMITES DE RÉFÉRENCE)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 8 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Comprendre intuitivement la notion de limite** finie ou infinie d'une fonction.
2. **Connaître les limites des fonctions de référence** ($x$, $x^{2}$, $x^{3}$, $\sqrt{x}$, $\dfrac{1}{x}$) en $+\infty$, $-\infty$ et $0$.
3. **Interpréter graphiquement** ces comportements aux bornes du domaine.

---

## I. Activité préparatoire
On considère la fonction inverse $f(x) = \dfrac{1}{x}$ sur $\mathbb{R}^{*}$.
1. Calculer $f(10)$, $f(1\,000)$ et $f(100\,000)$. De quelle valeur $f(x)$ se rapproche-t-elle ?
2. Calculer $f(0{,}1)$, $f(0{,}001)$ puis $f(-0{,}1)$, $f(-0{,}001)$. Que constate-t-on quand $x$ se rapproche de $0$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Limite finie ou infinie (approche intuitive)
- Dire que $\lim_{x \to +\infty} f(x) = L$ signifie que $f(x)$ devient aussi proche de $L$ que l'on veut dès que $x$ est suffisamment grand.
- Dire que $\lim_{x \to +\infty} f(x) = +\infty$ signifie que $f(x)$ devient arbitrairement grand et positif dès que $x$ est suffisamment grand.

### 2. Tableau des limites de référence

| Fonction | En $-\infty$ | En $0^{-}$ | En $0^{+}$ | En $+\infty$ |
| :--- | :--- | :--- | :--- | :--- |
| $x$ | $-\infty$ | $0$ | $0$ | $+\infty$ |
| $x^{2}$ | $+\infty$ | $0$ | $0$ | $+\infty$ |
| $x^{3}$ | $-\infty$ | $0$ | $0$ | $+\infty$ |
| $\sqrt{x}$ | non définie | non définie | $0$ | $+\infty$ |
| $\dfrac{1}{x}$ | $0$ | $-\infty$ | $+\infty$ | $0$ |
| $\dfrac{1}{x^{2}}$ | $0$ | $+\infty$ | $+\infty$ | $0$ |

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Donner sans calcul : $\lim_{x \to -\infty} x^{3}$, $\lim_{x \to -\infty} \dfrac{1}{x}$ et $\lim_{x \to 0^{-}} \dfrac{1}{x^{2}}$.  
**Corrigé :** Respectivement $-\infty$, $0$ et $+\infty$ (car $x^{2} \to 0^{+}$ même si $x < 0$).

**Exercice 2 :** Quelle est la limite de $f(x) = 3 + \dfrac{1}{x}$ quand $x \to +\infty$ ? Et quand $x \to 0^{+}$ ?  
**Corrigé :** En $+\infty$, $\dfrac{1}{x} \to 0$, donc $f(x) \to 3$. En $0^{+}$, $\dfrac{1}{x} \to +\infty$, donc $f(x) \to +\infty$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** $\lim_{x \to +\infty} \dfrac{1}{x}$ vaut :  
A. $+\infty$  
B. $1$  
C. $0$  
D. $-\infty$  
*Réponse correcte :* C — Plus $x$ est grand, plus $\dfrac{1}{x}$ tend vers $0$.

**Question 2 :** $\lim_{x \to -\infty} x^{2}$ vaut :  
A. $-\infty$  
B. $+\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* B — Un carré est positif et tend vers $+\infty$.

**Question 3 :** $\lim_{x \to 0^{-}} \dfrac{1}{x}$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $-1$  
*Réponse correcte :* B — Pour $x < 0$ proche de $0$, $\dfrac{1}{x}$ est négatif et très grand en valeur absolue.

**Question 4 :** $\lim_{x \to +\infty} \sqrt{x}$ vaut :  
A. $0$  
B. $1$  
C. $+\infty$  
D. $-\infty$  
*Réponse correcte :* C — $\sqrt{x}$ croît sans limite quand $x \to +\infty$.

**Question 5 :** $\lim_{x \to -\infty} x^{3}$ vaut :  
A. $+\infty$  
B. $-\infty$  
C. $0$  
D. $-3$  
*Réponse correcte :* B — Le cube d'un nombre négatif est négatif.

**Question 6 :** $\lim_{x \to 0} \dfrac{1}{x^{2}}$ vaut :  
A. $0$  
B. $+\infty$  
C. $-\infty$  
D. N'existe pas  
*Réponse correcte :* B — $x^{2} > 0$ des deux côtés de $0$, donc la limite est $+\infty$ à gauche et à droite.

**Question 7 :** $\lim_{x \to +\infty} (x^{2} + 5)$ vaut :  
A. $5$  
B. $+\infty$  
C. $0$  
D. $-\infty$  
*Réponse correcte :* B — $x^{2} \to +\infty$, ajouter $5$ donne $+\infty$.

**Question 8 :** La fonction $x \mapsto \sqrt{x}$ admet-elle une limite en $-\infty$ ?  
A. Oui, $0$  
B. Oui, $+\infty$  
C. Non, elle n'est définie que sur $[0 ; +\infty[$  
D. Oui, $-\infty$  
*Réponse correcte :* C — $\sqrt{x}$ n'est pas définie pour $x < 0$.
