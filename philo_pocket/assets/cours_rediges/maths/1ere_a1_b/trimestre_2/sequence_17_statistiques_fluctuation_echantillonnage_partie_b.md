# SÉQUENCE 17 : STATISTIQUES ET FLUCTUATION D'ÉCHANTILLONNAGE (PARTIE B)

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Connaître la notion de fluctuation d'échantillonnage** d'une fréquence observée $f$ autour d'une proportion théorique $p$.
2. **Calculer l'intervalle de fluctuation** au seuil de $95\,\%$ pour un échantillon de taille $n$.
3. **Prendre une décision** (accepter ou rejeter une hypothèse sur $p$) à partir d'un échantillon observé.

---

## I. Activité préparatoire
Un fabricant affirme que $40\,\%$ de ses clients sont des lycéens ($p = 0{,}40$). On interroge un échantillon aléatoire de $n = 100$ clients et on observe $55$ lycéens, soit une fréquence $f = 0{,}55$.
1. Est-il normal d'obtenir exactement $40$ lycéens sur $100$ ?
2. L'écart entre $f = 0{,}55$ et $p = 0{,}40$ remet-il en cause l'affirmation du fabricant ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Intervalle de fluctuation simplifié au seuil de $95\,\%$
Soit une population dans laquelle une proportion $p$ possède un caractère donné. On prélève au hasard un échantillon de taille $n$.  
Sous les conditions **$n \ge 25$** et **$0{,}2 \le p \le 0{,}8$**, dans au moins $95\,\%$ des cas, la fréquence observée $f$ appartient à l'**intervalle de fluctuation** :
$$I = \left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$$
*(Formule plus précise avec la loi binomiale ou l'intervalle asymptotique : $\left[p - 1{,}96\sqrt{\dfrac{p(1 - p)}{n}} ;\; p + 1{,}96\sqrt{\dfrac{p(1 - p)}{n}}\right]$ lorsque $n \ge 30$, $np \ge 5$ et $n(1 - p) \ge 5$.)*

### 2. Règle de prise de décision (test d'hypothèse)
Pour tester si l'affirmation $p = p_0$ est crédible au vu d'une fréquence observée $f$ sur un échantillon de taille $n$ :
1. Calculer l'intervalle de fluctuation $I$ associé à $p_0$ et $n$.
2. **Si $f \in I$ :** On **ne rejette pas** l'hypothèse $p = p_0$ au seuil de $95\,\%$ (l'écart est compatible avec la fluctuation d'échantillonnage).
3. **Si $f \notin I$ :** On **rejette** l'hypothèse $p = p_0$ au risque d'erreur de $5\,\%$.

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Une usine annonce $30\,\%$ de pièces de catégorie A ($p = 0{,}30$). Sur un lot de $n = 100$ pièces, on observe $22$ pièces de catégorie A ($f = 0{,}22$). Que conclure au seuil de $95\,\%$ avec l'intervalle simplifié ?  
**Corrigé :**  
$n = 100 \ge 25$ et $0{,}2 \le 0{,}30 \le 0{,}8$ : les conditions sont vérifiées.  
$\dfrac{1}{\sqrt{n}} = \dfrac{1}{\sqrt{100}} = 0{,}10$.  
$I = [0{,}30 - 0{,}10 ;\; 0{,}30 + 0{,}10] = [0{,}20 ;\; 0{,}40]$.  
Comme $f = 0{,}22 \in [0{,}20 ;\; 0{,}40]$, on **accepte** (on ne rejette pas) l'annonce de l'usine au seuil de $95\,\%$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'intervalle de fluctuation simplifié au seuil de $95\,\%$ pour une proportion $p$ et une taille $n$ est :  
A. $\left[p - \dfrac{1}{n} ;\; p + \dfrac{1}{n}\right]$  
B. $\left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$  
C. $\left[f - \dfrac{1}{\sqrt{n}} ;\; f + \dfrac{1}{\sqrt{n}}\right]$  
D. $[0 ; 1]$  
*Réponse correcte :* B — La demi-amplitude simplifiée vaut $\dfrac{1}{\sqrt{n}}$ autour de $p$.

**Question 2 :** Les conditions d'application de l'intervalle simplifié $\left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$ sont :  
A. $n \ge 10$ et $0 \le p \le 1$  
B. $n \ge 25$ et $0{,}2 \le p \le 0{,}8$  
C. $n \ge 100$ uniquement  
D. $p = 0{,}5$ uniquement  
*Réponse correcte :* B — Conditions standard du programme.

**Question 3 :** Pour $p = 0{,}50$ et $n = 400$, quel est l'intervalle de fluctuation simplifié ?  
A. $[0{,}40 ; 0{,}60]$  
B. $[0{,}45 ; 0{,}55]$  
C. $[0{,}49 ; 0{,}51]$  
D. $[0{,}25 ; 0{,}75]$  
*Réponse correcte :* B — $\dfrac{1}{\sqrt{400}} = \dfrac{1}{20} = 0{,}05$, donc $[0{,}50 - 0{,}05 ; 0{,}50 + 0{,}05]$.

**Question 4 :** Si la fréquence observée $f$ n'appartient PAS à l'intervalle de fluctuation $I$, alors au seuil de $95\,\%$ :  
A. On accepte l'hypothèse sur $p$  
B. On rejette l'hypothèse sur $p$  
C. On augmente $p$  
D. Le calcul est impossible  
*Réponse correcte :* B — L'écart est trop grand pour être dû au seul hasard de l'échantillonnage.

**Question 5 :** Lorsque la taille $n$ de l'échantillon augmente, la largeur de l'intervalle de fluctuation :  
A. Augmente  
B. Diminue  
C. Reste constante  
D. Devient négative  
*Réponse correcte :* B — Quand $n$ augmente, $\dfrac{1}{\sqrt{n}}$ diminue : l'estimation est plus précise.

**Question 6 :** Pour $p = 0{,}6$ et $n = 100$, la fréquence observée est $f = 0{,}48$. Quelle décision prend-on ?  
A. On rejette $p = 0{,}6$  
B. On ne rejette pas $p = 0{,}6$  
C. On conclut que $p = 0{,}48$  
D. On ne peut pas conclure  
*Réponse correcte :* A — $I = [0{,}5 ; 0{,}7]$, et $0{,}48 \notin [0{,}5 ; 0{,}7]$.

**Question 7 :** L'amplitude totale de l'intervalle $\left[p - \dfrac{1}{\sqrt{n}} ;\; p + \dfrac{1}{\sqrt{n}}\right]$ vaut :  
A. $\dfrac{1}{\sqrt{n}}$  
B. $\dfrac{2}{\sqrt{n}}$  
C. $\dfrac{1}{n}$  
D. $2p$  
*Réponse correcte :* B — $\left(p + \dfrac{1}{\sqrt{n}}\right) - \left(p - \dfrac{1}{\sqrt{n}}\right) = \dfrac{2}{\sqrt{n}}$.

**Question 8 :** Le seuil de $95\,\%$ signifie que si l'hypothèse sur $p$ est vraie, la probabilité que $f \notin I$ est inférieure à :  
A. $95\,\%$  
B. $5\,\%$  
C. $50\,\%$  
D. $1\,\%$  
*Réponse correcte :* B — Le risque d'erreur de première espèce est de $1 - 0{,}95 = 0{,}05 = 5\,\%$.
