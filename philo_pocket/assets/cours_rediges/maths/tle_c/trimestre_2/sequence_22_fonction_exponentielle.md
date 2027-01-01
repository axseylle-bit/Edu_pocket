# SÉQUENCE 22 : FONCTION EXPONENTIELLE DE BASE $e$

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 2 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition de $\exp$** comme réciproque de $\ln$ ($\exp : \mathbb{R} \to ]0 ; +\infty[$), ses propriétés algébriques et sa dérivée $(e^x)' = e^x$.
2. **Maîtriser les limites de référence et croissances comparées** ($\lim\limits_{+\infty} \dfrac{e^x}{x^n} = +\infty$, $\lim\limits_{-\infty} x^n e^x = 0$, $\lim\limits_{0} \dfrac{e^x - 1}{x} = 1$).

---

## I. Activité préparatoire
Soit $f(x) = \dfrac{x}{e^x - 1}$ pour $x \neq 0$.
1. Calculer $\lim\limits_{x \to 0} f(x)$ et montrer que $f$ est prolongeable par continuité en $0$.
2. Calculer $\lim\limits_{x \to -\infty} f(x)$ et $\lim\limits_{x \to +\infty} f(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Définition :** $\exp(x) = e^x > 0$ pour tout $x \in \mathbb{R}$, $e^0 = 1$, $(e^x)' = e^x > 0$ (strictement croissante).
- **Équivalence :** $y = e^x \Leftrightarrow x = \ln(y)$ ($y > 0$).
- **Limites et croissances comparées :**
  $$\lim\limits_{x \to -\infty} e^x = 0, \quad \lim\limits_{x \to +\infty} e^x = +\infty, \quad \lim\limits_{x \to +\infty} \dfrac{e^x}{x^n} = +\infty, \quad \lim\limits_{x \to -\infty} x^n e^x = 0, \quad \lim\limits_{x \to 0} \dfrac{e^x - 1}{x} = 1$$

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude et inégalité classique
Soit $f(x) = e^x - 1 - x$ sur $\mathbb{R}$.
1. Étudier les variations de $f$ sur $\mathbb{R}$ et en déduire que $\forall x \in \mathbb{R},\; e^x \ge 1 + x$.
2. En déduire que $\forall n \in \mathbb{N}^{*}$, $\left(1 + \dfrac{1}{n}\right)^{n} \le e$.

**Corrigé :**
1. $f'(x) = e^x - 1$. $f'(x) \le 0$ sur $]-\infty ; 0]$ et $f'(x) \ge 0$ sur $[0 ; +\infty[$.
   $f$ admet un minimum global en $0$ égal à $f(0) = 0$. Donc $\forall x \in \mathbb{R},\; e^x \ge 1 + x$.
2. Pour $x = \dfrac{1}{n} > 0$, $1 + \dfrac{1}{n} \le e^{\dfrac{1}{n}}$. En élevant à la puissance $n > 0$ : $\left(1 + \dfrac{1}{n}\right)^{n} \le \left(e^{\dfrac{1}{n}}\right)^{n} = e$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\lim\limits_{x \to -\infty} x^{3} e^{x}$ ?  
A. $-\infty$  
B. $+\infty$  
C. $0$  
D. $1$  
*Réponse correcte :* C — *Explication :* Croissance comparée en $-\infty$.

**Question 2 :** L'inégalité $e^x \ge 1 + x$ est vraie pour :  
A. $x \ge 0$ uniquement  
B. Tout $x \in \mathbb{R}$  
C. $x \le 0$ uniquement  
D. $x > 1$ uniquement  
*Réponse correcte :* B — *Explication :* La courbe de $\exp$ est toujours au-dessus de sa tangente en $0$.
