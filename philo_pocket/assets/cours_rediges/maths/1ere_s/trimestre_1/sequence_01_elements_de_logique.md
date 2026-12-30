# SÉQUENCE 1 : ÉLÉMENTS DE LOGIQUE (CONNECTEURS, IMPLICATION, QUANTIFICATEURS)

**Discipline :** Mathématiques  
**Classe :** Première Scientifique (1ère S & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 1 du 1er Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 1ère S/SI doit être capable de :
1. **Maîtriser les connecteurs logiques** ($\neg$, $\land$, $\lor$, $\Rightarrow$, $\Leftrightarrow$) et leurs tables de vérité.
2. **Nier toute proposition quantifiée** ($\forall$, $\exists$, $\exists!$).
3. **Rédiger rigoureusement** une démonstration par contraposée, par l'absurde, par disjonction des cas ou par **récurrence** (initiation).

---

## I. Activité préparatoire
Soit $n \in \mathbb{N}$. Montrer par disjonction des cas que pour tout $n \in \mathbb{N}$, l'entier $n(n + 1)$ est toujours pair.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Connecteurs, quantification et négation
- $\neg(P \land Q) \Leftrightarrow (\neg P) \lor (\neg Q)$ ; $\neg(P \lor Q) \Leftrightarrow (\neg P) \land (\neg Q)$.
- $\neg(P \Rightarrow Q) \Leftrightarrow P \land (\neg Q)$.
- $\neg(\forall x \in E,\; P(x)) \Leftrightarrow \exists x \in E,\; \neg P(x)$ ; $\neg(\exists x \in E,\; P(x)) \Leftrightarrow \forall x \in E,\; \neg P(x)$.
- **Quantificateur d'unicité ($\exists!$) :** « il existe un unique ».

### B. Modes de raisonnement
1. **Par contraposée :** prouver $\neg Q \Rightarrow \neg P$ pour établir $P \Rightarrow Q$.
2. **Par l'absurde :** supposer $\neg P$ et aboutir à une contradiction.
3. **Par disjonction des cas :** partitionner $E = E_1 \cup E_2$ et prouver $P(x)$ sur chaque partie.
4. **Par analyse-synthèse :** déterminer les conditions nécessaires (analyse), puis vérifier la suffisance (synthèse).

---

## III. Exercices d'application & Corrigés

### Exercice
1. Montrer par l'absurde que $\sqrt{3} \notin \mathbb{Q}$.
2. Résoudre par disjonction des cas dans $\mathbb{R}$ : $|x - 2| + |x + 3| = 7$.

**Corrigé :**  
1. Si $\sqrt{3} = \dfrac{p}{q}$ irréductible ($p, q \in \mathbb{N}^{*}$), alors $p^{2} = 3q^{2}$, donc $3 \mid p^{2} \Rightarrow 3 \mid p$ ($p = 3k$). Alors $9k^{2} = 3q^{2} \Rightarrow q^{2} = 3k^{2} \Rightarrow 3 \mid q$, contradiction avec $\text{PGCD}(p, q) = 1$.  
2. - $x \le -3$ : $-2x - 1 = 7 \Rightarrow x = -4 \le -3$ (valide).  
   - $-3 < x < 2$ : $5 = 7$ (impossible).  
   - $x \ge 2$ : $2x + 1 = 7 \Rightarrow x = 3 \ge 2$ (valide).  
   $S = \{-4 ; 3\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La négation de $P \Rightarrow Q$ est :  
A. $Q \Rightarrow P$  
B. $P \land (\neg Q)$  
C. $(\neg P) \Rightarrow (\neg Q)$  
D. $(\neg P) \lor Q$  
*Réponse correcte :* B — Une implication est fausse ssi $P$ est vraie et $Q$ est fausse.

**Question 2 :** La négation de « $\forall \varepsilon > 0,\; \exists \eta > 0,\; P(\varepsilon, \eta)$ » est :  
A. $\exists \varepsilon > 0,\; \forall \eta > 0,\; \neg P(\varepsilon, \eta)$  
B. $\forall \varepsilon > 0,\; \forall \eta > 0,\; \neg P(\varepsilon, \eta)$  
C. $\exists \varepsilon > 0,\; \exists \eta > 0,\; \neg P(\varepsilon, \eta)$  
D. $\forall \varepsilon \le 0,\; \exists \eta \le 0,\; P$  
*Réponse correcte :* A — Chaque quantificateur s'inverse et on nie $P$.

**Question 3 :** L'assertion « $\exists! x \in \mathbb{R},\; x^{2} = 4$ » est :  
A. Vraie  
B. Fausse (il existe deux solutions : $-2$ et $2$)  
C. Absurde  
D. Équivalente à $x = 2$  
*Réponse correcte :* B — $\exists!$ exige l'unicité.

**Question 4 :** L'ordre des quantificateurs dans $\forall x \in \mathbb{R},\; \exists y \in \mathbb{R},\; y > x$ :  
A. Peut être inversé sans changer le sens  
B. Ne peut pas être inversé (l'énoncé inversé est faux)  
C. Est toujours faux  
D. Signifie $y$ constant  
*Réponse correcte :* B — $\exists y \in \mathbb{R},\; \forall x \in \mathbb{R},\; y > x$ est faux ($\mathbb{R}$ n'est pas majoré).

**Question 5 :** Pour démontrer qu'une fonction se décompose de façon unique en somme d'une paire et d'une impaire, on utilise :  
A. Un contre-exemple  
B. L'analyse-synthèse  
C. La table de vérité  
D. La factorisation  
*Réponse correcte :* B — Analyse (unicité) puis synthèse (existence).

**Question 6 :** Si $P \Leftrightarrow Q$ est vraie, alors :  
A. $P$ et $Q$ ont toujours la même valeur de vérité  
B. $P$ est toujours vraie  
C. $Q$ est toujours fausse  
D. $\neg P \Rightarrow Q$  
*Réponse correcte :* A — Double implication.

**Question 7 :** La contraposée de « Si $n$ est multiple de $4$, alors $n$ est pair » est :  
A. Si $n$ est pair, alors $n$ est multiple de $4$  
B. Si $n$ est impair, alors $n$ n'est pas multiple de $4$  
C. Si $n$ n'est pas multiple de $4$, alors $n$ est impair  
D. Si $n$ est impair, alors $n$ est multiple de $4$  
*Réponse correcte :* B — $\neg Q \Rightarrow \neg P$.

**Question 8 :** Un raisonnement par disjonction des cas consiste à :  
A. Supposer le contraire  
B. Traiter séparément tous les cas possibles couvrant la situation  
C. Donner un seul exemple  
D. Négliger un cas  
*Réponse correcte :* B — Partition exhaustive des cas.
