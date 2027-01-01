# SÉQUENCE 15 : NOTATION EXPONENTIELLE D'UN NOMBRE COMPLEXE (EULER, MOIVRE, LINÉARISATION, RACINES $n$-IÈMES)

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale D doit être capable de :
1. **Utiliser la notation exponentielle** $z = r\,e^{i\theta}$ ($r > 0$) et ses règles de calcul ($e^{i\theta}e^{i\theta'} = e^{i(\theta+\theta')}$).
2. **Appliquer les formules de Moivre et d'Euler** pour **linéariser** des polynômes trigonométriques ($\cos^n x$, $\sin^n x$).
3. **Déterminer les racines $n$-ièmes** d'un nombre complexe non nul et les interpréter géométriquement (polygone régulier à $n$ côtés).

---

## I. Activité préparatoire
On pose $e^{i\theta} = \cos\theta + i\sin\theta$ pour tout $\theta \in \mathbb{R}$.
1. Calculer $e^{i\theta} + e^{-i\theta}$ et $e^{i\theta} - e^{-i\theta}$.
2. En déduire les expressions de $\cos\theta$ et $\sin\theta$ en fonction de $e^{i\theta}$ et $e^{-i\theta}$.

---

## II. Cours structuré et Savoirs fondamentaux

### A. Notation exponentielle, Moivre et Euler
- Pour tout $\theta \in \mathbb{R}$, on note **$e^{i\theta} = \cos\theta + i\sin\theta$** ($|e^{i\theta}| = 1$ et $\overline{e^{i\theta}} = e^{-i\theta}$).
- Tout complexe $z \neq 0$ de module $r$ et d'argument $\theta$ s'écrit **$z = r\,e^{i\theta}$**.
- **Formule de Moivre :** Pour tout $n \in \mathbb{Z}$ :
  $$(\cos\theta + i\sin\theta)^{n} = \cos(n\theta) + i\sin(n\theta) \qquad \text{(soit } (e^{i\theta})^{n} = e^{in\theta}\text{)}$$
- **Formules d'Euler :**
  $$\cos\theta = \dfrac{e^{i\theta} + e^{-i\theta}}{2} \qquad \text{et} \qquad \sin\theta = \dfrac{e^{i\theta} - e^{-i\theta}}{2i}$$

### B. Racines $n$-ièmes d'un nombre complexe
Soit $Z = R\,e^{i\alpha}$ ($R > 0$) et $n \in \mathbb{N}^{*}$ ($n \ge 2$). L'équation $z^{n} = Z$ admet exactement **$n$ solutions distinctes** dans $\mathbb{C}$ :
$$z_k = \sqrt[n]{R}\; e^{i\left(\dfrac{\alpha}{n} + \dfrac{2k\pi}{n}\right)} \qquad \text{pour } k \in \{0 ; 1 ; \dots ; n - 1\}$$
Les points images $M_0, M_1, \dots, M_{n-1}$ forment les sommets d'un **polygone régulier à $n$ côtés** inscrit dans le cercle de centre $O$ et de rayon $\sqrt[n]{R}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Linéarisation et racines cubiques
1. Linéariser $\cos^{3}(x)$ à l'aide des formules d'Euler.
2. Résoudre dans $\mathbb{C}$ l'équation $z^{3} = 8i$.

**Corrigé :**
1. $\cos^{3}(x) = \left(\dfrac{e^{ix} + e^{-ix}}{2}\right)^{3} = \dfrac{1}{8}\left(e^{3ix} + 3e^{ix} + 3e^{-ix} + e^{-3ix}\right) = \dfrac{1}{8}\left(2\cos(3x) + 6\cos(x)\right) = \dfrac{1}{4}\cos(3x) + \dfrac{3}{4}\cos(x)$.
2. On écrit $8i = 8\,e^{i\dfrac{\pi}{2}}$. Les $3$ racines cubiques ($k = 0, 1, 2$) ont pour module $\sqrt[3]{8} = 2$ et pour arguments $\dfrac{\pi}{6} + \dfrac{2k\pi}{3}$ :
   - $z_0 = 2e^{i\dfrac{\pi}{6}} = \sqrt{3} + i$ ;
   - $z_1 = 2e^{i\dfrac{5\pi}{6}} = -\sqrt{3} + i$ ;
   - $z_2 = 2e^{-i\dfrac{\pi}{2}} = -2i$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'expression $e^{i\pi} + 1$ est égale à :  
A. $2$  
B. $0$  
C. $2i$  
D. $-1$  
*Réponse correcte :* B — *Explication :* Identité d'Euler : $e^{i\pi} = \cos\pi + i\sin\pi = -1$.

**Question 2 :** Les racines $4$-ièmes de l'unité ($z^{4} = 1$) forment dans le plan complexe :  
A. Un triangle équilatéral  
B. Un carré  
C. Un pentagone régulier  
D. Un segment  
*Réponse correcte :* B — *Explication :* $4$ sommets régulièrement espacés sur le cercle unité ($1, i, -1, -i$).
