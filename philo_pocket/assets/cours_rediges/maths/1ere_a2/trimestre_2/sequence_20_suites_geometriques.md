# SÉQUENCE 20 : SUITES GÉOMÉTRIQUES

**Discipline :** Mathématiques  
**Classe :** Première Littéraire (1ère A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 9 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
1. **Reconnaître et définir une suite géométrique** de raison $q$ (évolutions à taux constant).
2. **Calculer le terme général $u_n$** à partir de $u_0$ ou de $u_p$.
3. **Calculer la somme des termes consécutifs**, notamment $1 + q + \dots + q^{n}$.

---

## I. Activité préparatoire
Le nombre d'abonnés d'un journal est de $2\,000$ en $2024$ et augmente de $10\,\%$ chaque année.
1. Calculer le nombre d'abonnés en $2025$ et en $2026$.
2. Par quel nombre fixe multiplie-t-on le nombre d'abonnés chaque année ?

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Définition et terme général
Une suite $(u_n)$ est **géométrique** s'il existe un réel fixe $q$ (**raison**) tel que :
$$u_{n+1} = q \cdot u_n$$
- Une évolution à taux constant $t\,\%$ correspond à une suite géométrique de raison $q = 1 + \dfrac{t}{100}$.
- **Terme général :** $u_n = u_0 \cdot q^{n}$, et plus généralement $u_n = u_p \cdot q^{n - p}$.

### 2. Somme de termes consécutifs (pour $q \neq 1$)
- $1 + q + q^{2} + \dots + q^{n} = \dfrac{1 - q^{n+1}}{1 - q}$.
- Formule générale :
  $$S = \text{premier terme} \times \dfrac{1 - q^{\text{nombre de termes}}}{1 - q}$$

---

## III. Exercices d'application & Corrigés

**Exercice 1 :** Soit $(u_n)$ géométrique avec $u_0 = 5$ et $q = 2$. Calculer $u_4$ et $S = u_0 + u_1 + u_2 + u_3 + u_4$.  
**Corrigé :** $u_4 = 5 \times 2^{4} = 5 \times 16 = 80$.  
Il y a $5$ termes : $S = 5 \times \dfrac{1 - 2^{5}}{1 - 2} = 5 \times \dfrac{-31}{-1} = 155$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $u_{n+1} = 1{,}06\, u_n$, la suite $(u_n)$ est géométrique de raison :  
A. $6$  
B. $1{,}06$  
C. $0{,}06$  
D. $0{,}94$  
*Réponse correcte :* B — $u_{n+1} = q \cdot u_n$ avec $q = 1{,}06$.

**Question 2 :** Si $u_0 = 2$ et $q = 3$, que vaut $u_3$ ?  
A. $18$  
B. $54$  
C. $11$  
D. $27$  
*Réponse correcte :* B — $2 \times 3^{3} = 2 \times 27 = 54$.

**Question 3 :** Une quantité baisse de $8\,\%$ par an. La raison $q$ associée est :  
A. $0{,}08$  
B. $0{,}92$  
C. $1{,}08$  
D. $-0{,}08$  
*Réponse correcte :* B — $1 - \dfrac{8}{100} = 0{,}92$.

**Question 4 :** La somme $1 + 3 + 9 + 27$ vaut :  
A. $39$  
B. $40$  
C. $81$  
D. $41$  
*Réponse correcte :* B — $\dfrac{1 - 3^{4}}{1 - 3} = \dfrac{80}{2} = 40$.

**Question 5 :** Si $u_1 = 4$ et $u_3 = 36$ (à termes positifs), alors $q$ vaut :  
A. $16$  
B. $9$  
C. $3$  
D. $4$  
*Réponse correcte :* C — $q^{2} = \dfrac{36}{4} = 9 \implies q = 3$.

**Question 6 :** La suite $u_n = 10 \times (0{,}5)^{n}$ est :  
A. Croissante  
B. Décroissante  
C. Constante  
D. Arithmétique  
*Réponse correcte :* B — $u_0 > 0$ et $0 < q < 1$, donc la suite décroît.

**Question 7 :** Combien de termes y a-t-il dans $1 + q + q^{2} + \dots + q^{7}$ ?  
A. $7$  
B. $8$  
C. $6$  
D. $9$  
*Réponse correcte :* B — De $q^{0}$ à $q^{7}$, il y a $7 + 1 = 8$ termes.

**Question 8 :** Si $q = 1$, la somme $u_0 + u_1 + \dots + u_4$ vaut :  
A. $u_0$  
B. $5u_0$  
C. $4u_0$  
D. $0$  
*Réponse correcte :* B — Les $5$ termes sont tous égaux à $u_0$.
