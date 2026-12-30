# TP 10 : ALGORITHMIQUE (APPLICATIONS ÉCONOMIQUES)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du TP
1. **Modéliser un barème par tranches** (électricité, impôt, livraison) en algorithme.
2. **Tester et tracer** un algorithme de calcul commercial.

---

## I. Activité dirigée : Tarif de livraison
Une société facture $1\,000$ FCFA jusqu'à $5\text{ kg}$, puis $200$ FCFA par kg supplémentaire au-delà de $5\text{ kg}$.

```text
Variables : m, prix : réels
Début
    Lire(m)
    Si m ≤ 5 Alors
        prix ← 1000
    Sinon
        prix ← 1000 + 200 * (m - 5)
    FinSi
    Afficher(prix)
Fin
```

---

## II. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour $m = 3\text{ kg}$, l'algorithme ci-dessus affiche :  
A. $600$  
B. $1\,000$  
C. $1\,600$  
D. $200$  
*Réponse correcte :* B — $3 \le 5$ donne $1\,000$ FCFA.

**Question 2 :** Pour $m = 8\text{ kg}$, l'algorithme affiche :  
A. $1\,000$  
B. $1\,600$  
C. $2\,600$  
D. $600$  
*Réponse correcte :* B — $1\,000 + 200 \times (8 - 5) = 1\,600$ FCFA.

**Question 3 :** La variable d'entrée de cet algorithme est :  
A. `prix`  
B. `m`  
C. `1000`  
D. `200`  
*Réponse correcte :* B — Lue via `Lire(m)`.

**Question 4 :** Pour appliquer une TVA de $18\,\%$ à un montant `HT`, on écrit :  
A. `TTC ← HT + 18`  
B. `TTC ← HT * 1.18`  
C. `TTC ← HT * 0.18`  
D. `TTC ← HT / 1.18`  
*Réponse correcte :* B — Coefficient multiplicateur $1 + 0{,}18 = 1{,}18$.

**Question 5 :** Pour calculer la moyenne de $n$ prix stockés dans une boucle, on divise `Somme` par :  
A. `i`  
B. `n`  
C. `100`  
D. `2`  
*Réponse correcte :* B — Nombre total de prix.

**Question 6 :** Une remise de $20\,\%$ correspond au coefficient multiplicateur :  
A. $0{,}20$  
B. $0{,}80$  
C. $1{,}20$  
D. $0{,}08$  
*Réponse correcte :* B — $1 - 0{,}20 = 0{,}80$.

**Question 7 :** L'instruction `Afficher(prix)` est exécutée :  
A. Uniquement dans le `Si`  
B. Après `FinSi`, dans tous les cas  
C. Jamais  
D. Deux fois  
*Réponse correcte :* B — Placée après la structure conditionnelle.

**Question 8 :** Le test `m ≤ 5` est faux lorsque :  
A. `m = 5`  
B. `m > 5`  
C. `m = 0`  
D. `m < 5`  
*Réponse correcte :* B — Strictement supérieur à $5$.
