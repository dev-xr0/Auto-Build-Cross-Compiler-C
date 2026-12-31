# <img width="100" alt="Logo de GNU" src="https://github.com/user-attachments/assets/3fc8894b-b192-4876-bf05-7b18a9e56975" /> <img width="100" alt="Logo de GCC" src="https://github.com/user-attachments/assets/3c0cbe49-c410-4539-8b92-82b59383f1df" /> Compilation d'un compilateur croisé C pour l'architecture i386-elf
## Objectif
L'objectif de ce dépôt est de faciliter l'utilisation et la compilation d'un compilateur croisé C pour l'architecture i386-elf.
## Archives compilées automatiquement
Lors d'une nouvelle version du code source des outils de compilation [GCC](https://ftp.gnu.org/gnu/gcc/?C=M;O=D) ou [Binutils](https://ftp.gnu.org/gnu/binutils/?C=M;O=D) est disponible (1 vérification par semaine, le lundi matin), Github lance automatiquement un workflow qui compile automatiquement le compilateur et publie l'archive dans les [Releases](https://github.com/dev-xr0/Auto-Build-Cross-Compiler-C/releases). <br/>
Les avantages de ces archives sont qu'elles sont déjà compilées, presque toujours à jour et fiable puisque ses étapes de compilations sont publiques et donc vérifiable.
#### Récupérer l'archive de la dernière Release
```bash
LAST_RELEASE_TAG=$(curl -s https://api.github.com/repos/dev-xr0/Auto-Build-Cross-Compiler-C/releases | jq -r '.[].tag_name' | sed '/i386-elf/!d' | head -n 1)
echo "Version => $LAST_RELEASE_TAG"
curl -L -o cross_compiler_c.tar.gz "https://github.com/dev-xr0/Auto-Build-Cross-Compiler-C/releases/download/${LAST_RELEASE_TAG}/cross_compiler_c_${LAST_RELEASE_TAG}.tar.gz"
tar -xzf cross_compiler_c.tar.gz -C ../cross_compiler_c
rm -f cross_compiler_c.tar.gz
```
## Compilation manuelle
Si vous souhaitez le compiler vous-même, il y a 3 scripts disponibles en fonction de votre plateforme :
- Linux Debian ou dérivé / Windows WSL avec Debian ou dérivé => build_debian.sh
```bash
curl https://raw.githubusercontent.com/dev-xr0/Auto-Build-Cross-Compiler-C/refs/heads/i386-elf/build_debian.sh | sh
```
- Linux Fedora ou dérivé / Windows WSL avec Fedora ou dérivé => build_fedora.sh
```bash
curl https://raw.githubusercontent.com/dev-xr0/Auto-Build-Cross-Compiler-C/refs/heads/i386-elf/build_fedora.sh | sh
```
- Autre configuration mais avec Docker installé (Windows/MacOS/Linux) => docker_compose.yml
```bash
curl -o docker-compose.yml https://raw.githubusercontent.com/dev-xr0/Auto-Build-Cross-Compiler-C/refs/heads/i386-elf/docker-compose.yml && docker compose up
```
## Source utilisée pour créer les scripts
Vidéo Youtube => [x86 Operating Systems - Setting up a Cross Compiler (OliveStem)](https://youtu.be/zBorEnGhPv8?si=ZDCqEfTR0VaWpMX8)
## Remarque
Je ne suis pas un expert donc si vous voyez une erreur ou encore que vous souhaitez ajouter une autre architecture, n'hésitez pas à [créer une Issue](https://github.com/dev-xr0/Auto-Build-Cross-Compiler-C/issues/new).
