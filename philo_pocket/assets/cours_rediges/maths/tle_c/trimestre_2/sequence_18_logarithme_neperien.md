# SÉQUENCE 18 : LOGARITHME NÉPÉRIEN ($\ln$, BIJECTION, ÉTUDE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 1 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition de $\ln$** ($\ln(x) = \displaystyle\int_{1}^{x} \dfrac{dt}{t}$ sur $]0 ; +\infty[$), ses propriétés algébriques et son caractère bijectif sur $\mathbb{R}$.
2. **Maîtriser les limites de référence** ($\lim\limits_{0^{+}} \ln x = -\infty$, $\lim\limits_{+\infty} \ln x = +\infty$, $\lim\limits_{+\infty} \dfrac{\ln x}{x} = 0$, $\lim\limits_{0^{+}} x\,\ln x = 0$, $\lim\limits_{0} \dfrac{\ln(1+x)}{x} = 1$).
3. **Étudier et tracer des fonctions** comportant $\ln$.

---

## I. Activité préparatoire
Soit $f(x) = x - \ln(x)$ sur $]0 ; +\infty[$.
1. Étudier les variations de $f$ sur $]0 ; +\infty[$ et en déduire que $\forall x > 0$, $\ln(x) \le x - 1$.
2. Montrer que pour tout $x > 1$, $0 < \dfrac{\ln(x)}{x} < \dfrac{2}{\sqrt{x}}$ (en utilisant $\ln(\sqrt{x}) < \sqrt{x}$), puis conclure sur $\lim\limits_{x \to +\infty} \dfrac{\ln(x)}{x}$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Définition :** $\ln$ est l'unique primitive de $x \mapsto \dfrac{1}{x}$ sur $]0 ; +\infty[$ nulle en $1$. Elle réalise une bijection strictement croissante de $]0 ; +\infty[$ sur $\mathbb{R}$, et $\ln(e) = 1$ ($e \approx 2{,}71828$).
- **Propriétés algébriques :** $\ln(ab) = \ln a + \ln b$, $\ln\left(\dfrac{a}{b}\right) = \ln a - \ln b$, $\ln(a^r) = r\,\ln a$ ($r \in \mathbb{Q}$).
- **Limites et croissances comparées :**
  $$\lim\limits_{x \to 0^{+}} \ln x = -\infty, \quad \lim\limits_{x \to +\infty} \ln x = +\infty, \quad \lim\limits_{x \to +\infty} \dfrac{\ln x}{x} = 0, \quad \lim\limits_{x \to 0^{+}} x\,\ln x = 0, \quad \lim\limits_{x \to 0} \dfrac{\ln(1 + x)}{x} = 1$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $f(x) = x\,\ln(x) - x$
Soit $f$ définie sur $[0 ; +\infty[$ par $f(0) = 0$ et $f(x) = x\,\ln(x) - x$ pour $x > 0$.
1. Montrer que $f$ est continue en $0$, mais n'est pas dérivable en $0$ (tangente verticale).
2. Dresser le tableau de variation de $f$ sur $[0 ; +\infty[$.

**Corrigé :**
1. $\lim\limits_{x \to 0^{+}} f(x) = \lim\limits_{x \to 0^{+}} (x\,\ln x - x) = 0 - 0 = 0 = f(0)$ : $f$ est continue en $0$.
   Pour $x > 0$, $\dfrac{f(x) - f(0)}{x} = \ln(x) - 1 \xrightarrow[x \to 0^{+}]{} -\infty$ : $f$ n'est pas dérivable en $0$ et $\mathcal{C}_f$ admet en $O$ une **demi-tangente verticale**.
2. Pour $x > 0$, $f'(x) = \ln(x) + x \cdot \dfrac{1}{x} - 1 = \ln(x)$.
   - Sur $]0 ; 1]$, $\ln(x) \le 0$ : $f$ est décroissante (minimum $f(1) = -1$).
   - Sur $[1 ; +\infty[$, $\ln(x) \ge 0$ : $f$ est croissante ($\lim\limits_{x \to +\infty} f(x) = +\infty$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to 1} \dfrac{\ln(x)}{x - 1}$ ?  
A. $0$  
B. $1$  
C. $+\infty$  
D. $e$  
*Réponse correcte :* B — *Explication :* Nombre dérivé de $\ln$ en $1$ : $\ln'(1) = 1$.

**Question 2 :** L'inégalité classique valable pour tout $x > 0$ est :  
A. $\ln(x) \ge x - 1$  
B. $\ln(x) \le x - 1$  
C. $\ln(x) > x$  
D. $\ln(x) \le 1$  
*Réponse correcte :* B — *Explication :* La courbe de $\ln$ est toujours en dessous de sa tangente en $x = 1$ ($y = x - 1$).
