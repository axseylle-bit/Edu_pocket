# SÉQUENCE 40 : ISOMÉTRIES DE L'ESPACE (PARTIE C : COMPOSÉES)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 2 du 3ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer la composée de deux translations**, de **deux homothéties** et de **deux réflexions** (plans parallèles ou orthogonaux) dans l'espace.
2. **Identifier un vissage** (composée commutative d'une rotation d'axe $\Delta$ et d'une translation de vecteur parallèle à $\Delta$).

---

## I. Activité préparatoire
Dans l'espace, soient $\Pi_1$ et $\Pi_2$ deux plans perpendiculaires se coupant suivant une droite $\Delta$.
Soient $s_{\Pi_1}$ et $s_{\Pi_2}$ les réflexions correspondantes. Quel est l'ensemble des points invariants de $s_{\Pi_2} \circ s_{\Pi_1}$ ?

---

## II. Cours structuré et Savoirs fondamentaux

- **Deux translations :** $t_{\vec{u}} \circ t_{\vec{v}} = t_{\vec{u} + \vec{v}}$.
- **Deux homothéties $h_2(\Omega_2, k_2) \circ h_1(\Omega_1, k_1)$ :**
  - Si $k_1 k_2 = 1$ : **translation** (ou $\text{Id}$ si $\Omega_1 = \Omega_2$).
  - Si $k_1 k_2 \neq 1$ : **homothétie** de rapport $k_1 k_2$ dont le centre est aligné avec $\Omega_1$ et $\Omega_2$.
- **Deux réflexions $s_{\Pi_2} \circ s_{\Pi_1}$ :**
  - Si $\Pi_1 \mathbin{/\!/} \Pi_2$ : **translation** de vecteur $2\overrightarrow{H_1 H_2}$ ($H_1 \in \Pi_1, H_2 \in \Pi_2$, $\overrightarrow{H_1 H_2} \perp \Pi_1$).
  - Si $\Pi_1 \perp \Pi_2$ selon la droite $\Delta$ : **demi-tour** $s_\Delta$ autour de $\Delta$.
- **Deux demi-tours $s_{\Delta_2} \circ s_{\Delta_1}$ :**
  - Si $\Delta_1 \mathbin{/\!/} \Delta_2$ : translation de vecteur $2\overrightarrow{H_1 H_2}$ ($\overrightarrow{H_1 H_2} \perp \Delta_1$).
  - Si $\Delta_1 \perp \Delta_2$ et sécantes en $O$ : demi-tour autour de la perpendiculaire commune en $O$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Composées dans un repère de l'espace
Dans l'espace, soit $\Pi_1$ le plan $x = 1$, $\Pi_2$ le plan $x = 4$, et $\Pi_3$ le plan $y = 2$.
1. Identifier $f = s_{\Pi_2} \circ s_{\Pi_1}$.
2. Identifier $g = s_{\Pi_3} \circ s_{\Pi_1}$.

**Corrigé :**
1. $\Pi_1$ et $\Pi_2$ sont parallèles (normaux à $\vec{i}$). $H_1(1 ; 0 ; 0) \in \Pi_1$ et $H_2(4 ; 0 ; 0) \in \Pi_2$, donc $\overrightarrow{H_1 H_2} = 3\vec{i}$.
   Ainsi $f = t_{2\overrightarrow{H_1 H_2}} = t_{6\vec{i}}$ (translation de vecteur $6\vec{i}$).
2. $\Pi_1$ (normal à $\vec{i}$) et $\Pi_3$ (normal à $\vec{j}$) sont perpendiculaires et se coupent suivant la droite $\Delta : \begin{cases} x = 1 \\ y = 2 \end{cases}$.
   Ainsi $g$ est le **demi-tour $s_\Delta$** autour de $\Delta$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La composée de deux homothéties de l'espace de rapports $2$ et $\dfrac{1}{2}$ et de centres distincts $A$ et $B$ est :  
A. L'identité  
B. Une translation non nulle  
C. Une homothétie de rapport $1$  
D. Une symétrie centrale  
*Réponse correcte :* B — *Explication :* $k_1 k_2 = 1$ et les centres sont distincts, donc translation non nulle de vecteur parallèle à $\overrightarrow{AB}$.

**Question 2 :** La composée $s_{\Pi_2} \circ s_{\Pi_1}$ de deux réflexions de plans parallèles distants de $5\text{ cm}$ est une translation de norme :  
A. $5\text{ cm}$  
B. $10\text{ cm}$  
C. $2{,}5\text{ cm}$  
D. $25\text{ cm}$  
*Réponse correcte :* B — *Explication :* Norme du vecteur translation $= 2d = 10\text{ cm}$.
