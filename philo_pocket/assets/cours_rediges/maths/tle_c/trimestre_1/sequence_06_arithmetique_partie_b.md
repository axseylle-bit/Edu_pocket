# SÉQUENCE 6 : ARITHMÉTIQUE (PARTIE B : DIVISIBILITÉ DANS $\mathbb{Z}$, ENSEMBLE $n\mathbb{Z}$)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 1er Trimestre  
**Semaine de l'année :** Semaine 4 du 1er Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Maîtriser la relation de divisibilité dans $\mathbb{Z}$** ($a \mid b$) et ses propriétés (combinaisons linéaires, transitivité).
2. **Manipuler l'ensemble $n\mathbb{Z}$** des multiples d'un entier relatif $n$ et déterminer l'ensemble $\mathcal{D}(a)$ des diviseurs d'un entier dans $\mathbb{Z}$.

---

## I. Activité préparatoire
Soit $n \in \mathbb{Z}$.
1. Quels sont les diviseurs de $6$ dans $\mathbb{Z}$ ?
2. Pour quelles valeurs de $n \in \mathbb{Z}$ l'entier $n - 2$ divise-t-il $n + 4$ ?

---

## II. Cours structuré et Savoirs fondamentaux

### A. Divisibilité dans $\mathbb{Z}$
Soient $a, b \in \mathbb{Z}$. On dit que **$a$ divise $b$** (et on note $a \mid b$) s'il existe $k \in \mathbb{Z}$ tel que $b = ak$.
- **Propriétés :**
  - $1 \mid b$, $-1 \mid b$, et tout entier divise $0$. Si $a \mid b$ et $b \neq 0$, alors $|a| \le |b|$.
  - Si $a \mid b$ et $b \mid a$, alors $a = b$ ou $a = -b$ (entiers associés).
  - Si $a \mid b$ et $b \mid c$, alors $a \mid c$.
  - **Combinaison linéaire :** Si $d \mid a$ et $d \mid b$, alors pour tous $u, v \in \mathbb{Z}$, $d \mid (au + bv)$.

### B. Multiples et ensemble $n\mathbb{Z}$
Pour $n \in \mathbb{Z}$, l'ensemble des multiples de $n$ dans $\mathbb{Z}$ est noté :
$$n\mathbb{Z} = \{kn \mid k \in \mathbb{Z}\}$$
- $0\mathbb{Z} = \{0\}$ et $1\mathbb{Z} = (-1)\mathbb{Z} = \mathbb{Z}$.
- $(n\mathbb{Z}, +)$ est un sous-groupe additif de $(\mathbb{Z}, +)$ : si $x, y \in n\mathbb{Z}$, alors $x - y \in n\mathbb{Z}$.
- $a \mid b \Longleftrightarrow b\mathbb{Z} \subset a\mathbb{Z}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Divisibilité par combinaison linéaire
1. Déterminer les entiers relatifs $n$ tels que $2n - 1$ divise $n + 4$.
2. Montrer que pour tout $n \in \mathbb{Z}$, si $d$ divise $3n + 4$ et $2n + 3$, alors $d \in \{-1 ; 1\}$.

**Corrigé :**
1. Si $(2n - 1) \mid (n + 4)$, alors $(2n - 1) \mid 2(n + 4) - (2n - 1) = 9$.
   Les diviseurs de $9$ dans $\mathbb{Z}$ sont $\{-9 ; -3 ; -1 ; 1 ; 3 ; 9\}$ :
   - $2n - 1 = -9 \Rightarrow n = -4$ ;
   - $2n - 1 = -3 \Rightarrow n = -1$ ;
   - $2n - 1 = -1 \Rightarrow n = 0$ ;
   - $2n - 1 = 1 \Rightarrow n = 1$ ;
   - $2n - 1 = 3 \Rightarrow n = 2$ ;
   - $2n - 1 = 9 \Rightarrow n = 5$.
   Réciproquement, tous conviennent : $S = \{-4 ; -1 ; 0 ; 1 ; 2 ; 5\}$.
2. $d \mid 2(3n + 4) - 3(2n + 3) = (6n + 8) - (6n + 9) = -1$. Donc $d \mid 1$, soit $d = 1$ ou $d = -1$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'ensemble $6\mathbb{Z} \cap 4\mathbb{Z}$ est égal à :  
A. $2\mathbb{Z}$  
B. $12\mathbb{Z}$  
C. $24\mathbb{Z}$  
D. $10\mathbb{Z}$  
*Réponse correcte :* B — *Explication :* Les multiples communs à $6$ et $4$ sont les multiples de $\text{PPCM}(6, 4) = 12$.

**Question 2 :** Combien de diviseurs dans $\mathbb{Z}$ possède l'entier $12$ ?  
A. $6$  
B. $12$  
C. $4$  
D. $8$  
*Réponse correcte :* B — *Explication :* $6$ positifs ($1, 2, 3, 4, 6, 12$) et $6$ négatifs, soit $12$ au total.
