# Dictionnaire & Mémento Technique de l'Électrotechnique Normalisée
**Conforme aux Normes Internationales CEI (Commission Électrotechnique Internationale) et NF C 15-100**  
*Filières Cibles : Bac Pro Électrotechnique, Séries F3 (Génie Électrique), BTS & Écoles d'Ingénieurs*

---

## Lexique Fondamental et Lois Électriques
- **Tension Électrique ($U$ en Volts - V)** : Différence de potentiel électrique entre deux points d'un circuit.
- **Courant Électrique ($I$ en Ampères - A)** : Débit de charges électriques à travers une section droite d'un conducteur ($I = dq/dt$).
- **Loi d'Ohm** : $U = R \cdot I$ en régime continu ; $\underline{U} = \underline{Z} \cdot \underline{I}$ en régime alternatif sinusoïdal.
- **Lois de Kirchhoff** :
  1. *Loi des nœuds* : La somme algébrique des courants entrant dans un nœud est égale à la somme des courants qui en sortent ($\sum I_e = \sum I_s$).
  2. *Loi des mailles* : La somme algébrique des tensions le long d'une maille fermée orientée est nulle ($\sum U_k = 0$).
- **Puissances en Triphasé Équilibré** :
  - Puissance active : $P = \sqrt{3} \cdot U \cdot I \cdot \cos \varphi$ (Watts - W)
  - Puissance réactive : $Q = \sqrt{3} \cdot U \cdot I \cdot \sin \varphi$ (Volt-Ampères Réactifs - VAR)
  - Puissance apparente : $S = \sqrt{3} \cdot U \cdot I = \sqrt{P^2 + Q^2}$ (Volt-Ampères - VA)
  - Facteur de puissance : $k = \cos \varphi = \frac{P}{S}$ (doit être maintenu $\ge 0{,}93$ pour éviter les pénalités SEEG).

---

## Schémas et Appareillage de Commande & Protection
- **Disjoncteur Magnétothermique** :
  - *Déclencheur thermique (bilame)* : Protection contre les surcharges lentes.
  - *Déclencheur magnétique (électroaimant)* : Protection instantanée contre les courts-circuits francs.
- **Dispositif Différentiel Résiduel (DDR - 30 mA)** : Protection des personnes contre les contacts indirects selon le schéma de liaison à la terre (régimes TT, TN, IT).
- **Contacteur Tripolaire** : Appareil mécanique de commande capable d'établir, de supporter et d'interrompre des courants dans les conditions normales du circuit (circuits de puissance et de commande 24V/230V).
- **Moteur Asynchrone Triphasé** : Vitesse de synchronisme $n_s = \frac{f}{p}$ (tr/s), glissement $g = \frac{n_s - n}{n_s}$. Démarrage direct, étoile-triangle ($Y-\Delta$) ou par variateur de fréquence.
