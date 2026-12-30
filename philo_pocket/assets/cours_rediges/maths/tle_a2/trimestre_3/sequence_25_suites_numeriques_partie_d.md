# SÉQUENCE 25 : SUITES NUMÉRIQUES (PARTIE D : TD INTÉRÊTS SIMPLES, COMPOSÉS ET DÉMOGRAPHIE)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 5 du 3ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Modéliser un placement à intérêts simples** par une suite arithmétique.
2. **Modéliser un placement à intérêts composés** ou une **évolution démographique à taux constant** par une suite géométrique.
3. **Déterminer un rang (durée)** à l'aide du logarithme népérien $\ln$.

---

## I. Activité préparatoire
Un capital de $500\,000\text{ FCFA}$ est placé à **Libreville** pendant $3$ ans au taux annuel de $6\,\%$.
1. Calculer le capital final à **intérêts simples** (chaque année rapporte $6\,\%$ du capital initial).
2. Calculer le capital final à **intérêts composés** (chaque année rapporte $6\,\%$ du capital acquis l'année précédente).

---

## II. Modèles mathématiques (Finance & Démographie)

- **Intérêts simples (Suite arithmétique) :**
  Chaque année, on ajoute le même intérêt $I = C_0 \times t$.
  $$C_n = C_0 + n(C_0 \times t) = C_0(1 + nt)$$
- **Intérêts composés & Démographie (Suite géométrique) :**
  Augmenter de $t\,\%$ revient à multiplier par $q = 1 + \dfrac{t}{100}$ (diminuer de $t\,\%$ revient à multiplier par $q = 1 - \dfrac{t}{100}$).
  $$C_n = C_0 \times \left(1 + \dfrac{t}{100}\right)^{n}$$

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Placement financier
Une somme de $400\,000\text{ FCFA}$ est placée à intérêts composés au taux annuel de $5\,\%$.
1. Exprimer le capital $C_n$ au bout de $n$ années.
2. Calculer $C_4$ (arrondi au FCFA près).
3. Au bout de combien d'années le capital dépassera-t-il $550\,000\text{ FCFA}$ ?

**Corrigé :**
1. $(C_n)$ est géométrique de premier terme $C_0 = 400\,000$ et de raison $q = 1 + 0{,}05 = 1{,}05$, donc $C_n = 400\,000 \times (1{,}05)^{n}$.
2. $C_4 = 400\,000 \times (1{,}05)^{4} \approx 486\,203\text{ FCFA}$.
3. $400\,000 \times (1{,}05)^{n} > 550\,000 \Leftrightarrow (1{,}05)^{n} > 1{,}375$.
   On applique $\ln$ : $n\,\ln(1{,}05) > \ln(1{,}375) \Leftrightarrow n > \dfrac{\ln(1{,}375)}{\ln(1{,}05)} \approx 6{,}53$.
   Le capital dépassera $550\,000\text{ FCFA}$ au bout de **$7$ ans**.

### Exercice 2 : Démographie
La population d'une commune est de $25\,000$ habitants en 2026 et augmente de $3\,\%$ par an. Quelle sera sa population estimée en 2031 ($n = 5$) ?

**Corrigé :**
$P_5 = 25\,000 \times (1{,}03)^{5} \approx 28\,982\text{ habitants}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Augmenter une population de $4\,\%$ par an correspond à une suite géométrique de raison :  
A. $0{,}04$  
B. $1{,}04$  
C. $1{,}4$  
D. $0{,}96$  
*Réponse correcte :* B — *Explication :* $q = 1 + \dfrac{4}{100} = 1{,}04$.

**Question 2 :** Un capital de $100\,000\text{ FCFA}$ placé à intérêts **simples** à $5\,\%$ l'an vaut au bout de $4$ ans :  
A. $120\,000\text{ FCFA}$  
B. $121\,551\text{ FCFA}$  
C. $105\,000\text{ FCFA}$  
D. $125\,000\text{ FCFA}$  
*Réponse correcte :* A — *Explication :* $C_4 = 100\,000(1 + 4 \times 0{,}05) = 120\,000\text{ FCFA}$.
