# SÉQUENCE 1 : RAISONNEMENT LOGIQUE (QUANTIFICATEURS, IMPLICATION, CONTRAPOSÉE, ABSURDE)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 1 (Semaine 1 du 1er Trimestre)  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Identifier et formuler une proposition mathématique** et sa négation logique.
2. **Utiliser correctement les quantificateurs** universel ($\forall$) et existentiel ($\exists$) et écrire la négation d'une proposition quantifiée.
3. **Distinguer implication ($P \Rightarrow Q$), réciproque ($Q \Rightarrow P$), contraposée ($\neg Q \Rightarrow \neg P$) et équivalence ($P \Leftrightarrow Q$)**.
4. **Rédiger une démonstration par contraposée** et une **démonstration par l'absurde**.
5. **Analyser la validité d'un raisonnement** dans des situations scientifiques ou de la vie courante au Gabon.

---

## I. Activité préparatoire
Au port à bois d'**Owendo**, un règlement stipule : « Si un conteneur est certifié *Okoumé Export*, alors son taux d'humidité est inférieur ou égal à 15 % ».
1. Un inspecteur constate qu'un conteneur a un taux d'humidité de 18 %. Peut-il en déduire que ce conteneur n'est pas certifié *Okoumé Export* ?
2. Un second conteneur a un taux d'humidité de 12 %. Est-il obligatoirement certifié *Okoumé Export* ?
3. Quelle condition minimale suffit pour prouver que l'affirmation « Tous les conteneurs du quai B sont conformes » est fausse ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Propositions et connecteurs logiques
- Une **proposition** (ou assertion) est un énoncé mathématique qui est soit **vrai** ($V$), soit **faux** ($F$), jamais les deux à la fois.
- La **négation** d'une proposition $P$, notée $\neg P$ (ou $\overline{P}$), est vraie lorsque $P$ est fausse, et fausse lorsque $P$ est vraie.
- **Conjonction ($P \land Q$, « $P$ et $Q$ ») :** vraie uniquement lorsque $P$ et $Q$ sont toutes les deux vraies.
- **Disjonction ($P \lor Q$, « $P$ ou $Q$ ») :** vraie dès qu'au moins l'une des deux propositions est vraie.
- **Lois de De Morgan :** $\neg(P \land Q) \Leftrightarrow (\neg P) \lor (\neg Q)$ et $\neg(P \lor Q) \Leftrightarrow (\neg P) \land (\neg Q)$.

#### B. Quantificateurs universel ($\forall$) et existentiel ($\exists$)
- **Quantificateur universel ($\forall$ — « pour tout » / « quel que soit ») :** $\forall x \in E,\; P(x)$ signifie que tout élément $x$ de l'ensemble $E$ vérifie $P(x)$.
  - *Pour infirmer* $\forall x \in E,\; P(x)$, il suffit de trouver un **contre-exemple** $x_0 \in E$ tel que $P(x_0)$ soit fausse.
- **Quantificateur existentiel ($\exists$ — « il existe au moins un ») :** $\exists x \in E,\; P(x)$ signifie qu'au moins un élément $x$ de $E$ vérifie $P(x)$.
- **Négation des quantificateurs :**
  - $\neg(\forall x \in E,\; P(x)) \Leftrightarrow \exists x \in E,\; \neg P(x)$
  - $\neg(\exists x \in E,\; P(x)) \Leftrightarrow \forall x \in E,\; \neg P(x)$

#### C. Implication, réciproque, contraposée et équivalence
- **Implication ($P \Rightarrow Q$) :** « Si $P$, alors $Q$ ». Elle n'est fausse que dans le seul cas où $P$ est vraie et $Q$ est fausse.
- **Réciproque :** $Q \Rightarrow P$. Attention : $P \Rightarrow Q$ vraie n'entraîne pas que $Q \Rightarrow P$ soit vraie.
- **Contraposée :** $\neg Q \Rightarrow \neg P$. Une implication et sa contraposée ont **toujours la même valeur de vérité** : $(P \Rightarrow Q) \Leftrightarrow (\neg Q \Rightarrow \neg P)$.
- **Équivalence ($P \Leftrightarrow Q$) :** « $P$ si et seulement si $Q$ », c'est-à-dire $(P \Rightarrow Q) \land (Q \Rightarrow P)$.

