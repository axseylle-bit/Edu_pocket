# TP 8 : ALGORITHMIQUE (BOUCLES NON BORNÉES `TANT QUE`)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du TP
1. **Utiliser une boucle `TantQue ... Faire ... FinTantQue`** pour rechercher un seuil.
2. **Distinguer** boucle bornée (`Pour`) et boucle non bornée (`TantQue`).

---

## I. Activité dirigée : Placement bancaire
On place $100\,000$ FCFA à $5\,\%$ d'intérêts composés par an ($C_{n+1} = 1{,}05\,C_n$).
Écrire un algorithme avec `TantQue` qui détermine au bout de combien d'années le capital dépasse $150\,000$ FCFA.

```text
Variables : C : réel ; n : entier
Début
    C ← 100000
    n ← 0
    TantQue C ≤ 150000 Faire
        C ← C * 1.05
        n ← n + 1
    FinTantQue
    Afficher(n)
Fin
```

---

## II. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** On utilise une boucle `TantQue` lorsque :  
A. On connaît exactement le nombre d'itérations à l'avance  
B. On ne connaît pas à l'avance le nombre d'itérations (condition d'arrêt)  
C. On veut afficher un texte une seule fois  
D. Il n'y a aucune variable  
*Réponse correcte :* B — La boucle continue tant que la condition est vraie.

**Question 2 :** Dans `n ← 1 ; TantQue n < 5 Faire n ← n + 2 FinTantQue`, quelle est la valeur finale de `n` ?  
A. $3$  
B. $5$  
C. $7$  
D. $4$  
*Réponse correcte :* B — $1 \rightarrow 3 \rightarrow 5$ (où $5 < 5$ est faux, arrêt).

**Question 3 :** Si la condition du `TantQue` est fausse dès le départ, la boucle s'exécute :  
A. $1$ fois  
B. $0$ fois  
C. À l'infini  
D. $2$ fois  
*Réponse correcte :* B — La condition est testée avant d'entrer dans la boucle.

**Question 4 :** Si la condition reste toujours vraie dans un `TantQue`, on obtient :  
A. Une erreur de type  
B. Une boucle infinie  
C. `0`  
D. Un tableau  
*Réponse correcte :* B — L'algorithme ne s'arrête jamais.

**Question 5 :** Dans l'activité bancaire, le compteur d'années `n` est initialisé à :  
A. $100\,000$  
B. $0$  
C. $1{,}05$  
D. $150\,000$  
*Réponse correcte :* B — Au départ ($n = 0$), le capital vaut $100\,000$.

**Question 6 :** Que fait `n ← n + 1` dans une boucle ?  
A. Remet `n` à zéro  
B. Incrémente le compteur de $1$  
C. Multiplie `n` par $2$  
D. Affiche `n`  
*Réponse correcte :* B — Compte le nombre de tours de boucle.

**Question 7 :** Après `k ← 10 ; TantQue k > 6 Faire k ← k - 2 FinTantQue`, `k` vaut :  
A. $8$  
B. $6$  
C. $4$  
D. $0$  
*Réponse correcte :* B — $10 \rightarrow 8 \rightarrow 6$ (et $6 > 6$ est faux).

**Question 8 :** Le mot-clé qui termine la boucle est :  
A. `FinSi`  
B. `FinTantQue`  
C. `FinPour`  
D. `Sinon`  
*Réponse correcte :* B — Fermeture du bloc `TantQue`.
