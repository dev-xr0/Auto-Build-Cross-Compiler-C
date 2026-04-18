# Compilation d'un cross compiler c pour l'architecture i386-elf
## Objectif
Ce dépôt a été créé principalement pour aider les personnes qui débutent dans le développement d'OS avec l'architecture x86 en 32 bits (i386). Il est censé permettre de faciliter l'utilisation d'un compilateur croisé (Fichiers compilés dans les Releases) et sa compilation (Script Bash ou Docker fourni). Je débute également donc si vous voyez une erreur ou que vous souhaitez ajouter une autre architecture, n'hésitez pas à me faire remarquer dans les Issues.
### Fichiers compilés automatiquement
Les fichiers compilés automatiquement dans les Releases sont générés automatiquement via une Github Action lors d'une nouvelle version du code source des outils de compilation GCC et Binutils. Ce qui à pour avantage de permettre aux fichiers d'être toujours à jour ainsi d'être également de pouvoir être verifié puisque via Github Actions, on peut voir toutes les commandes exécutées pour la conception du compilateur.
### Compilation manuelle
Si vous souhaitez le compiler vous-même, il y a 3 scripts en fonctions de votre plateforme :
- Linux Debian ou dérivé / Windows WSL avec Debian => build_debian.sh
- Linux Fedora ou dérivé / Windows WSL avec Fedora => build_fedora.sh
- Autre configuration mais avec Docker installé (Windows/MacOS/Linux) => docker_compose.yml
### Source utilisé pour créer les scripts
- Vidéo Youtube => ["x86 Operating Systems - Setting up a Cross Compiler" (OliveStem)](https://youtu.be/zBorEnGhPv8?si=ZDCqEfTR0VaWpMX8)
