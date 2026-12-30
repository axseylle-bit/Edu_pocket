# SÉQUENCE 20 : SUITES GÉOMÉTRIQUES

**Discipline :** Mathématiques  
**Classe :** Première Littéraire et Économique (1ère A1 & B) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Reconnaître et définir une suite géométrique** de raison $q$ (évolutions successives à taux constant).
2. **Calculer le terme général $u_n$** à partir de $u_0$ ou d'un terme quelconque $u_p$.
3. **Calculer la somme des termes consécutifs**, notamment $1 + q + q^{2} + \dots + q^{n}$.

---

## I. Activité préparatoire
Un capital de $100\,000\text{ FCFA}$ est placé à intérêts composés au taux annuel de $5\,\%$. On note $C_n$ le capital au bout de $n$ années ($C_0 = 100\,000$).
1. Par quel nombre multiplie-t-on le capital chaque année ?
2. Calculer $C_1$, $C_2$, $C_3$, puis exprimer $C_n$ en fonction de $n$.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition
Une suite $(u_n)$ est **géométrique** s'il existe un réel fixe $q$, appelé **raison**, tel que pour tout $n$ :
$$u_{n+1} = q \cdot u_n$$
- Une évolution à taux constant de $t\,\%$ correspond à une suite géométrique de raison $q = 1 + \dfrac{t}{100}$.

### 2. Expression du terme général
- À partir de $u_0$ : $u_n = u_0 \cdot q^{n}$.
- À partir de $u_1$ : $u_n = u_1 \cdot q^{n - 1}$.
- Formule générale : $u_n = u_p \cdot q^{n - p}$.

### 3. Somme de termes consécutifs (pour $q \neq 1$)
- Somme des puissances de $q$ :
  $$1 + q + q^{2} + \dots + q^{n} = \dfrac{1 - q^{n+1}}{1 - q}$$
- Formule générale pour toute suite géométrique ($q \neq 1$) :
  $$S = \text{premier terme} \times \dfrac{1 - q^{\text{nombre de termes}}}{1 - q}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $(u_n)$ géométrique de premier terme $u_0 = 3$ et de raison $q = 2$. Calculer $u_5$ et $S = u_0 + u_1 + \dots + u_5$.  
**Corrigé :**  
$u_5 = 3 \times 2^{5} = 3 \times 32 = 96$.  
De $u_0$ à $u_5$, il y a $6$ termes :  
$$S = 3 \times \dfrac{1 - 2^{6}}{1 - 2} = 3 \times \dfrac{1 - 64}{-1} = 3 \times 63 = 189$$

**Exercice 2 :** Une entreprise produit $1\,000$ unités en $2025$ et augmente sa production de $10\,\%$ par an. Quelle sera sa production en $2028$ ?  
**Corrigé :** Suite géométrique de raison $q = 1{,}10$ et $P_0 = 1\,000$ (pour $2025$). En $2028$ ($n = 3$) :  
$P_3 = 1\,000 \times (1{,}10)^{3} = 1\,000 \times 1{,}331 = 1\,331$ unités.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $u_{n+1} = 0{,}85\, u_n$, la suite $(u_n)$ est géométrique de raison :  
A. $85$  
B. $0{,}85$  
C. $-0{,}15$  
D. $1{,}85$  
*Réponse correcte :* B — $u_{n+1} = q \cdot u_n$ avec $q = 0{,}85$.

**Question 2 :** Si $(u_n)$ est géométrique avec $u_0 = 4$ et $q = 3$, que vaut $u_3$ ?  
A. $12$  
B. $36$  
C. $108$  
D. $13$  
*Réponse correcte :* C — $u_3 = 4 \times 3^{3} = 4 \times 27 = 108$.

**Question 3 :** Une population diminue de $4\,\%$ par an. La suite modélisant cette population est géométrique de raison :  
A. $0{,}04$  
B. $0{,}96$  
C. $1{,}04$  
D. $-0{,}04$  
*Réponse correcte :* B — $q = 1 - \dfrac{4}{100} = 0{,}96$.

**Question 4 :** La somme $1 + 2 + 4 + 8 + 16 + 32$ vaut :  
A. $62$  
B. $63$  
C. $64$  
D. $31$  
*Réponse correcte :* B — $\dfrac{1 - 2^{6}}{1 - 2} = 64 - 1 = 63$.

**Question 5 :** Si $u_2 = 5$ et $u_4 = 45$ pour une suite géométrique à termes positifs, sa raison $q$ vaut :  
A. $20$  
B. $9$  
C. $3$  
D. $5$  
*Réponse correcte :* C — $q^{2} = \dfrac{u_4}{u_2} = \dfrac{45}{5} = 9$, et comme $q > 0$, $q = 3$.

**Question 6 :** La suite $(u_n)$ définie par $u_n = 7 \times 5^{n}$ est géométrique de premier terme $u_0$ et raison $q$ :  
A. $u_0 = 5, q = 7$  
B. $u_0 = 7, q = 5$  
C. $u_0 = 35, q = 5$  
D. $u_0 = 1, q = 5$  
*Réponse correcte :* B — $u_0 = 7 \times 5^{0} = 7$ et chaque terme est multiplié par $5$.

**Question 7 :** Si $u_0 > 0$ et $q > 1$, la suite géométrique $(u_n)$ est :  
A. Décroissante  
B. Croissante  
C. Constante  
D. Convergente vers $0$  
*Réponse correcte :* B — On multiplie des nombres positifs par un facteur $> 1$.

**Question 8 :** La somme $1 + q + q^{2} + \dots + q^{n}$ ($q \neq 1$) comporte combien de termes ?  
A. $n$  
B. $n - 1$  
C. $n + 1$  
D. $n + 2$  
*Réponse correcte :* C — De $q^{0}$ à $q^{n}$, il y a $n + 1$ termes.
