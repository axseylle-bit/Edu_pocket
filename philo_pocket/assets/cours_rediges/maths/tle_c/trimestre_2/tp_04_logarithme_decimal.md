# TP 4 : LA FONCTION LOGARITHME DÉCIMAL $\log$

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale C & SI doit être capable de :
1. **Connaître la définition et les propriétés** de $\log(x) = \dfrac{\ln(x)}{\ln(10)}$ pour $x > 0$ ($\log(10^n) = n$).
2. **Résoudre des problèmes de numération** (nombre de chiffres de $a^n$ en base $10$) et des applications scientifiques (décibels, $\text{pH}$, échelle logarithmique).

---

## I. Activité préparatoire
1. Exprimer $\log(x)$ à l'aide de $\ln(x)$ et calculer $\log(1\,000)$ et $\log(0{,}001)$.
2. Sachant que $\log(3) \approx 0{,}47712$, encadrer $3^{50}$ entre deux puissances consécutives de $10$.

---

## II. Savoir-faire essentiels

- **Définition :** $\log(x) = \dfrac{\ln(x)}{\ln(10)}$ sur $]0 ; +\infty[$ ; $\log(10^k) = k$ ($\forall k \in \mathbb{R}$).
- **Nombre de chiffres d'un entier $N \ge 1$ en base $10$ :** $p = E(\log(N)) + 1$ (où $E$ désigne la partie entière).
- **Dérivée :** $(\log x)' = \dfrac{1}{x\,\ln(10)} > 0$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Nombre de chiffres et décibels
1. Sachant que $\log(2) \approx 0{,}30103$ et $\log(3) \approx 0{,}47712$, déterminer le nombre de chiffres en base $10$ de $N = 6^{100}$.
2. Le niveau sonore en décibels vaut $L = 10\,\log\left(\dfrac{I}{I_0}\right)$. De combien de décibels augmente $L$ si l'intensité $I$ est multipliée par $100$ ?

**Corrigé :**
1. $\log(6^{100}) = 100\,\log(2 \times 3) = 100(\log 2 + \log 3) \approx 100(0{,}77815) = 77{,}815$.
   Donc $77 \le \log(N) < 78$, soit $10^{77} \le N < 10^{78}$ : $6^{100}$ possède **$78$ chiffres**.
2. $L' = 10\,\log\left(\dfrac{100\,I}{I_0}\right) = 10\left(\log(100) + \log\dfrac{I}{I_0}\right) = 20 + L$. Le niveau sonore augmente de **$20\text{ dB}$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $\log(N) = 14{,}2$, alors l'entier $N$ s'écrit en base $10$ avec :  
A. $14$ chiffres  
B. $15$ chiffres  
C. $13$ chiffres  
D. $16$ chiffres  
*Réponse correcte :* B — *Explication :* $E(14{,}2) + 1 = 14 + 1 = 15$ chiffres.

**Question 2 :** Que vaut $\log(\sqrt{10})$ ?  
A. $0{,}5$  
B. $5$  
C. $\sqrt{10}$  
D. $0{,}1$  
*Réponse correcte :* A — *Explication :* $\log(10^{\dfrac{1}{2}}) = \dfrac{1}{2} = 0{,}5$.
