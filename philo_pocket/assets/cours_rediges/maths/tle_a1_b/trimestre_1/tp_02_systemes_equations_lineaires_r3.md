# TP 2 : SYSTÈMES D'ÉQUATIONS LINÉAIRES DANS $\mathbb{R}^{3}$

**Discipline :** Mathématiques  
**Classe :** Terminale A1 & B (Tle A1 & B) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 2 (Semaine 2 du 1er Trimestre)  
**Quota horaire :** 4 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale A1 & B doit être capable de :
1. **Résoudre un système linéaire de $3$ équations à $3$ inconnues** $(x ; y ; z) \in \mathbb{R}^{3}$ par la méthode de substitution ou par la méthode du pivot de Gauss.
2. **Reconnaître les cas particuliers** (système impossible sans solution, système admettant une infinité de solutions).
3. **Mettre en équation un problème concret** (gestion, partage, tarification) à l'aide d'un système dans $\mathbb{R}^{3}$.

---

## I. Activité préparatoire
Une coopérative agricole de **Oyem** vend trois paniers types :
- Le panier A ($1\text{ kg}$ de manioc, $1\text{ kg}$ de banane, $1\text{ kg}$ d'arachide) coûte $4\,500\text{ FCFA}$.
- Le panier B ($2\text{ kg}$ de manioc, $1\text{ kg}$ de banane, $1\text{ kg}$ d'arachide) coûte $5\,500\text{ FCFA}$.
- Le panier C ($1\text{ kg}$ de manioc, $2\text{ kg}$ de banane, $2\text{ kg}$ d'arachide) coûte $8\,000\text{ FCFA}$.
En soustrayant la première information de la deuxième, déterminer directement le prix du kilogramme de manioc.

---

## II. Savoir-faire essentiels : Méthode du pivot de Gauss

Pour résoudre un système :
$$\begin{cases} a_1 x + b_1 y + c_1 z = d_1 & (L_1) \\ a_2 x + b_2 y + c_2 z = d_2 & (L_2) \\ a_3 x + b_3 y + c_3 z = d_3 & (L_3) \end{cases}$$

### Étapes de la méthode (triangularisation)
1. **Choix du pivot :** On place en $(L_1)$ une équation dont le coefficient de $x$ est non nul (de préférence $1$ ou $-1$).
2. **Élimination de $x$ dans $(L_2)$ et $(L_3)$ :** On remplace $(L_2)$ et $(L_3)$ par des combinaisons linéaires $L_2 \leftarrow \alpha L_2 + \beta L_1$ et $L_3 \leftarrow \gamma L_3 + \delta L_1$ afin d'annuler les termes en $x$.
3. **Élimination de $y$ dans $(L_3)$ :** À l'aide des deux dernières équations (qui ne contiennent plus que $y$ et $z$), on élimine $y$ dans $(L_3)$ pour obtenir une équation ne contenant que $z$.
4. **Remontée :** On calcule $z$ dans $(L_3)$, puis $y$ dans $(L_2)$, puis $x$ dans $(L_1)$. On note la solution sous forme d'un triplet : $S = \{(x ; y ; z)\}$.

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Pivot de Gauss direct
Résoudre dans $\mathbb{R}^{3}$ le système :
$$\begin{cases} x + y + z = 6 & (L_1) \\ 2x - y + z = 3 & (L_2) \\ x + 2y - z = 2 & (L_3) \end{cases}$$

**Corrigé :**
On élimine $x$ dans $(L_2)$ et $(L_3)$ :
- $L_2 \leftarrow L_2 - 2L_1$ donne $-3y - z = -9 \Leftrightarrow 3y + z = 9$ $(L_2')$.
- $L_3 \leftarrow L_3 - L_1$ donne $y - 2z = -4$ $(L_3')$.

On élimine $y$ entre $(L_2')$ et $(L_3')$ :
- $L_3'' \leftarrow 3L_3' - L_2'$ donne $-7z = -21 \Leftrightarrow z = 3$.

En remontant :
- Dans $(L_3')$ : $y - 2(3) = -4 \Rightarrow y = 2$.
- Dans $(L_1)$ : $x + 2 + 3 = 6 \Rightarrow x = 1$.
Donc $S = \{(1 ; 2 ; 3)\}$.

### Exercice 2 : Problème concret
Un lycée de **Port-Gentil** achète des manuels pour $3$ classes :
- $2$ lots de Maths, $1$ lot de Français et $1$ lot d'Anglais coûtent $65\,000\text{ FCFA}$.
- $1$ lot de Maths, $2$ lots de Français et $1$ lot d'Anglais coûtent $60\,000\text{ FCFA}$.
- $1$ lot de Maths, $1$ lot de Français et $2$ lots d'Anglais coûtent $55\,000\text{ FCFA}$.
Déterminer le prix unitaire de chaque lot.

**Corrigé :**
Soient $x$, $y$ et $z$ les prix respectifs (en milliers de FCFA) d'un lot de Maths, Français et Anglais :
$$\begin{cases} 2x + y + z = 65 \\ x + 2y + z = 60 \\ x + y + 2z = 55 \end{cases}$$
En additionnant les trois équations : $4(x + y + z) = 180 \Rightarrow x + y + z = 45$.
En soustrayant $x + y + z = 45$ à chaque équation :
- $x = 65 - 45 = 20$ ($20\,000\text{ FCFA}$) ;
- $y = 60 - 45 = 15$ ($15\,000\text{ FCFA}$) ;
- $z = 55 - 45 = 10$ ($10\,000\text{ FCFA}$).

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Dans un système de $\mathbb{R}^{3}$, si l'élimination conduit à l'équation $0z = 5$, alors le système admet :  
A. Une unique solution  
B. Une infinité de solutions  
C. Aucune solution ($S = \varnothing$)  
D. Trois solutions  
*Réponse correcte :* C — *Explication :* $0 = 5$ est impossible, le système est incompatible.

**Question 2 :** Quel triplet vérifie le système $\begin{cases} x + y + z = 3 \\ x - y = 1 \\ z = 0 \end{cases}$ ?  
A. $(2 ; 1 ; 0)$  
B. $(1 ; 2 ; 0)$  
C. $(2 ; 0 ; 1)$  
D. $(0 ; 3 ; 0)$  
*Réponse correcte :* A — *Explication :* $2 + 1 + 0 = 3$, $2 - 1 = 1$ et $z = 0$.