#### D. Deux modes de raisonnement essentiels au lycée
1. **Raisonnement par contraposée :** Pour démontrer $P \Rightarrow Q$, on suppose $\neg Q$ vraie et on démontre $\neg P$.
   - *Exemple :* Soit $n \in \mathbb{N}$. Montrons que si $n^{2}$ est pair, alors $n$ est pair. Par contraposée, supposons $n$ impair : $n = 2k + 1$ ($k \in \mathbb{N}$), alors $n^{2} = 4k^{2} + 4k + 1 = 2(2k^{2} + 2k) + 1$, donc $n^{2}$ est impair. CQFD.
2. **Raisonnement par l'absurde :** Pour démontrer une proposition $P$, on suppose $\neg P$ vraie et on aboutit à une contradiction logique.
   - *Exemple classique :* Démontrer que $\sqrt{2} \notin \mathbb{Q}$ en supposant $\sqrt{2} = \dfrac{p}{q}$ irréductible ($p, q \in \mathbb{N}^{*}$), ce qui conduit à $p$ et $q$ tous deux pairs (contradiction).

---

## III. Travaux Dirigés progressifs (Niveaux 1, 2 et 3)

### Niveau 1 : Négations et contre-exemples
1. Écrire la négation de chacune des propositions suivantes :
   a. $P_1$ : « $\forall x \in \mathbb{R},\; x^{2} \ge 0$ ».
   b. $P_2$ : « $\exists x \in \mathbb{R},\; x^{2} - 4 = 0$ ».
   c. $P_3$ : « $\forall n \in \mathbb{N},\; n$ est premier ou $n$ est pair ».
2. Donner un contre-exemple pour montrer que la proposition « $\forall x \in \mathbb{R},\; x^{2} \ge x$ » est fausse.

### Niveau 2 : Implication, réciproque et contraposée
Soit $x \in \mathbb{R}$. On considère l'implication : « Si $x > 3$, alors $x^{2} > 9$ ».
1. Cette implication est-elle vraie ?
2. Énoncer sa réciproque. Est-elle vraie ? Justifier.
3. Énoncer sa contraposée.

### Niveau 3 : Démonstrations par contraposée et par l'absurde
1. **Par contraposée :** Soient $a$ et $b$ deux réels. Montrer que si $a + b > 10$, alors $a > 5$ ou $b > 5$.
2. **Par l'absurde :** Montrer que pour tout réel $x \neq -1$, on a $\dfrac{x}{x + 1} \neq 1$.

---

## Solutions détaillées des Travaux Dirigés

### Niveau 1
1. a. $\neg P_1$ : « $\exists x \in \mathbb{R},\; x^{2} < 0$ ».  
   b. $\neg P_2$ : « $\forall x \in \mathbb{R},\; x^{2} - 4 \neq 0$ ».  
   c. $\neg P_3$ : « $\exists n \in \mathbb{N},\; n$ n'est pas premier et $n$ est impair ».
2. Pour $x = \dfrac{1}{2} \in \mathbb{R}$, on a $x^{2} = \dfrac{1}{4} < \dfrac{1}{2} = x$. Donc la proposition est fausse.

