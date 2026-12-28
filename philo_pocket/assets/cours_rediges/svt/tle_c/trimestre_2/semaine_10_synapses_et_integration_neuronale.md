# SVT Tle C — Semaine 14 : Synapses et intégration des messages nerveux (Partie B)

- **Discipline** : Sciences de la Vie et de la Terre (SVT)
- **Classe** : Terminale Série C *(Chapitre 9 en Série C)*
- **Trimestre** : 2 | **Partie** : 4 (Transmission de l'information dans l'organisme) | **Semaine** : 14
- **Référentiel** : Progression SVT Lycée IPN / IGS / ENS (Juillet 2025) — Tle C, Chapitre 12 (Tle C, Chapitre 9 — OI 2 fin et OI 3)

---

## I. Situation-problème & Cadrage officiel

### 1. Situation-problème
Un seul motoneurone de la moelle épinière reçoit simultanément des milliers de contacts synaptiques provenant de récepteurs musculaires, d'interneurones inhibiteurs et de neurones issus du cerveau. Pourtant, ce motoneurone ne génère qu'un seul message nerveux résultant vers le muscle. *Comment s'effectue la transmission du message au niveau d'une synapse, et comment le neurone intègre-t-il les signaux excitateurs (PPSE) et inhibiteurs (PPSI) par sommation spatiale et temporelle ?*

### 2. Cadrage curriculaire
- **Objectif terminal** : Expliquer les mécanismes de la naissance, de la conduction et de traitement du message nerveux.
- **Objectifs intermédiaires (OI)** :
  1. Expliquer le fonctionnement synaptique (types de synapses, transmission synaptique).
  2. Expliquer les mécanismes d'intégration des messages nerveux réalisés par le neurone (notions de PPSE et PPSI, sommations spatiale et temporelle).

---

## II. Cours structuré et Savoirs fondamentaux

### 1. Types de synapses et transmission synaptique
- **Types de synapses** :
  - *Synapse électrique* (rare chez les mammifères) : passage direct des ions par des jonctions communicantes.
  - *Synapse chimique* (très majoritaire : neuro-neuronique ou neuromusculaire) : sépare le **neurone présynaptique** du **neurone postsynaptique** par une **fente synaptique** ($\approx 20\text{ nm}$).
- **Mécanisme de la transmission synaptique chimique (unidirectionnelle)** :
  1. Arrivée du **PA** au bouton synaptique présynaptique.
  2. Ouverture des canaux $\text{Ca}^{2+}$ voltage-dépendants et **entrée d'ions $\text{Ca}^{2+}$** dans le bouton présynaptique.
  3. **Exocytose** des vésicules synaptiques libérant le **neurotransmetteur** dans la fente synaptique.
  4. Fixation du neurotransmetteur sur les **récepteurs-canaux spécifiques** de la membrane postsynaptique $\rightarrow$ ouverture de canaux ioniques $\rightarrow$ naissance d'un **potentiel postsynaptique (PPS)** (codage chimique en *concentration de neurotransmetteur*).
  5. **Inactivation rapide** du neurotransmetteur (dégradation enzymatique ex. : acétylcholinestérase, ou recapture) pour interrompre le signal.

### 2. Intégration neuronale : PPSE, PPSI et sommations
Un neurone postsynaptique reçoit deux types de synapses :
- **Synapse excitatrice $\rightarrow$ PPSE** (*Potentiel Postsynaptique Excitateur*, ex. : acétylcholine, glutamate) : ouverture de canaux $\text{Na}^+$, légère **dépolarisation** rapprochant le potentiel de membrane du seuil d'excitabilité (augmente la probabilité de déclencher un PA).
- **Synapse inhibitrice $\rightarrow$ PPSI** (*Potentiel Postsynaptique Inhibiteur*, ex. : GABA, glycine) : ouverture de canaux $\text{Cl}^-$ (entrée de $\text{Cl}^-$) ou $\text{K}^+$ (sortie de $\text{K}^+$), **hyperpolarisation** éloignant le potentiel du seuil (diminue la probabilité de déclencher un PA).

