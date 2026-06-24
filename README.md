# Projet Télécommunications : Transmission MF-TDMA (DVB-RCS2)

Ce dépôt contient les codes MATLAB réalisés dans le cadre des Travaux Pratiques de Télécommunications (1ère année, département 3EA à l'ENSEEIHT). L'objectif principal est l'implantation d'une chaîne de transmission sur fréquence porteuse inspirée du standard DVB-RCS2, permettant la communication entre des terminaux utilisateurs et une station d'interconnexion via satellite.

## Description du Système

L'accès au canal s'effectue en MF-TDMA, combinant un multiplexage temporel (TDMA) et fréquentiel (FDMA). La trame globale est composée de 5 slots temporels de 24 ms chacun, avec une fréquence d'échantillonnage fixée à 200 kHz.

### Spécifications par Utilisateur

* **Utilisateur 1 :** Transmission dans le slot 2 avec une fréquence porteuse F1 = 15 kHz et une modulation QPSK.
* **Utilisateur 2 :** Transmission dans le slot 5 avec une fréquence porteuse F2 = 45 kHz et une modulation 8-PSK.
* **Mise en forme :** Filtre en racine de cosinus surélevé avec un roll-off de 0,2 pour les deux signaux.

![slot](photo/deux-messages-sur-differents-slots.png)

## Fichiers du Dépôt

* `mini_projet.m` : Script principal (Mission 1) générant le signal MF-TDMA global. Il place les messages des deux utilisateurs dans leurs slots et bandes de fréquences respectifs.
* `str2bin.m` : Fonction utilitaire convertissant un message texte de 60 caractères en un vecteur binaire de 480 bits.
* `bin2str.m` : Fonction utilitaire réalisant l'opération inverse, du vecteur binaire vers le texte.

## Utilisation

1. Clonez ce dépôt en utilisant Git via Bash.
2. Ouvrez MATLAB et naviguez vers le répertoire du projet.
3. Exécutez le script `mini_projet.m` pour simuler la génération et la somme des signaux.
4. Les figures générées afficheront les signaux individuels dans leurs slots temporels respectifs ainsi que le signal MF-TDMA final.

---
*Auteur : Imane Khalloufi*