### Niveau 2
1. Oui, car sur $[0 ; +\infty[$, la fonction carré est croissante : $x > 3 > 0 \Rightarrow x^{2} > 3^{2} = 9$.
2. Réciproque : « Si $x^{2} > 9$, alors $x > 3$ ». Elle est **fausse** : pour $x = -4$, $(-4)^{2} = 16 > 9$, mais $-4 \le 3$.
3. Contraposée : « Si $x^{2} \le 9$, alors $x \le 3$ ».

### Niveau 3
1. Contraposée : supposons $a \le 5$ et $b \le 5$. En additionnant membre à membre, on obtient $a + b \le 10$, ce qui est la négation de $a + b > 10$. L'implication initiale est donc vraie.
2. Supposons par l'absurde qu'il existe $x \in \mathbb{R} \setminus \{-1\}$ tel que $\dfrac{x}{x + 1} = 1$. En multipliant par $x + 1 \neq 0$, on obtient $x = x + 1$, soit $0 = 1$, ce qui est absurde. Donc $\dfrac{x}{x + 1} \neq 1$.

---

## IV. Évaluation Sommative & Mini-Quiz (8 questions)

**Question 1 :** Quelle est la négation de « $\forall x \in \mathbb{R},\; f(x) > 0$ » ?  
A. $\forall x \in \mathbb{R},\; f(x) \le 0$  
B. $\exists x \in \mathbb{R},\; f(x) \le 0$  
C. $\exists x \in \mathbb{R},\; f(x) < 0$  
D. $\forall x \in \mathbb{R},\; f(x) < 0$  
*Réponse correcte :* B  
*Explication :* La négation de $\forall$ est $\exists$, et la négation de $> 0$ est $\le 0$.

**Question 2 :** La contraposée de $P \Rightarrow Q$ est :  
A. $Q \Rightarrow P$  
B. $\neg P \Rightarrow \neg Q$  
C. $\neg Q \Rightarrow \neg P$  
D. $P \land \neg Q$  
*Réponse correcte :* C  
*Explication :* La contraposée inverse l'ordre et nie chaque proposition : $\neg Q \Rightarrow \neg P$.

**Question 3 :** Pour prouver qu'une proposition universelle $\forall x \in E,\; P(x)$ est fausse, il suffit :  
A. De trouver un seul $x \in E$ qui vérifie $P(x)$  
B. De trouver un seul $x \in E$ qui ne vérifie pas $P(x)$  
C. De vérifier $P(x)$ pour trois valeurs  
D. De prouver la réciproque  
*Réponse correcte :* B  
*Explication :* Un seul contre-exemple suffit à réfuter une assertion universelle.

**Question 4 :** L'implication « Si $x = 2$, alors $x^{2} = 4$ » a une réciproque qui est :  
A. Vraie  
B. Fausse (car $(-2)^{2} = 4$)  
C. Équivalente  
D. Absurde  
*Réponse correcte :* B  
*Explication :* $x = -2$ vérifie $x^{2} = 4$ sans être égal à $2$.

**Question 5 :** Dans la négation de « $P$ et $Q$ », on obtient :  
A. $(\neg P)$ et $(\neg Q)$  
B. $(\neg P)$ ou $(\neg Q)$  
C. $P$ ou $\neg Q$  
D. $Q \Rightarrow P$  
*Réponse correcte :* B  
*Explication :* C'est la première loi de De Morgan.

**Question 6 :** Le raisonnement par l'absurde consiste à :  
A. Tester des valeurs numériques au hasard  
B. Supposer le contraire de ce qu'on veut prouver et trouver une contradiction  
C. Démontrer la réciproque  
D. Utiliser une figure géométrique  
*Réponse correcte :* B  
*Explication :* Si $\neg P$ mène à une contradiction, alors $P$ est nécessairement vraie.

**Question 7 :** Laquelle des implications suivantes est vraie pour tout $x \in \mathbb{R}$ ?  
A. $x^{2} = 9 \Rightarrow x = 3$  
B. $x \ge 2 \Rightarrow x^{2} \ge 4$  
C. $x < 1 \Rightarrow x^{2} < 1$  
D. $x \neq 0 \Rightarrow x > 0$  
*Réponse correcte :* B  
*Explication :* Si $x \ge 2 > 0$, alors $x^{2} \ge 4$. Les autres admettent des contre-exemples ($-3$, $-2$, $-1$).

**Question 8 :** Si $P \Rightarrow Q$ est fausse, que peut-on affirmer ?  
A. $P$ est fausse et $Q$ est vraie  
B. $P$ est vraie et $Q$ est fausse  
C. $P$ et $Q$ sont fausses  
D. $P$ et $Q$ sont vraies  
*Réponse correcte :* B  
*Explication :* Une implication n'est fausse que lorsque l'hypothèse $P$ est vraie et la conclusion $Q$ est fausse.