#### Comment le neurone intègre-t-il ces signaux ?
Un PPSE isolé est généralement **insuffisant** pour atteindre le seuil de déclenchement du PA au niveau du **cône d'émergence (segment initial)** de l'axone. Le corps cellulaire réalise donc la **somme algébrique** de tous les PPSE et PPSI reçus :
1. **Sommation spatiale** : addition à un instant $t$ de plusieurs PPSE (et PPSI) arrivant **simultanément** par **différentes synapses** situées sur les dendrites/corps cellulaire.
2. **Sommation temporelle** : addition de plusieurs PPSE arrivant **successivement à très haute fréquence** par une **même synapse** (avant que le précédent ne s'éteigne).
- **Décision du neurone** : si la somme algébrique ($\sum \text{PPSE} + \sum \text{PPSI}$) atteint ou dépasse le **seuil** au segment initial de l'axone, le neurone émet un **train de potentiels d'action** (sinon, aucun PA n'est émis).

---

## III. Travaux Dirigés & Exercices d'application

### Exercice 1 — Sommation spatiale et temporelle
Un motoneurone $M$ (seuil $= -50\text{ mV}$, repos $= -70\text{ mV}$) reçoit trois synapses : $S_1$ et $S_2$ (excitatrices, produisant chacune un PPSE de $+12\text{ mV}$), et $S_3$ (inhibitrice, produisant un PPSI de $-10\text{ mV}$).
Calcule le potentiel atteint au cône d'émergence et dis si un PA est émis dans chacun des cas :
- *Cas 1* : $S_1$ seule est stimulée une fois.
- *Cas 2* : $S_1$ et $S_2$ sont stimulées simultanément.
- *Cas 3* : $S_1$, $S_2$ et $S_3$ sont stimulées simultanément.

### Corrigé
- *Cas 1* : $-70 + 12 = -58\text{ mV} < -50\text{ mV}$ $\rightarrow$ **Pas de PA**.
- *Cas 2* : $-70 + 12 + 12 = -46\text{ mV} \ge -50\text{ mV}$ (**sommation spatiale**) $\rightarrow$ **Émission de PA**.
- *Cas 3* : $-70 + 12 + 12 - 10 = -56\text{ mV} < -50\text{ mV}$ (le PPSI neutralise la sommation des PPSE) $\rightarrow$ **Pas de PA**.

---

## IV. Mini-Quiz d'auto-évaluation (5 questions QCM)

**1. L'exocytose des vésicules de neurotransmetteur dans la fente synaptique est déclenchée par l'entrée :**
- A) D'ions $\text{Ca}^{2+}$ dans le bouton présynaptique | B) D'ions $\text{Cl}^-$ | C) De glucose | D) D'eau par osmose

**2. Un PPSI correspond à une :**
- A) Dépolarisation | B) Hyperpolarisation éloignant du seuil d'excitabilité | C) Naissance immédiate d'un PA | D) Destruction de la synapse

**3. L'addition de plusieurs PPSE arrivant successivement à haute fréquence par une même synapse est :**
- A) Une sommation spatiale | B) Une sommation temporelle | C) Une innervation réciproque | D) Une conduction saltatoire

**4. Où naît le potentiel d'action après intégration des PPSE et PPSI ?**
- A) Au niveau des vésicules présynaptiques | B) Au niveau du cône d'émergence (segment initial) de l'axone | C) Dans le noyau | D) Dans les mitochondries

**5. Au niveau d'une synapse chimique, l'intensité du message nerveux est codée par :**
- A) La quantité (concentration) de neurotransmetteur libérée dans la fente | B) L'amplitude du PA | C) La taille du noyau | D) La gaine de myéline

> **Réponses** : 1-A | 2-B | 3-B | 4-B | 5-A
