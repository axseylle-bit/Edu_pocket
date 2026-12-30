# SÉQUENCE 18 : STATISTIQUES ET FLUCTUATION D'ÉCHANTILLONNAGE (PARTIE B)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 7 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Comprendre la fluctuation d'échantillonnage** d'une fréquence observée $f$ autour d'une proportion $p$.
2. **Calculer l'intervalle de fluctuation** au seuil de $95\,\%$ : $\left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$.
3. **Prendre une décision statistique** sur la validité d'une hypothèse à partir d'un échantillon.

---

## I. Activité préparatoire
Une mairie estime que $60\,\%$ des habitants utilisent les transports en commun ($p = 0{,}60$). Une enquête sur $n = 100$ habitants révèle $48$ usagers réguliers ($f = 0{,}48$).
1. Calculer $0{,}60 - \dfrac{1}{\sqrt{100}}$ et $0{,}60 + \dfrac{1}{\sqrt{100}}$.
2. La fréquence observée $f = 0{,}48$ appartient-elle à cet intervalle ? Que peut-on en conclure ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Intervalle de fluctuation au seuil de $95\,\%$
Si dans une population la proportion d'un caractère est $p$, et que l'on prélève au hasard un échantillon de taille $n$ (avec **$n \ge 25$** et **$0{,}2 \le p \le 0{,}8$**), alors dans au moins $95\,\%$ des cas la fréquence observée $f$ se trouve dans l'intervalle :
$$I = \left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$$

### 2. Règle de décision
On teste l'hypothèse « la proportion dans la population vaut $p$ » à l'aide d'un échantillon de taille $n$ où l'on observe la fréquence $f$ :
- **Si $f \in I$ :** On **accepte** (on ne rejette pas) l'hypothèse au seuil de $95\,\%$.
- **Si $f \notin I$ :** On **rejette** l'hypothèse au risque d'erreur de $5\,\%$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Un sondage national indique $50\,\%$ de satisfaction ($p = 0{,}50$). Dans un lycée, on interroge $n = 400$ élèves et $216$ se déclarent satisfaits. L'avis du lycée est-il conforme au sondage national ?  
**Corrigé :** $n = 400 \ge 25$ et $0{,}2 \le 0{,}50 \le 0{,}8$.  
$\dfrac{1}{\sqrt{400}} = \dfrac{1}{20} = 0{,}05$, donc $I = [0{,}50 - 0{,}05 ;\; 0{,}50 + 0{,}05] = [0{,}45 ;\; 0{,}55]$.  
Fréquence observée : $f = \dfrac{216}{400} = 0{,}54 \in [0{,}45 ;\; 0{,}55]$.  
Donc l'avis du lycée est compatible avec le sondage national au seuil de $95\,\%$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La formule simplifiée de l'intervalle de fluctuation au seuil de $95\,\%$ est :  
A. $\left[p - \dfrac{1}{n} ;\; p + \dfrac{1}{n}\right]$  
B. $\left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$  
C. $\left[f - \dfrac{1}{\sqrt{n}} ;\; f + \dfrac{1}{\sqrt{n}}\right]$  
D. $[p - 0{,}05 ;\; p + 0{,}05]$  
*Réponse correcte :* B — Demi-amplitude égale à $\dfrac{1}{\sqrt{n}}$ autour de $p$.

**Question 2 :** Pour $p = 0{,}4$ et $n = 100$, l'intervalle de fluctuation est :  
A. $[0{,}30 ; 0{,}50]$  
B. $[0{,}39 ; 0{,}41]$  
C. $[0{,}20 ; 0{,}60]$  
D. $[0{,}35 ; 0{,}45]$  
*Réponse correcte :* A — $\dfrac{1}{\sqrt{100}} = 0{,}10$, donc $[0{,}4 - 0{,}1 ;\; 0{,}4 + 0{,}1]$.

**Question 3 :** Si $f \notin I$, on décide au seuil de $95\,\%$ :  
A. D'accepter l'hypothèse sur $p$  
B. De rejeter l'hypothèse sur $p$  
C. De changer la taille $n$  
D. Que $f = p$  
*Réponse correcte :* B — La fréquence observée est trop éloignée de $p$.

**Question 4 :** Si $n$ passe de $100$ à $900$, l'amplitude de l'intervalle de fluctuation est :  
A. Multipliée par $3$  
B. Divisée par $3$  
C. Divisée par $9$  
D. Inchangée  
*Réponse correcte :* B — $\sqrt{900} = 30 = 3\sqrt{100}$, donc $\dfrac{1}{\sqrt{n}}$ est divisé par $3$.

**Question 5 :** Quelles sont les conditions d'application de la formule simplifiée ?  
A. $n \ge 25$ et $0{,}2 \le p \le 0{,}8$  
B. $n \ge 5$ et $p = 0{,}5$  
C. $n \ge 1\,000$  
D. Aucune condition  
*Réponse correcte :* A — Conditions de validité de l'approximation.

**Question 6 :** Pour $p = 0{,}7$ et $n = 25$, quelle est la demi-amplitude $\dfrac{1}{\sqrt{n}}$ ?  
A. $0{,}04$  
B. $0{,}20$  
C. $0{,}50$  
D. $0{,}10$  
*Réponse correcte :* B — $\dfrac{1}{\sqrt{25}} = \dfrac{1}{5} = 0{,}20$.

**Question 7 :** Sur $100$ lancers d'une pièce supposée équilibrée ($p = 0{,}5$), on obtient $56$ « Pile » ($f = 0{,}56$). Peut-on rejeter l'équilibre de la pièce ?  
A. Oui, car $0{,}56 \neq 0{,}50$  
B. Non, car $0{,}56 \in [0{,}40 ; 0{,}60]$  
C. Oui, car $f > 0{,}55$  
D. On ne peut pas savoir  
*Réponse correcte :* B — $[0{,}5 - 0{,}1 ;\; 0{,}5 + 0{,}1] = [0{,}40 ; 0{,}60]$ contient $0{,}56$.

**Question 8 :** Le risque d'erreur lorsque l'on rejette une hypothèse pourtant vraie au seuil de $95\,\%$ est de :  
A. $95\,\%$  
B. $5\,\%$  
C. $0\,\%$  
D. $10\,\%$  
*Réponse correcte :* B — $100\,\% - 95\,\% = 5\,\%$.
