# SÉQUENCE 12 : FONCTION EXPONENTIELLE DE BASE $e$ ($\exp$, $\exp \circ u$, PRIMITIVES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Connaître la définition et les propriétés algébriques de $\exp$** ($e^{a+b} = e^a e^b$, $e^x > 0$), ses limites de référence et croissances comparées.
2. **Étudier des fonctions du type $\exp \circ u$** (dérivée $u'e^u$, limites, variations).
3. **Déterminer les primitives des fonctions du type $u'(x)e^{u(x)}$** ($e^{u(x)} + C$).

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{e^x - 1}{x}$ pour $x \neq 0$.
1. En reconnaissant le taux d'accroissement de $\exp$ en $0$, déterminer $\lim\limits_{x \to 0} \dfrac{e^x - 1}{x}$.
2. Résoudre dans $\mathbb{R}$ : $e^{2x} - e^x - 2 = 0$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Définition, limites et croissances comparées
- $\exp : \mathbb{R} \to ]0 ; +\infty[$ ($x \mapsto e^x$) est la fonction réciproque de $\ln$.
- $(e^x)' = e^x > 0$ sur $\mathbb{R}$, $e^0 = 1$, $e^1 = e \approx 2{,}718$.
- **Limites et croissances comparées :**
  $$\lim\limits_{x \to -\infty} e^x = 0, \quad \lim\limits_{x \to +\infty} e^x = +\infty, \quad \lim\limits_{x \to +\infty} \dfrac{e^x}{x^n} = +\infty, \quad \lim\limits_{x \to -\infty} x^n e^x = 0 \quad (n \in \mathbb{N}^{*})$$
  $$\lim\limits_{x \to 0} \dfrac{e^x - 1}{x} = 1$$

### B. Fonctions $\exp \circ u$ et Primitives
- Si $u$ est dérivable sur $I$, alors $(e^{u(x)})' = u'(x)\,e^{u(x)}$ (même signe que $u'(x)$).
- Les primitives de $u'(x)\,e^{u(x)}$ sur $I$ sont les fonctions **$e^{u(x)} + C$** ($C \in \mathbb{R}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de fonction et primitive
Soit $f(x) = \dfrac{e^x}{e^x + 1}$ définie sur $\mathbb{R}$.
1. Calculer $\lim\limits_{x \to -\infty} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.
2. Calculer $f'(x)$ et dresser le tableau de variation de $f$.
3. Déterminer une primitive $F$ de $f$ sur $\mathbb{R}$.

**Corrigé :**
1. En $-\infty$ : $e^x \to 0 \Rightarrow f(x) \to \dfrac{0}{1} = 0$.
   En $+\infty$ : on factorise par $e^x$ : $f(x) = \dfrac{1}{1 + e^{-x}} \xrightarrow[x \to +\infty]{} \dfrac{1}{1 + 0} = 1$.
2. $f'(x) = \dfrac{e^x(e^x + 1) - e^x(e^x)}{(e^x + 1)^{2}} = \dfrac{e^x}{(e^x + 1)^{2}} > 0$. Donc $f$ est strictement croissante sur $\mathbb{R}$ (de $0$ à $1$).
3. Avec $u(x) = e^x + 1 > 0$, $u'(x) = e^x$, donc $f(x) = \dfrac{u'(x)}{u(x)} \Rightarrow F(x) = \ln(e^x + 1)$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to 0} \dfrac{e^{2x} - 1}{x}$ ?  
A. $0$  
B. $1$  
C. $2$  
D. $+\infty$  
*Réponse correcte :* C — *Explication :* $2 \cdot \dfrac{e^{2x} - 1}{2x} \to 2 \times 1 = 2$.

**Question 2 :** Une primitive de $x\,e^{-x^{2}}$ sur $\mathbb{R}$ est :  
A. $-2e^{-x^{2}}$  
B. $-\dfrac{1}{2}e^{-x^{2}}$  
C. $\dfrac{1}{2}e^{-x^{2}}$  
D. $e^{-x^{2}}$  
*Réponse correcte :* B — *Explication :* $\left(-\dfrac{1}{2}e^{-x^{2}}\right)' = -\dfrac{1}{2}(-2x)e^{-x^{2}} = x\,e^{-x^{2}}$.
