#!/usr/bin/env sh
# install.sh — installe le CLI Diakora sur la machine.
#
# Ce qui est vérifié, dans l'ordre :
#
#   1. la signature cosign du fichier de sommes : elle prouve que le
#      fichier vient bien du workflow de la release, et que personne
#      d'autre ne l'a écrit ;
#   2. la somme SHA256 de l'archive : elle prouve que l'archive est
#      celle que le fichier de sommes annonce.
#
# Les deux sont vérifiés. La somme seule ne dit rien de l'origine du
# fichier de sommes : qui peut écrire dans la release peut aussi
# écrire le fichier de sommes.
#
# cosign est téléchargé si la machine ne l'a pas, et sa propre somme
# est épinglée dans ce script : le script qui vérifie le reste se
# vérifie lui-même.
#
# Usage :
#
#   curl -fsSL https://raw.githubusercontent.com/Euclideria/diakora-releases/main/install.sh | sh
#
# Ou, avec une version précise :
#
#   curl -fsSL .../install.sh | sh -s -- v1.2.3
#
# Options (variables d'environnement) :
#
#   DIAKORA_INSTALL_DIR     le dossier d'installation (defaut : ~/.local/bin)
#   DIAKORA_VERSION         la version a installer (defaut : la derniere)
#   DIAKORA_RELEASE_BASE    la source des fichiers (defaut : les releases GitHub)
#   DIAKORA_RELEASE_API     l'API qui nomme les fichiers de la release
#   DIAKORA_COMPLETIONS_DIR ou les complétions de shell sont installées
#   DIAKORA_MAN_DIR         ou les pages de man sont installées
#   DIAKORA_SKIP_VERIFY     1 pour installer sans vérifier la signature
#
# Sans la signature, l'installation n'est plus prouvée : elle n'est
# plus qu'aussi sûre qu'un téléchargement en clair. C'est pourquoi il
# faut le demander explicitement.

set -eu

REPO="Euclideria/diakora-releases"
VERSION="${1:-${DIAKORA_VERSION:-}}"
VERSION="${VERSION#v}"
INSTALL_DIR="${DIAKORA_INSTALL_DIR:-$HOME/.local/bin}"
COMPLETIONS_DIR="${DIAKORA_COMPLETIONS_DIR:-}"
MAN_DIR="${DIAKORA_MAN_DIR:-}"

# La version de cosign, et les sommes de ses binaires. Les sommes
# sont épinglées ici : le script est le seul ce qu'il a besoin de
# faire confiance.
COSIGN_VERSION="v3.1.3"
COSIGN_BASE="https://github.com/sigstore/cosign/releases/download/$COSIGN_VERSION"

# Les messages restent sur stderr, y compris dans les substitutions de commande.
green='' bold='' dim='' reset='' check='OK'
if [ -t 2 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR:-}" ]; then
  green=$(printf '\033[38;2;37;156;118m')
  bold=$(printf '\033[1m')
  dim=$(printf '\033[2m')
  reset=$(printf '\033[0m')
  check='✓'
fi
info() { printf '%s\n' "$*" >&2; }
step() { info "  ${green}>${reset} $*"; }
done_step() { info "  ${green}$check${reset} $*"; }
fail() { info "  Error: $*"; exit 1; }

