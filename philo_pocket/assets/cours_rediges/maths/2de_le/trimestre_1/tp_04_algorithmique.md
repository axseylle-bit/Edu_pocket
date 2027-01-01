# TP 4 : ALGORITHMIQUE (STRUCTURES CONDITIONNELLES)

**Discipline :** Mathématiques  
**Classe :** Seconde Littéraire & Économique (2nde LE & STMG) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 12 du 1er Trimestre  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du TP
À l'issue de ce TP, l'élève de 2nde LE/STMG doit être capable de :
1. **Utiliser une instruction conditionnelle** `Si ... Alors ... Sinon ... FinSi` dans un algorithme.
2. **Traduire une règle de gestion commerciale** (remise par palier, mention d'examen) en algorithme.

---

## I. Activité dirigée : Attribution de mention
Écrire un algorithme qui lit une moyenne $m \in [0 ; 20]$ et affiche `"Admis"` si $m \ge 10$, et `"Ajourné"` sinon.

---

## II. Exercices pratiques & Corrigés

```text
Variables : m : réel
Début
    Lire(m)
    Si m ≥ 10 Alors
        Afficher("Admis")
    Sinon
        Afficher("Ajourné")
    FinSi
Fin
```

---

## III. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans `Si x > 5 Alors A ← 1 Sinon A ← 0 FinSi`, si `x = 5`, que vaut `A` ?  
A. `1`  
B. `0`  
C. `5`  
D. Erreur  
*Réponse correcte :* B — `5 > 5` est faux, on exécute la branche `Sinon`.

**Question 2 :** Le mot-clé qui termine une structure conditionnelle est :  
A. `Fin`  
B. `FinSi`  
C. `Alors`  
D. `Sinon`  
*Réponse correcte :* B — `FinSi` ferme le bloc `Si`.

**Question 3 :** Si `n = 12`, la condition `(n ≥ 10) ET (n ≤ 15)` vaut :  
A. `Faux`  
B. `Vrai`  
C. `12`  
D. Indéfini  
*Réponse correcte :* B — Les deux conditions sont vraies.

**Question 4 :** La condition `(a = 0) OU (b = 0)` est vraie si :  
A. Uniquement les deux valent $0$  
B. Au moins l'un des deux vaut $0$  
C. Aucun ne vaut $0$  
D. `a = b` non nul  
*Réponse correcte :* B — Définition du `OU` logique.

**Question 5 :** Que fait l'algorithme `Si x < 0 Alors x ← -x FinSi` ?  
A. Il calcule $x^{2}$  
B. Il calcule $|x|$ (la valeur absolue)  
C. Il annule $x$  
D. Il change toujours le signe de $x$  
*Réponse correcte :* B — Rend positif un nombre négatif et laisse intact un positif.

**Question 6 :** Dans `Si C Alors ...`, `C` est une expression de type :  
A. Entier  
B. Booléen  
C. Chaîne  
D. Réel  
*Réponse correcte :* B — Une condition est `Vrai` ou `Faux`.

**Question 7 :** Peut-on imbriquer un `Si` à l'intérieur d'un autre `Si` ?  
A. Jamais  
B. Oui, pour traiter plus de deux cas (ex. mentions)  
C. Uniquement en base 2  
D. Seulement sans `Sinon`  
*Réponse correcte :* B — Conditions imbriquées.

**Question 8 :** Si `prix = 10000` et `Si prix ≥ 10000 Alors prix ← prix * 0,9 FinSi`, le prix affiché est :  
A. $10\,000$  
B. $9\,000$  
C. $1\,000$  
D. $11\,000$  
*Réponse correcte :* B — Remise de $10\,\%$ appliquée car $10\,000 \ge 10\,000$.
