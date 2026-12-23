# Chaîne d'émission MF-TDMA sous MATLAB

Deux utilisateurs envoient chacun un message vers un satellite, dans la même trame. Le script construit leurs signaux, les place dans leur créneau de temps et sur leur fréquence, puis trace le signal total. Le projet s'inspire du standard DVB-RCS2 (voie retour des liaisons par satellite).

![Signal MF-TDMA total](photo/somme.png)

*Signal émis sur une trame de 120 ms : l'utilisateur 1 occupe le slot 2, l'utilisateur 2 le slot 5.*

## Paramètres

| | Utilisateur 1 | Utilisateur 2 |
|---|---|---|
| Modulation (codage de Gray) | QPSK | 8-PSK |
| Fréquence porteuse | 15 kHz | 45 kHz |
| Slot | 2 | 5 |
| Échantillons par symbole | 20 | 30 |

Communs aux deux : débit de 20 kbit/s, fréquence d'échantillonnage de 200 kHz, filtre de mise en forme en racine de cosinus surélevé (roll-off de 0,2), 5 slots de 24 ms par trame.

## Étapes du calcul

1. Conversion du message texte (60 caractères) en 480 bits.
2. Association des bits aux symboles QPSK ou 8-PSK.
3. Suréchantillonnage et filtrage de mise en forme, avec compensation du retard du filtre.
4. Placement de chaque signal dans son slot.
5. Transposition sur la fréquence porteuse et somme des deux signaux.

Le dépôt contient la partie émission ; la démodulation n'est pas incluse.

## Fichiers

- `mini_projet.m` : script principal.
- `str2bin.m`, `bin2str.m` : fonctions fournies par l'école, pour passer du texte aux bits et des bits au texte.
- `photo/` : figures obtenues avec le script.

## Utilisation

Ouvrir le dossier dans MATLAB et lancer `mini_projet.m`. La Communications Toolbox et la Signal Processing Toolbox sont nécessaires (`pskmod`, `rcosdesign`, `pwelch`).

---
*Mini-projet de télécommunications, 1re année, département 3EA, ENSEEIHT, 2026. Imane Khalloufi.*