# BEGIN GENERATED GECKO
installer_gecko() {
  if [ "$cols" -ge 50 ] && [ "$available" -ge 26 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣶⣶⠀⠀⣠⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣤⣶⣶⣄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣷⠀⠀⣿⠋⠀⠀⠀⠀⠀⠀⠀⠀⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⡇
  ⠀⠀⠀⠀⠀⠀⢿⣷⣄⣀⣿⣦⣼⡇⠀⠀⣀⣀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣧⣴⠶⠿⠟⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠻⠃⠀⠀⠀⠀⠀⣶⣦⠀⠀⢠⣶⡄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⡟⠁⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⣾⡇⠀⠀⠀⠀⠀⠀⠘⣧⠀⢀⣼⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⡇⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⠍⠀⠀⠀⠰⣿⣆⡀⠀⣿⣦⣾⡃⠀⣀⣤⡄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣧⠀⣀⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠁⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣿⣿⠿⠛⠋⠛⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣯⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⡿⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠛⠛⠛⠛⢉⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣦⣤⣀⡀⠀⠀⢠⣿⣿⣿⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣿⣿⣿⠏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⠀⠀⠉⠉⠛⠛⠿⠿⠿⣿⣿⡿⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠀⢠⣾⣿⣿⣶⣄⡀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⣠⣴⣾⣿⣿⣿⣷⣶⣄
  ⠀⠀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣿⣿⣦⡀⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⢀⣾⣿⠟⠋⠉⠉⠙⠻⣿⣿⣷⡄
  ⢠⣶⡄⠀⠀⠀⡀⢻⣿⣿⣿⣿⣿⣿⣿⣌⢿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣼⣿⠁⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⡄
  ⠈⠛⢿⣄⠀⠸⣿⡆⢻⣿⣿⣿⢿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⡇
  ⠀⠀⠀⠈⢻⣦⡈⢷⡄⠹⣿⣿⣧⡻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⠀⠸⣿⣄⠀⠀⠀⠀⣀⠀⠀⣼⣿⣿⡇
  ⣶⣶⣤⣀⣀⠙⣿⣾⣿⣦⡈⢻⣿⣷⡌⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠈⠻⠷⠶⠶⠞⠋⢀⣼⣿⣿⡟
  ⠈⠉⠉⠉⠙⠻⢿⣿⣿⣿⣿⣦⡙⣿⣿⣄⠙⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣤⣄⣀⣠⣤⣶⣿⣿⣿⠟⠀⣀⡀
  ⠀⠀⠀⠀⢀⣀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣆⠀⠈⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⢠⣿⠿⠀⠀⠀⣠⣶⣦
  ⠀⠀⠀⠀⠙⠟⠉⠀⠀⠀⠈⠙⠻⢿⣿⣿⣿⠆⠀⠀⠀⠀⠉⠛⠻⠿⠿⣿⣿⡿⠿⠿⠟⠛⠉⠀⠀⢀⣴⠟⠁⢀⣠⣴⠞⠋⠉⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣶⣶⣶⡾⠁⠀⣠⣶⣿⣿⣶⡾⠟⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⡿⢋⣠⣴⣿⣿⣿⣿⣿⣿⣶⡶⠶⠶⠾⣿⡗
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣯⣶⣿⣿⣿⣿⣿⣿⣿⡟⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⡿⠟⠛⠉⠉⠛⠿⣶⣄⣀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⠿⠿⠟⠛⠉⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⠿
GECKO
    return 0
  fi
  if [ "$cols" -ge 48 ] && [ "$available" -ge 25 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⡆⠀⢠⣶⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣶⣶⣶⣄
  ⠀⠀⠀⠀⠀⠀⣀⠀⠀⢸⡇⠀⣸⠏⠀⠀⠀⠀⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠘⠿⠷⣤⣤⣿⣶⣿⠀⠀⣠⣤⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣶⠞⠛⠛⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⢉⠛⠀⠀⠀⠀⠀⢸⣿⠀⠀⢰⣿⡆
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⠁⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣏⠰⡿⠃⠀⠀⢀⡀⠀⠀⢻⡄⢀⣼⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡗⠀⠀⠀⠀⠻⠿⣦⣀⣼⣿⣿⣇⣀⣤⣶⡆
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣆⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠁⠀⠀⠀⠀⠀⠀⠀⠈⣿⣿⣿⡿⠟⠉⠁⠈
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⣀⡀⠀⠀⠀⠀⠀⠀⢠⣿⣿⡿⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⠁⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣦⣤⣀⣠⣿⣿⣿⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠛⠻⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠉⠉⠙⠛⠛⠛⠁
  ⠀⠀⠀⠀⠀⠀⢀⣠⣤⣀⡀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⣀⣠⣤⣤⣤⣀
  ⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣶⣄⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⣠⣾⣿⠿⠿⠿⢿⣿⣿⣦⡀
  ⠀⣀⠀⠀⠀⠀⠸⣿⣿⣿⣿⣿⣿⣷⡀⢿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣸⣿⠏⠀⠀⠀⠀⠀⠙⢿⣿⣿⡄
  ⠸⢿⣧⠀⠀⣴⣦⠹⣿⣿⣿⣿⣿⣿⣿⣜⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣿⡏⠀⠀⠀⠀⠀⠀⠀⠈⣿⣿⣷
  ⠀⠀⠈⠳⣄⡈⢻⣄⠹⣿⣿⣯⡻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⢻⣧⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿
  ⣠⣄⠀⠀⠘⢿⣦⣿⣦⡈⢿⣿⣷⡙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠈⠻⣷⣄⣀⣠⡴⠂⢀⣼⣿⣿⠇
  ⠛⠛⠛⠳⠶⣶⣿⣿⣿⣿⣦⡹⣿⣿⣄⠙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣄⡀⠉⠉⠉⣀⣴⣾⣿⣿⠏
  ⠀⠀⠀⠀⠀⠀⢉⣿⣿⣿⣿⣿⣾⣿⣿⣆⠀⠙⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⣴⣷⠀⠀⠀⠀⣤⣄
  ⠀⠀⠀⠀⢾⡿⠛⠉⠉⠙⠻⠿⣿⣿⣿⣿⡇⠀⠀⠀⠉⠻⠿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠛⠁⠀⢀⣴⠟⠁⠀⣀⣴⠾⠛⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⢉⣩⣥⣤⡴⠂⠀⣀⣴⣿⣃⣤⣶⠟⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⡿⠋⣀⣤⣾⣿⣿⣿⣿⣯⣤⣤⣤⣤⣶⣦
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣯⣴⣾⣿⣿⣿⣿⣿⣿⠛⠉⠉⠀⠀⠀⠉⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⠿⠟⠛⠻⠿⣦⣄⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣿⠿⠟⠋⠉⠀⠀⠀⠀⠀⠀⠈⠻⣿⠇
GECKO
    return 0
  fi
  if [ "$cols" -ge 46 ] && [ "$available" -ge 24 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⠀⢸⣷⠀⠀⣴⣦⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⣀⣤⣴⣶⣶⣶⡄
  ⠀⠀⠀⠀⠀⢀⣀⠀⠀⢿⡀⢀⡟⠁⠀⠀⠀⠀⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣧
  ⠀⠀⠀⠀⠀⠘⠟⠷⣤⣼⣷⣾⡇⠀⣠⣴⡄⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠀⢀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣿⠟⠋⠉⠁⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⡿⢋⣉⠃⠀⠀⠀⠀⠘⢿⡇⠀⠀⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⣿⣿⡇⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣇⠸⠟⠀⠀⢀⣤⡀⠀⢸⣇⢀⣼⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⡇⠀⠀⢀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⠀⠀⠈⠛⠳⣦⣼⣿⣿⣷⣤⡶⢿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣷⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠁⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⡿⠋⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣿⠿⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣤⣄⣀⠀⠀⠀⠀⢀⣾⣿⣿⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣾⣿⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⠉⠉⠛⠛⠿⠿⢿⣿⣿⣿⣿⠏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿
  ⠀⠀⠀⠀⠀⠀⣴⣿⣷⣶⣄⡀⠀⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⢀⣠⣶⣾⣿⣿⣶⣦⣄
  ⠀⠀⠀⠀⠀⠀⢿⣿⣿⣿⣿⣿⣦⡀⢿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⢠⣿⡿⠋⠉⠉⠉⠻⢿⣿⣷⡀
  ⢰⣶⡄⠀⠀⣀⡘⣿⣿⣿⣿⣿⣿⣷⡜⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣿⡏⠀⠀⠀⠀⠀⠀⠈⢿⣿⣷
  ⠈⠉⠻⣦⡀⠻⣷⠘⣿⣿⣿⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣿⡇⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⠆
  ⠀⠀⠀⠈⠻⣦⣸⣧⡈⢻⣿⣷⡙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠹⣷⣄⠀⠀⢀⣠⠀⢀⣾⣿⣿
  ⢿⡿⠶⣤⣤⣽⣿⣿⣿⣆⡙⣿⣿⣌⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄⠈⠙⠛⠛⠋⢁⣠⣾⣿⣿⠃
  ⠀⠀⠀⠀⠈⠙⠻⣿⣿⣿⣿⣮⣿⣿⣆⠈⠛⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣶⣾⣿⣿⣿⠟⠁⢠⣤⡄⠀⠀⠀⢀⡀
  ⠀⠀⠀⠀⣶⣶⠟⠛⠛⠿⢿⣿⣿⣿⣿⣧⠀⠀⠈⠛⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠛⠁⠀⢠⡾⠛⠁⠀⣀⣴⠿⠟
  ⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠈⠙⠛⠻⠋⠀⠀⠀⠀⠀⠀⠈⠉⠉⠙⢋⣉⣉⣩⡤⠀⠀⣠⣶⣟⣀⣤⡶⠟⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⡿⠋⣀⣤⣾⣿⣿⣿⣿⣁⣀⣤⣤⣴⣦
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣫⣴⣾⣿⣿⣿⣿⣿⠿⠛⠉⠉⠁⠈⠉⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⠿⠟⠻⠿⣷⣄⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣿⠿⠟⠋⠁⠀⠀⠀⠀⠀⠀⠙⣿⡇
GECKO
    return 0
  fi
  if [ "$cols" -ge 44 ] && [ "$available" -ge 23 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⠀⣿⡇⠀⢠⣶⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⣀⣤⣶⣶⣶⣦
  ⠀⠀⠀⠀⠀⣀⣀⠀⠘⣇⠀⣼⠋⠀⠀⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⡇
  ⠀⠀⠀⠀⠀⠙⠛⠷⣶⣿⣿⣿⠀⣀⣴⡆⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⠀⢀⡀⠀⠀⢀⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⠟⠉⠉⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣿⡟⣡⡌⠀⠀⠀⠀⠀⠻⡏⠀⠀⣿⠟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⠀⠀⠀⠀⢀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣆⡛⠁⠀⠀⣤⣤⠀⠀⣿⣀⣾⠃⠀⢀⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⠀⠀⣀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠀⠀⠀⠀⠈⠙⢳⣶⣿⣿⣿⡶⠞⠻⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣅⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⡟⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠛⠛⠛⢋⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣦⣤⣀⡀⠀⢀⣾⣿⣿⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠉⠉⠛⠛⠻⠿⠟⠃
  ⠀⠀⠀⠀⠀⠀⣀⣀⣀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⣀⣠⣤⣄⣀
  ⠀⠀⠀⠀⠀⠰⣿⣿⣿⣿⣶⣄⠀⢿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⢀⣴⣿⡿⠿⠿⢿⣿⣿⣦⡀
  ⢀⣀⠀⠀⠀⠀⢿⣿⣿⣿⣿⣿⣷⡘⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⣾⡟⠁⠀⠀⠀⠀⠈⢻⣿⣷⡀
  ⠘⠿⣦⡀⠠⣶⡎⢿⣿⣿⣿⣿⣿⣿⣽⣿⣿⣿⣿⣿⣿⣿⡇⠸⣿⠁⠀⠀⠀⠀⠀⠀⠈⣿⣿⡇
  ⠀⠀⠈⠻⣦⡈⢷⡈⢻⣿⣷⡹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⢿⣇⠀⠀⠀⠀⠀⠀⢠⣿⣿⡇
  ⣴⣦⣄⣀⡈⣿⣾⣿⣆⠙⣿⣿⣌⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣆⠀⠙⠷⠦⠴⠞⠁⣠⣿⣿⡿
  ⠈⠉⠉⠉⠛⠻⣿⣿⣿⣷⣬⣻⣿⣆⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣤⣤⣤⣴⣾⣿⣿⠟⠁⣀⡀
  ⠀⠀⠀⢀⣤⣤⠾⠿⠿⣿⣿⣿⣿⣿⣧⠀⠀⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠁⠀⣰⡿⠋⠀⠀⣠⣾⡷
  ⠀⠀⠀⠀⠉⠁⠀⠀⠀⠀⠉⠛⠿⠿⠿⠀⠀⠀⠀⠀⠉⠙⠛⠛⠛⠛⠛⢛⣉⡁⠀⠀⣠⣾⠋⣀⣤⡶⠛⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⣿⡿⠋⢀⣤⣾⣿⣿⣿⣟⣁⣀⣀⣤⣄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣋⣴⣾⣿⣿⣿⣿⣿⠟⠛⠉⠉⠉⠙⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⡿⠿⠿⠿⢷⣄⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⡿⠿⠛⠉⠁⠀⠀⠀⠀⠀⠉⢿⡷
GECKO
    return 0
  fi
  if [ "$cols" -ge 42 ] && [ "$available" -ge 21 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⠰⣿⠀⠀⣶⡆⠀⠀⠀⠀⠀⠀⠀⣀⣀⣠⣤⣶⣶⣶⣄
  ⠀⠀⠀⠀⠀⣤⡄⠀⢹⡄⣰⡏⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠉⠙⠻⣾⣿⣿⣄⣠⡴⡷⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⠿⡿⠀⠀⠀⠀⢠⣤⠀⠀⢠⣄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣿⡟⠁⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⢁⣶⠄⠀⠀⠀⠀⠈⣿⠀⢀⡾⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⡇⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⡶⠁⠀⠀⠐⠿⣦⣀⣼⣷⣾⣁⣀⣴⡄
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣧⣤⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠉⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⠟⠋⠉⠈⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣿⠿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣤⣄⣀⠀⠀⠀⠀⢠⣿⣿⡏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣶⣿⣿⡿
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠉⠉⠛⠛⠻⠿⠿⠿⠟⠁
  ⠀⠀⠀⠀⠀⠀⣀⣀⡀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⣀⣀⣀⣀
  ⠀⠀⠀⠀⠀⢸⣿⣿⣿⣷⣤⡀⠸⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⢀⣴⣿⠿⠿⠿⣿⣿⣶⡄
  ⢀⣄⠀⠀⠀⠈⣿⣿⣿⣿⣿⣿⣆⢻⣿⣿⣿⣿⣿⣿⣿⠀⢠⣿⠏⠀⠀⠀⠀⠀⠙⣿⣿⡆
  ⠘⠛⢦⡀⠰⣿⡘⣿⣿⣿⢿⣿⣿⣯⣿⣿⣿⣿⣿⣿⣿⡄⢸⣿⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿
  ⠀⠀⠀⠙⢦⣈⣷⡈⢻⣿⣧⡻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⢻⣦⡀⠀⠀⣀⠀⢀⣿⣿⡏
  ⠻⠿⠶⢤⣬⣿⣿⣿⣦⡙⢿⣷⡌⠻⣿⣿⣿⣿⣿⣿⣿⣿⣧⣄⠈⠛⠛⠋⢁⣤⣿⣿⡟
  ⠀⠀⠀⠀⠀⢉⣿⣿⣿⣿⣾⣿⣿⣆⠈⠛⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠀⣴⣶⠀⠀⠀⣠⣄
  ⠀⠀⠀⠸⠿⠋⠉⠉⠉⠛⠿⣿⣿⣿⡆⠀⠀⠈⠙⠻⠿⢿⣿⣿⣿⣿⠿⠿⠛⠉⠀⢀⡴⠋⠀⣀⡤⠞⠛⠋
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⣶⡶⠋⠀⣠⣶⣿⣷⡶⠟⠉⠀⢀⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⡿⢋⣠⣶⣿⣿⣿⣿⡿⠿⠟⠛⠛⠻⠟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⡿⠿⠿⢿⣄⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⡿⠿⠛⠉⠁⠀⠀⠀⠀⠈⢻⣷
GECKO
    return 0
  fi
  if [ "$cols" -ge 40 ] && [ "$available" -ge 20 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠀⢾⡇⠀⢰⣦⠀⠀⠀⠀⠀⠀⠀⣀⣀⣠⣴⣶⣶⣶⡀
  ⠀⠀⠀⠀⢠⣤⡀⠀⣷⣀⡾⠀⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⡇
  ⠀⠀⠀⠀⠀⠉⠙⠻⣿⣿⣧⣤⠴⠿⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⡿⠿⠇⠀⠀⠀⠀⣤⡄⠀⢠⣤
  ⠀⠀⠀⠀⠀⠀⠀⠀⢹⣿⣿⠁⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣟⢰⡷⠀⠀⢀⡀⠀⢹⡆⢀⡾⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⠀⠀⢀⣠⣾⣿⣿⣿⣿⣿⣿⣿⡿⠗⠀⠀⠀⠛⠳⣤⣼⣿⣿⣥⣤⢶⡆
  ⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠀⠀⠀⢨⣿⣿⠟⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⠛⠛⠛⠛⣹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣤⣀⣀⠀⢀⣾⣿⡟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⠿⣿⣿⣿⣿⣿⣿⣿⡿
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⠀⠉⠉⠙⠛⠋
  ⠀⠀⠀⠀⠀⣰⣶⣶⣤⡀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⣠⣤⣶⣶⣶⣦⣄
  ⠀⠀⠀⠀⠀⢻⣿⣿⣿⣿⣷⡄⢻⣿⣿⣿⣿⣿⣿⣿⠀⢀⣾⡿⠋⠉⠉⠉⠻⣿⣷⡄
  ⠸⣷⡀⠀⢠⣌⢿⣿⣿⣿⣿⣿⣎⣿⣿⣿⣿⣿⣿⣿⠀⢸⣿⠀⠀⠀⠀⠀⠀⢸⣿⣿
  ⠀⠀⠙⢦⡈⢻⡌⢻⣿⣿⡻⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠘⣿⡀⠀⠀⠀⠀⠀⢸⣿⣿
  ⣴⣦⣄⣀⣹⣷⣿⣦⡙⢿⣷⡜⢿⣿⣿⣿⣿⣿⣿⣿⣿⣄⠈⠻⠶⠴⠖⠃⣠⣿⣿⠏
  ⠀⠀⠀⠉⠙⠻⣿⣿⣿⣦⣿⣿⣆⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣶⣦⣴⣶⣿⣿⡿⠋⢀⣤⡀⠀⠀⢀⡀
  ⠀⠀⠀⢰⡶⠛⠛⠛⠻⢿⣿⣿⣿⡆⠀⠀⠉⠻⠿⣿⣿⣿⣿⣿⣿⣿⠿⠟⠋⠀⣠⡾⠋⠀⣀⡴⠿⠟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠁⠀⠀⠀⠀⠀⠀⠀⠈⢉⣥⣤⡴⠂⠀⣠⣾⣯⣤⡶⠛⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⡿⢋⣠⣶⣿⣿⣿⣿⡿⠶⠶⠒⠻⠿
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⡿⠿⢿⣧⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⡿⠿⠛⠉⠀⠀⠀⠀⠈⠹⣿⠆
GECKO
    return 0
  fi
  if [ "$cols" -ge 38 ] && [ "$available" -ge 19 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠐⢿⠀⠀⣶⠄⠀⠀⠀⠀⠀⠀⣀⣀⣤⣶⣶⣶⣦
  ⠀⠀⠀⠀⢠⣦⡀⢸⣆⣰⠃⠀⢀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣦⠶⠛⠃⠀⢰⣿⣿⣿⣿⣿⣿⣿⠟⠻⠀⠀⠀⠀⢴⡆⠀⢠⣶
  ⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠃⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣇⠺⠃⠀⢀⣀⠀⠀⣧⢀⡾⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⡆⢀⣀⣴⣿⣿⣿⣿⣿⣿⣿⡿⠟⠁⠀⠀⠈⠙⠳⣶⣿⣿⣷⠶⠺⠗
  ⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣀⡀⠀⠀⠀⠀⠀⢀⣿⣿⠏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠉⠉⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣦⣤⣠⣾⣿⡟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⡿⠉⠉⠛⠛⠿⠿⣿⣿⣿⠟
  ⠀⠀⠀⠀⠀⢀⣀⡀⠀⠀⠀⣾⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⢀⣀⣀⣀
  ⠀⠀⠀⠀⠀⣿⣿⣿⣷⣤⡀⢹⣿⣿⣿⣿⣿⣿⣿⠁⠀⣠⣾⠿⠿⠿⢿⣿⣦⡀
  ⢠⣄⠀⠀⠀⢹⣿⣿⣿⣿⣿⣌⣿⣿⣿⣿⣿⣿⣿⠀⢸⡿⠁⠀⠀⠀⠀⠙⣿⣿⡀
  ⠈⠙⢦⡀⠻⣇⠻⣿⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⡀⢸⣇⠀⠀⠀⠀⠀⠀⣿⣿⡇
  ⣠⣀⠀⠙⢶⣼⣦⡙⢿⣷⡝⢿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠻⣦⣀⣀⡴⠀⣰⣿⣿⠁
  ⠉⠉⠙⠛⠾⣿⣿⣿⣦⣻⣿⣆⠙⢿⣿⣿⣿⣿⣿⣿⣷⣦⣄⣀⣠⣤⣾⣿⡿⠃⣀
  ⠀⠀⠀⣠⣤⠾⠿⠿⣿⣿⣿⣿⣧⠀⠈⠛⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠋⠀⣠⠟⠃⠀⣠⣾⠷
  ⠀⠀⠀⠈⠀⠀⠀⠀⠀⠈⠙⠛⠛⠀⠀⠀⠀⠀⠉⠉⠉⢉⣉⣭⡥⠀⢀⣠⣾⣃⣤⠶⠋⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⡿⢋⣠⣶⣿⣿⣿⣿⡷⠶⠶⠶⡷
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣾⣿⣿⣿⣿⣿⣿⡁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠿⠟⠛⠉⠀⠀⠀⠀⠙⢷⡆
GECKO
    return 0
  fi
  if [ "$cols" -ge 36 ] && [ "$available" -ge 18 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⠸⡗⠀⢰⡆⠀⠀⠀⠀⠀⠀⣀⣠⣤⣶⣶⣶⡄
  ⠀⠀⠀⠀⢴⣦⣀⣻⣤⡏⠀⢀⡀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⡿
  ⠀⠀⠀⠀⠀⠀⠙⢿⣿⣷⠖⠛⠃⠀⢰⣿⣿⣿⣿⣿⣿⡿⣛⠃⠀⠀⠀⠰⣶⠀⠀⣶
  ⠀⠀⠀⠀⠀⠀⠀⢸⣿⡏⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣇⡛⠀⠀⣠⣄⠀⢹⣄⡾⠁⢀⡀
  ⠀⠀⠀⠀⠀⠀⠀⢸⣿⣷⣀⣤⣶⣿⣿⣿⣿⣿⣿⡿⠟⠋⠀⠀⠀⠀⠉⢻⣿⣿⠿⠛⠙⠋
  ⠀⠀⠀⠀⠀⠀⠀⠘⢿⣿⡿⠿⣿⣿⣿⣿⣿⣿⣿⣷⣤⣄⣀⠀⠀⠀⢀⣼⣿⠏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣾⣿⡟
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠈⠉⠉⠛⠛⠛⠋
  ⠀⠀⠀⠀⢀⣴⣶⣤⡀⠀⢸⣿⣿⣿⣿⣿⣿⣿⠃⠀⢀⣠⣴⣶⣶⣤⣄
  ⠀⠀⠀⠀⠘⣿⣿⣿⣿⣷⡈⣿⣿⣿⣿⣿⣿⣿⠀⢠⣿⠛⠉⠉⠉⠻⣿⣷⡀
  ⠸⢷⡀⠀⣶⠹⣿⣿⣿⣿⣿⣼⣿⣿⣿⣿⣿⣿⠀⣿⡇⠀⠀⠀⠀⠀⢸⣿⣧
  ⠀⠀⠙⢷⣌⣧⡘⢿⣿⡝⣿⣿⣿⣿⣿⣿⣿⣿⡆⠘⣧⡀⠀⠀⡀⠀⣸⣿⡏
  ⠻⠗⠶⢤⣿⣿⣿⣦⡻⣿⣎⠻⣿⣿⣿⣿⣿⣿⣿⣦⣈⠉⠛⢉⣠⣾⣿⡟⠁
  ⠀⠀⠀⣀⣨⣿⣿⣿⣿⣿⣿⣧⠈⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠀⣾⠇⠀⠀⣠⣦
  ⠀⠀⠀⠉⠁⠀⠀⠀⠉⠛⠿⠿⠀⠀⠀⠀⠉⠙⠛⠛⢛⣛⣛⡩⠁⢀⣤⣞⣁⣤⠖⠋⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣾⡿⢋⣠⣶⣿⣿⣿⣯⣤⠤⢴⣶
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣶⣿⣿⣿⣿⣿⣏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⠿⠟⠋⠉⠀⠀⠀⠉⢳⡶
GECKO
    return 0
  fi
  if [ "$cols" -ge 34 ] && [ "$available" -ge 17 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠀⢻⡂⠀⡶⠀⠀⠀⠀⠀⢀⣠⣤⣴⣶⣶⣶
  ⠀⠀⠀⠀⠶⢤⣀⣧⣼⠁⢀⣀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⠇
  ⠀⠀⠀⠀⠀⠀⠙⣿⣿⡖⠋⠉⠀⢰⣿⣿⣿⣿⣿⣿⢋⡍⠀⠀⠀⠀⢿⠀⢀⡿
  ⠀⠀⠀⠀⠀⠀⠀⣿⣿⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⡬⠁⠀⠠⣶⣀⣸⣦⣞⣀⣠⡄
  ⠀⠀⠀⠀⠀⠀⠀⣿⣿⣦⣴⣾⣿⣿⣿⣿⣿⣿⡟⠉⠀⠀⠀⠀⠀⢙⣿⣿⠛⠉⠈⠁
  ⠀⠀⠀⠀⠀⠀⠀⠘⠛⠛⠛⣻⣿⣿⣿⣿⣿⣿⣿⣶⣦⣤⣀⡀⢀⣼⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⡿⠛⠻⠿⢿⣿⣿⣿⣿⠟
  ⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⢀⣀⡀⠉⠁
  ⠀⠀⠀⠀⢸⣿⣿⣷⣤⡀⢿⣿⣿⣿⣿⣿⣿⠀⢀⣴⡿⠿⠿⢿⣷⣦
  ⢠⣄⠀⠀⣈⢿⣿⣿⣿⣷⡜⣿⣿⣿⣿⣿⣿⠀⣾⠏⠀⠀⠀⠀⠙⣿⣧
  ⠀⠉⠳⣌⠻⡌⢿⣿⡿⣿⣿⣿⣿⣿⣿⣿⣿⡀⢿⡄⠀⠀⠀⠀⢀⣿⣿
  ⢴⣦⣄⣈⣷⣿⣦⡹⣿⣎⠻⣿⣿⣿⣿⣿⣿⣷⡀⠛⠶⠶⠚⣀⣾⣿⠇
  ⠀⠀⠀⠈⣙⣿⣿⣿⣾⣿⣧⠈⠛⢿⣿⣿⣿⣿⣿⣷⣶⣶⣿⣿⡿⠃⢰⡦⠀⠀⢠⣄
  ⠀⠀⠀⠛⠉⠀⠈⠙⠻⠿⣿⠇⠀⠀⠈⠙⠛⠿⠿⠿⠿⢛⡋⠁⢀⣴⠋⣀⡤⠞⠋⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣿⡿⢋⣠⣶⣿⣿⣿⣥⣤⣤⣤
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣾⣿⣿⣿⣿⣏⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⣿⠿⠛⠋⠁⠀⠀⠉⠻⣶
GECKO
    return 0
  fi
  if [ "$cols" -ge 32 ] && [ "$available" -ge 16 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠐⣗⠀⣴⠆⠀⠀⠀⠀⢀⣠⣤⣴⣶⣶⣦
  ⠀⠀⠀⠐⠶⣤⣼⣴⡇⠀⣠⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿
  ⠀⠀⠀⠀⠀⠀⢹⣿⡿⠋⠉⠀⢠⣿⣿⣿⣿⣿⡿⢩⡍⠀⠀⠀⠘⡇⠀⡾⠃
  ⠀⠀⠀⠀⠀⠀⢸⣿⡇⠀⢀⣠⣾⣿⣿⣿⣿⣿⣿⠎⠀⠀⠺⢦⣄⣷⣾⣥⣤⡦
  ⠀⠀⠀⠀⠀⠀⠸⣿⣷⣾⣿⣿⣿⣿⣿⣿⣿⣏⠀⠀⠀⠀⠀⠀⣽⣿⠋⠁
  ⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⣼⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣤⣤⣼⣿⡏
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⣿⣿⣿⡏⠈⠉⠙⠛⠻⠿⠿⠟
  ⠀⠀⠀⠀⣠⣤⣤⡀⠀⢸⣿⣿⣿⣿⣿⣿⠀⠀⢀⣤⣴⣦⣤⣀
  ⢀⠀⠀⠀⢻⣿⣿⣿⣦⡘⣿⣿⣿⣿⣿⣿⠀⣴⡟⠉⠉⠉⠛⣿⣧
  ⠘⠳⣄⠰⣎⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⣿⠀⠀⠀⠀⠀⢸⣿⡇
  ⣠⡀⠈⢳⣼⣦⠻⣿⣞⢿⣿⣿⣿⣿⣿⣿⣆⠙⢧⣀⣠⠄⢀⣾⣿⠁
  ⠉⠉⠉⠛⢿⣿⣷⣮⣿⣧⠙⠿⣿⣿⣿⣿⣿⣷⣦⣤⣤⣶⣿⡿⠃⣠⠀⠀⠀⡀
  ⠀⠀⠰⠶⠋⠉⠛⠿⢿⣿⣧⠀⠀⠙⠻⠿⢿⣿⣿⠿⠿⠛⠉⢀⡴⠋⣀⡤⠞⠛
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣶⡾⢋⣠⣴⣿⣶⣛⣁⣀⣤⡀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣯⣶⣿⣿⣿⣿⡋⠉⠁⠀⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⣿⠿⠛⠋⠁⠀⠈⠙⢶⠄
GECKO
    return 0
  fi
  if [ "$cols" -ge 30 ] && [ "$available" -ge 15 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⠸⡆⢰⠖⠀⠀⠀⠀⢀⣤⣤⣶⣶⣷⡄
  ⠀⠀⠀⠘⠷⣤⣷⣾⢀⣠⡄⠀⣰⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⡀⠀⢀
  ⠀⠀⠀⠀⠀⠈⣿⣿⠋⠀⠀⢠⣿⣿⣿⣿⣿⡏⡴⠀⠀⠀⠈⢯⠀⡼⠁
  ⠀⠀⠀⠀⠀⠀⣿⣿⠀⣀⣴⣿⣿⣿⣿⣿⡿⠟⠀⠀⠀⠛⢦⣾⣿⡧⠶⠗
  ⠀⠀⠀⠀⠀⠀⠻⣿⣿⠿⣿⣿⣿⣿⣿⣿⣦⣄⣀⠀⠀⠀⣸⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⣿⣿⣿⣿⣿⡿⠿⢿⣿⣿⣷⣾⣿⡏
  ⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠈⠉⠉⠉
  ⠀⠀⠀⠀⣿⣿⣷⣄⠈⣿⣿⣿⣿⣿⣿⠀⢠⣶⠿⠿⠿⣷⣄
  ⢴⣆⠀⣠⣹⣿⣿⣿⣷⣽⣿⣿⣿⣿⣿⠀⣿⠁⠀⠀⠀⠘⣿⡇
  ⠀⠈⠳⣌⣧⡹⣿⣟⢿⣿⣿⣿⣿⣿⣿⡀⢿⡀⠀⢀⡀⢠⣿⡇
  ⠛⠓⠲⢾⣿⣷⣌⣿⣦⠻⢿⣿⣿⣿⣿⣷⣤⣉⣉⣉⣴⣿⡟⢀
  ⠀⠀⢠⡴⠚⠛⠿⣿⣿⣷⠀⠉⠻⢿⣿⣿⣿⣿⣿⡿⠟⠋⢀⠟⠃⣀⡴⠷
  ⠀⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠀⠀⠀⠀⠀⢠⣴⡶⠂⣠⣶⣿⡶⠋⢁⣀
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣯⣶⣿⣿⣿⡟⠋⠉⠉⠉
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⡿⠿⠛⠉⠁⠈⠙⢶⡆
GECKO
    return 0
  fi
  if [ "$cols" -ge 28 ] && [ "$available" -ge 14 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠀⢻⠀⡶⠀⠀⠀⠀⢀⣤⣤⣶⣾⣶
  ⠀⠀⠀⠘⠲⣼⣶⣇⣠⡄⠀⣰⣿⣿⣿⣿⣿⢿⠀⠀⠀⣀⠀⢀⡀
  ⠀⠀⠀⠀⠀⠘⣿⡏⠀⠀⢠⣿⣿⣿⣿⣿⡇⠆⠀⢀⡀⢹⣀⡜⠁
  ⠀⠀⠀⠀⠀⢸⣿⣇⣠⣴⣿⣿⣿⣿⣿⠟⠋⠀⠀⠈⠙⣾⣿⠗⠚⠋
  ⠀⠀⠀⠀⠀⠀⠛⠛⠛⣿⣿⣿⣿⣿⣿⣶⣦⣤⣀⡀⣰⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⠟⠙⠛⠿⠿⢿⣿⠏
  ⠀⠀⠀⢀⣤⣄⡀⠀⣿⣿⣿⣿⣿⣿⠀⠀⣠⣤⣤⣤⡀
  ⢀⡀⠀⠘⣿⣿⣿⣦⣹⣿⣿⣿⣿⣿⢀⡾⠋⠁⠉⠙⣿⣆
  ⠈⠳⣄⠻⡙⣿⣿⣿⣿⣿⣿⣿⣿⣿⠘⣇⠀⠀⠀⠀⣸⣿
  ⠶⠤⣌⣷⣿⣌⢻⣯⠻⣿⣿⣿⣿⣿⣦⡙⠲⠖⢊⣰⣿⠏
  ⠀⠀⢀⣬⠿⢿⣿⣿⣷⡈⠙⠿⣿⣿⣿⣿⣿⣿⣿⠟⠋⣰⠆⠀⣠⣦
  ⠀⠀⠈⠀⠀⠀⠈⠉⠛⠁⠀⠀⠀⠉⠉⢩⣭⡭⠀⣠⣾⣥⠖⠋⢁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣯⣶⣿⣿⣿⠛⠋⠉⠙⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠰⣿⡿⠿⠛⠉⠉⠉⠳⡦
GECKO
    return 0
  fi
  if [ "$cols" -ge 26 ] && [ "$available" -ge 13 ]; then
    cat >&2 <<'GECKO'
  ⠀⠀⠀⠀⠘⡆⢰⠆⠀⠀⠀⢀⣤⣤⣶⣶⣆
  ⠀⠀⠀⠛⠢⣷⣯⣠⠦⠀⢰⣿⣿⣿⣿⡿⠏⠀⠀⢠⡀⢀⡀
  ⠀⠀⠀⠀⠀⢹⣿⠀⠀⢠⣿⣿⣿⣿⣿⡘⠃⠀⣄⠀⣇⡼⠁⣀
  ⠀⠀⠀⠀⠀⢸⣿⣴⣾⣿⣿⣿⣿⣿⠋⠀⠀⠀⠀⣹⣿⠛⠉⠁
  ⠀⠀⠀⠀⠀⠈⠉⠉⣽⣿⣿⣿⣿⣿⣿⣷⣶⣤⣴⣿⠇
  ⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⠁⠀⠉⠉⠛⠛⠋
  ⠀⠀⠀⢸⣿⣶⣄⢸⣿⣿⣿⣿⡟⠀⣴⠾⠛⠿⣶⣄
  ⠲⣄⠠⡜⣿⣿⣿⣷⣿⣿⣿⣿⣇⢸⡇⠀⠀⠀⠘⣿⡄
  ⣠⣀⠳⣼⣎⢻⣯⢻⣿⣿⣿⣿⣿⡌⠳⣄⡠⠄⣸⣿⠁
  ⠀⠈⢉⣻⣿⣷⣿⣷⡉⠻⢿⣿⣿⣿⣷⣶⣶⣿⠟⢁⡤⠀⢀⣄
  ⠀⠀⠉⠀⠀⠈⠙⠛⠃⠀⠀⠉⠙⠛⢛⣻⡍⢀⣠⣎⡤⠖⠉⠁
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣯⣶⣿⣿⠟⠓⠋⠛⠃
  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠸⣿⠿⠟⠋⠉⠉⠑⢶
GECKO
    return 0
  fi
}
# END GENERATED GECKO

# Même réserve de lignes que le menu de connexion.
compact=0
if [ -n "$green" ]; then
  size=$(stty size <&2 2>/dev/null || echo '0 0')
  rows=${size% *}
  cols=${size#* }
  if [ "$rows" -ge 37 ] && [ "$cols" -ge 42 ]; then
    panel=17
  elif [ "$rows" -ge 32 ] && [ "$cols" -ge 42 ]; then
    panel=12
  elif [ "$rows" -ge 26 ]; then
    panel=9
  else
    panel=7
  fi
  available=$((rows - panel - 3))
  if [ "$available" -ge 13 ] && [ "$cols" -ge 26 ]; then
    if [ "$rows" -lt 32 ]; then compact=1; else info ""; fi
    case "${COLORFGBG:-}" in
      *';15') printf '%s' "$green" >&2 ;;
      *) printf '\033[38;2;65;221;165m' >&2 ;;
    esac
    installer_gecko
    printf '%s' "$reset" >&2
  fi
fi
gap() { if [ "$compact" -eq 0 ]; then info ""; fi; }
gap
info "  ${bold}Diakora CLI${reset}  ${dim}Installer${reset}"
gap

command -v curl >/dev/null 2>&1 || fail "curl is required"
command -v tar >/dev/null 2>&1 || fail "tar is required"

# ─────────────────────────────────────────────────────────────────────────
# La plateforme.
os="$(uname -s | tr '[:upper:]' '[:lower:]')"
case "$os" in
  linux|darwin) ;;
  *) fail "Unsupported platform: $os" ;;
esac

arch="$(uname -m)"
case "$arch" in
  x86_64|amd64) arch="amd64" ;;
  arm64|aarch64) arch="arm64" ;;
  *) fail "Unsupported architecture: $arch" ;;
esac

# ─────────────────────────────────────────────────────────────────────────
# La version demandee, ou la derniere publiee.
api="${DIAKORA_RELEASE_API:-https://api.github.com/repos/$REPO/releases/latest}"
if [ -n "$VERSION" ]; then
  api="${DIAKORA_RELEASE_API:-https://api.github.com/repos/$REPO/releases/tags/v$VERSION}"
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

step "Finding release  ${dim}$os/$arch${reset}"
release="$(curl -fsSL "$api")" || fail "Could not fetch release metadata"

# Les noms des fichiers de la release sont lus dans la release : le
# script ne devine pas la convention, il la demande.
asset_names() {
  printf '%s' "$release" | tr ',' '\n' | sed -n 's/.*"name": *"\([^"]*\)".*/\1/p'
}

tag="$(printf '%s' "$release" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n 1)"
[ -n "$tag" ] || fail "Missing release version"

# La version trouvee dans la release fait foi : c'est elle qui a ete
# publiee, quoi qu'en dise l'environnement.
VERSION="${tag#v}"

sums="$(asset_names | grep -E '_checksums\.txt$' | head -n 1)"
[ -n "$sums" ] || fail "Missing release checksums"

archive="$(asset_names | grep -E "_${os}_${arch}\.tar\.gz$" | head -n 1)"
[ -n "$archive" ] || fail "No archive for $os/$arch"

bundle="${sums}.sigstore.json"

base="${DIAKORA_RELEASE_BASE:-https://github.com/$REPO/releases/download/$tag}"

step "Downloading Diakora CLI $VERSION"
curl -fsSL "$base/$archive" -o "$tmp/$archive" || fail "Could not download archive"
curl -fsSL "$base/$sums" -o "$tmp/$sums" || fail "Could not download checksums"

# ─────────────────────────────────────────────────────────────────────────
# La signature du fichier de sommes.
#
# Elle est ce qui dit que le fichier de sommes vient de la release. La
# somme de l'archive, vérifiée ensuite, ne dit que ce que le fichier
# de sommes annonce.

cosign_sha256() {
  case "$1" in
    linux-amd64)  echo "4629c757b7618056f8ddd7e2625ae9fdd94c0372a65049520bc7d9df9efc7f71" ;;
    linux-arm64)  echo "c5d324e091826b0d7a78eb16fef316450b4eb9aaec045611c08ba06f5e73220a" ;;
    darwin-amd64) echo "2347488e5d5b25336644024dfeca5601b190e91197a71a917bda44744aff106c" ;;
    darwin-arm64) echo "5cf948c2f4dfe59687bdd0b8523709067383e03982cc543475c8a7dc70e92a76" ;;
    *) return 1 ;;
  esac
}

sha256_of() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -d' ' -f1
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | cut -d' ' -f1
  else
    echo ""
  fi
}

