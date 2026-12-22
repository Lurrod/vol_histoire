#!/usr/bin/env bash
# Supprime les sauvegardes de la base vieilles de plus de 30 jours (à lancer SUR
# le serveur, chaque jour, avec l'utilisateur qui les crée : deploy/README.md).
#
#   bash scripts/purge-backups.sh             # supprime
#   bash scripts/purge-backups.sh --dry-run   # liste sans supprimer
#
# Durée annoncée par la politique de confidentialité (section 4) : un compte
# supprimé ne doit pas survivre plus longtemps dans une copie. Changer l'une
# sans l'autre rendrait la page inexacte.
#
# Seuls les fichiers « backup-vol_histoire-*.sql.gz » posés directement dans le
# dossier personnel sont visés (BACKUP_DIR pour un autre dossier) : les
# sauvegardes des autres applications du serveur ne sont jamais touchées.
set -euo pipefail

RETENTION_DAYS=30
dir="${BACKUP_DIR:-$HOME}"

case "${1:-}" in
  '') action=(-print -delete) ;;
  --dry-run) action=(-print) ;;
  *)
    echo "Option inconnue : $1 (seule --dry-run existe)" >&2
    exit 2
    ;;
esac

# -mmin : 30 jours à la minute près (-mtime +30 garderait jusqu'à 31 jours).
find "$dir" -maxdepth 1 -type f -name 'backup-vol_histoire-*.sql.gz' \
  -mmin "+$((RETENTION_DAYS * 24 * 60))" "${action[@]}"
