# TP 5 : LA FONCTION LOGARITHME DÉCIMAL $\log$

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Définir le logarithme décimal** $\log(x) = \dfrac{\ln(x)}{\ln(10)}$ pour $x > 0$ et connaître ses valeurs remarquables ($\log(10^n) = n$).
2. **Appliquer le logarithme décimal** à la recherche du nombre de chiffres d'un grand entier et aux grandeurs scientifiques (pH en chimie, décibels en acoustique, magnitude).

---

## I. Activité préparatoire
1. À l'aide de $\log(x) = \dfrac{\ln(x)}{\ln(10)}$, calculer $\log(1)$, $\log(10)$, $\log(100)$ et $\log(0{,}01)$.
2. Quel est le lien entre $\log(2^{100})$ et le nombre de chiffres de l'entier $2^{100}$ en base $10$ ?

---

## II. Savoir-faire essentiels

- **Définition :** Pour tout $x > 0$, $\log(x) = \dfrac{\ln(x)}{\ln(10)}$.
- **Propriétés :**
  - $\log(1) = 0$, $\log(10) = 1$, et pour tout $n \in \mathbb{Z}$, $\log(10^n) = n$.
  - $\log(ab) = \log a + \log b$, $\log\left(\dfrac{a}{b}\right) = \log a - \log b$, $\log(a^k) = k\,\log a$.
  - $(\log x)' = \dfrac{1}{x\,\ln(10)} > 0$ (strictement croissante sur $]0 ; +\infty[$).
  - $\log(x) = y \Longleftrightarrow x = 10^y$.
- **Nombre de chiffres d'un entier $N \ge 1$ :** $N$ s'écrit avec $p$ chiffres en base $10$ si et seulement si $10^{p-1} \le N < 10^p \Longleftrightarrow p - 1 \le \log(N) < p$. Ainsi $p = E(\log(N)) + 1$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Nombre de chiffres et chimie ($\text{pH}$)
1. Sachant que $\log(2) \approx 0{,}30103$, combien de chiffres possède l'entier $N = 2^{100}$ ?
2. En chimie, $\text{pH} = -\log[\text{H}_3\text{O}^{+}]$. Calculer le $\text{pH}$ d'une solution de concentration $[\text{H}_3\text{O}^{+}] = 2 \times 10^{-4}\text{ mol}\cdot\text{L}^{-1}$.

**Corrigé :**
1. $\log(2^{100}) = 100\,\log(2) \approx 30{,}103$. Donc $30 \le \log(N) < 31$, soit $10^{30} \le N < 10^{31}$. L'entier $2^{100}$ possède **$31$ chiffres**.
2. $\text{pH} = -\log(2 \times 10^{-4}) = -(\log 2 + \log 10^{-4}) = -(\log 2 - 4) = 4 - 0{,}301 \approx 3{,}7$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Que vaut $\log(10\,000)$ ?  
A. $10$  
B. $4$  
C. $1\,000$  
D. $\ln(4)$  
*Réponse correcte :* B — *Explication :* $10\,000 = 10^{4}$, donc $\log(10^{4}) = 4$.

**Question 2 :** Si $\log(x) = -2$, alors $x$ vaut :  
A. $0{,}01$  
B. $0{,}02$  
C. $-100$  
D. $e^{-2}$  
*Réponse correcte :* A — *Explication :* $x = 10^{-2} = 0{,}01$.