# cosign_binary returns the path of a cosign that can be trusted.
cosign_binary() {
  if command -v cosign >/dev/null 2>&1; then
    command -v cosign
    return 0
  fi

  local want name expected actual
  want="$os-$arch"
  name="cosign-$want"
  expected="$(cosign_sha256 "$want")" || return 1

  if [ ! -x "$tmp/cosign" ]; then
    step "Downloading Cosign $COSIGN_VERSION"
    curl -fsSL "$COSIGN_BASE/$name" -o "$tmp/cosign" || return 1
    chmod 0755 "$tmp/cosign"

    actual="$(sha256_of "$tmp/cosign")"
    if [ -z "$actual" ] || [ "$actual" != "$expected" ]; then
      rm -f "$tmp/cosign"
      return 1
    fi
  fi

  printf '%s\n' "$tmp/cosign"
}

verify_signature() {
  local cosign identity issuer
  cosign="$(cosign_binary)" || return 1

  identity="https://github.com/$REPO/.github/workflows/sign.yml@refs/tags/$tag"
  issuer="https://token.actions.githubusercontent.com"

  "$cosign" verify-blob "$tmp/$sums" \
    --bundle "$tmp/$bundle" \
    --certificate-identity "$identity" \
    --certificate-oidc-issuer "$issuer" \
    >/dev/null 2>&1
}

