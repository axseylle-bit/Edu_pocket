# SÉQUENCE 10 : LOGARITHME NÉPÉRIEN ($\ln$, BIJECTION, $\ln \circ u$, PRIMITIVES DE $\dfrac{u'}{u}$)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 11 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Connaître la définition de $\ln$**, ses propriétés algébriques, son caractère **bijectif** de $]0 ; +\infty[$ sur $\mathbb{R}$, ses limites de référence et croissances comparées.
2. **Étudier des fonctions du type $\ln \circ u$** (domaine $u(x) > 0$, dérivée $\dfrac{u'}{u}$, limites, tableau de variation).
3. **Déterminer les primitives des fonctions du type $\dfrac{u'}{u}$** ($\ln|u| + C$).

---

## I. Activité préparatoire
On rappelle que $\ln$ est l'unique primitive de $x \mapsto \dfrac{1}{x}$ sur $]0 ; +\infty[$ qui s'annule en $1$.
1. Justifier que $\ln$ réalise une bijection de $]0 ; +\infty[$ sur $\mathbb{R}$.
2. Résoudre $\ln(x^{2} - 1) = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Propriétés, limites et bijection
- **Définition :** $D_{\ln} = ]0 ; +\infty[$, $\ln(1) = 0$, $(\ln x)' = \dfrac{1}{x} > 0$, $\ln(e) = 1$ ($e \approx 2{,}718$).
- **Propriétés algébriques :** $\ln(ab) = \ln a + \ln b$, $\ln\left(\dfrac{a}{b}\right) = \ln a - \ln b$, $\ln(a^n) = n\,\ln a$, $\ln(\sqrt{a}) = \dfrac{1}{2}\ln a$.
- **Bijection :** $\ln$ est continue et strictement croissante sur $]0 ; +\infty[$, avec $\lim\limits_{x \to 0^{+}} \ln x = -\infty$ et $\lim\limits_{x \to +\infty} \ln x = +\infty$. Elle réalise donc une bijection de $]0 ; +\infty[$ sur $\mathbb{R}$.
- **Croissances comparées et limite en $0$ :**
  $$\lim\limits_{x \to +\infty} \dfrac{\ln x}{x} = 0, \qquad \lim\limits_{x \to 0^{+}} x\,\ln x = 0, \qquad \lim\limits_{x \to 0} \dfrac{\ln(1 + x)}{x} = 1$$

### B. Fonctions $\ln \circ u$ et Primitives de $\dfrac{u'}{u}$
- $x \mapsto \ln(u(x))$ est définie là où $u(x) > 0$, et $(\ln u)' = \dfrac{u'}{u}$.
- Sur tout intervalle où $u$ est dérivable et $u(x) \neq 0$, les primitives de $\dfrac{u'}{u}$ sont $\ln|u| + C$ ($C \in \mathbb{R}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $\ln \circ u$ et primitive
1. Étudier les variations de $f(x) = \ln\left(\dfrac{x + 1}{x - 1}\right)$ sur son ensemble de définition.
2. Déterminer une primitive de $g(x) = \tan(x) = \dfrac{\sin x}{\cos x}$ sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$.

**Corrigé :**
1. $\dfrac{x + 1}{x - 1} > 0 \Leftrightarrow x \in ]-\infty ; -1[ \cup ]1 ; +\infty[$.
   Sur $D_f$, $f(x) = \ln|x + 1| - \ln|x - 1|$, donc :
   $$f'(x) = \dfrac{1}{x + 1} - \dfrac{1}{x - 1} = \dfrac{-2}{(x + 1)(x - 1)} < 0 \quad (\text{car } (x + 1)(x - 1) > 0 \text{ sur } D_f)$$
   Donc $f$ est strictement décroissante sur $]-\infty ; -1[$ et sur $]1 ; +\infty[$.
2. Sur $\left]-\dfrac{\pi}{2} ; \dfrac{\pi}{2}\right[$, $\cos(x) > 0$ et $(\cos x)' = -\sin x$, donc :
   $$g(x) = -\dfrac{-\sin x}{\cos x} \Longrightarrow G(x) = -\ln(\cos x)$$

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une primitive de $f(x) = \dfrac{3x^{2}}{x^{3} + 5}$ sur $[0 ; +\infty[$ est :  
A. $\ln(x^{3} + 5)$  
B. $3\,\ln(x^{3} + 5)$  
C. $\dfrac{1}{3}\ln(x^{3} + 5)$  
D. $\dfrac{6x}{(x^{3} + 5)^{2}}$  
*Réponse correcte :* A — *Explication :* Numérateur $3x^{2} = (x^{3} + 5)'$.

**Question 2 :** Que vaut $\lim\limits_{x \to 0} \dfrac{\ln(1 + 3x)}{x}$ ?  
A. $0$  
B. $1$  
C. $3$  
D. $+\infty$  
*Réponse correcte :* C — *Explication :* $\dfrac{\ln(1 + 3x)}{x} = 3 \cdot \dfrac{\ln(1 + 3x)}{3x} \xrightarrow[x \to 0]{} 3 \times 1 = 3$.
