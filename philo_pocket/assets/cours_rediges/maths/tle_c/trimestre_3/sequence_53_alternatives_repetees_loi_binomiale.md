# SÉQUENCE 53 : ALTERNATIVES RÉPÉTÉES (SCHÉMA DE BERNOULLI ET LOI BINOMIALE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 10 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Modéliser une répétition d'épreuves indépendantes** par un schéma de Bernoulli de paramètres $n$ et $p$.
2. **Appliquer la loi binomiale $\mathcal{B}(n ; p)$** : $P(X = k) = \dbinom{n}{k} p^k (1 - p)^{n-k}$, $E(X) = np$, $V(X) = np(1 - p)$.
3. **Déterminer la taille minimale $n$ d'un échantillon** pour atteindre un seuil de probabilité donné ($P(X \ge 1) \ge 1 - \alpha$).

---

## I. Activité préparatoire
Un tireur touche sa cible avec une probabilité $p = 0{,}3$ à chaque tir indépendant.
Combien de fois doit-il tirer au minimum pour que la probabilité de toucher la cible **au moins une fois** dépasse $0{,}99$ ?

---

## II. Cours structuré et Savoirs fondamentaux

- **Schéma de Bernoulli :** répétition de $n$ épreuves de Bernoulli identiques et indépendantes, chacune de probabilité de succès $p \in [0 ; 1]$.
- **Loi binomiale $X \sim \mathcal{B}(n ; p)$ :**
  $$P(X = k) = \dbinom{n}{k} p^k (1 - p)^{n-k} \quad (0 \le k \le n)$$
  $$E(X) = np, \qquad V(X) = np(1 - p), \qquad \sigma(X) = \sqrt{np(1 - p)}$$
- **Seuil pour « au moins un succès » :** $P(X \ge 1) = 1 - (1 - p)^n$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Seuil d'échantillonnage
Résoudre l'activité préparatoire ($p = 0{,}3$, $P(X \ge 1) > 0{,}99$).

**Corrigé :**
$P(X \ge 1) = 1 - (0{,}7)^n > 0{,}99 \Longleftrightarrow (0{,}7)^n < 0{,}01$.
Par $\ln$ (strictement croissante) :
$$n\,\ln(0{,}7) < \ln(0{,}01) \Longleftrightarrow n > \dfrac{\ln(0{,}01)}{\ln(0{,}7)} \approx \dfrac{-4{,}605}{-0{,}357} \approx 12{,}91$$
*(Attention : $\ln(0{,}7) < 0$, donc le sens de l'inégalité change lors de la division !)*
Il faut donc au minimum **$n = 13$ tirs**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Si $X \sim \mathcal{B}(10 ; 0{,}3)$, alors $P(X \ge 1)$ vaut :  
A. $0{,}3^{10}$  
B. $1 - 0{,}7^{10}$  
C. $1 - 0{,}3^{10}$  
D. $10 \times 0{,}3$  
*Réponse correcte :* B — *Explication :* $1 - P(X = 0) = 1 - (1 - 0{,}3)^{10}$.

**Question 2 :** La variance de $X \sim \mathcal{B}(50 ; 0{,}2)$ est :  
A. $10$  
B. $8$  
C. $40$  
D. $2{,}83$  
*Réponse correcte :* B — *Explication :* $V(X) = 50 \times 0{,}2 \times 0{,}8 = 8$.