if [ "${DIAKORA_SKIP_VERIFY:-0}" = "1" ]; then
  info "  Warning: Signature verification disabled. The release origin is unverified."
else
  curl -fsSL "$base/$bundle" -o "$tmp/$bundle" || fail "Could not download signature"

  if ! verify_signature; then
    fail "Missing or invalid signature. Installation stopped."
  fi
  done_step "Release signature verified"
fi

# ─────────────────────────────────────────────────────────────────────────
# La somme de controle : le fichier annonce doit correspondre a
# l'archive telechargee.
# Le fichier de sommes porte "<sha256>  <nom>" sur chaque ligne.
expected="$(awk -v want="$archive" '$2 == want { print $1; exit }' "$tmp/$sums")"
actual="$(sha256_of "$tmp/$archive")"

if [ -z "$expected" ]; then
  fail "Missing checksum for $archive"
fi
if [ "$expected" != "$actual" ]; then
  fail "Checksum mismatch. Installation stopped."
fi
done_step "SHA-256 checksum verified"

tar -xzf "$tmp/$archive" -C "$tmp" || fail "Could not extract archive"

# ─────────────────────────────────────────────────────────────────────────
# L'installation.
binary="$(find "$tmp" -type f -name "diakora" ! -name "*.tar.gz" | head -n 1)"
[ -n "$binary" ] || fail "Missing executable in archive"

mkdir -p "$INSTALL_DIR"
if [ -w "$INSTALL_DIR" ]; then
  install -m 0755 "$binary" "$INSTALL_DIR/diakora" 2>/dev/null \
    || { cp "$binary" "$INSTALL_DIR/diakora" && chmod 0755 "$INSTALL_DIR/diakora"; }
else
  sudo install -m 0755 "$binary" "$INSTALL_DIR/diakora" \
    || fail "Could not install in $INSTALL_DIR"
fi



# ─────────────────────────────────────────────────────────────────────────
# Les completions et les pages de man, quand on sait ou les poser.
if [ -n "$COMPLETIONS_DIR" ]; then
  mkdir -p "$COMPLETIONS_DIR"
  for shell in bash zsh fish; do
    [ -f "$tmp/completions/diakora.$shell" ] || continue
    case "$shell" in
      bash) cp "$tmp/completions/diakora.$shell" "$COMPLETIONS_DIR/diakora" ;;
      zsh)  cp "$tmp/completions/diakora.$shell" "$COMPLETIONS_DIR/_diakora" ;;
      fish) cp "$tmp/completions/diakora.$shell" "$COMPLETIONS_DIR/diakora.fish" ;;
    esac
  done
  done_step "Shell completions installed in $COMPLETIONS_DIR."
fi

if [ -n "$MAN_DIR" ]; then
  mkdir -p "$MAN_DIR"
  for page in "$tmp"/man/*.1; do
    [ -f "$page" ] || continue
    cp "$page" "$MAN_DIR/"
  done
  done_step "Manual pages installed in $MAN_DIR."
fi

gap
done_step "${bold}Diakora CLI $VERSION installed${reset}"
info "    $INSTALL_DIR/diakora"
gap
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) info "  Add the install directory to your PATH:"
     info "    export PATH=\"$INSTALL_DIR:\$PATH\""
     gap ;;
esac
info "  Run ${bold}diakora${reset} to get started."
gap
