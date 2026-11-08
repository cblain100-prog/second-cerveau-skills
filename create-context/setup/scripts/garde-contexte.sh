#!/bin/bash
# Garde-fou des fichiers chargés par Claude (_context.md, AGENTS.md).
# Hook PostToolUse sur Edit|Write : après chaque écriture d'un de ces fichiers, vérifie qu'il ne
# déborde pas (trop long, versions remplacées gardées, journal daté). Si oui, sort en code 2 :
# le message part à Claude, qui doit désengorger le fichier dans la foulée.
# Règle complète : AGENTS.md racine, section « Quel fichier pour quoi ».

MAX_LIGNES_CONTEXTE=150
MAX_OCTETS_AGENTS=16000

input="$(cat)"
f="$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)"
[ -n "$f" ] && [ -f "$f" ] || exit 0

nom="$(basename "$f")"
problemes=""

case "$nom" in
  _context.md)
    lignes=$(wc -l < "$f" | tr -d ' ')
    [ "$lignes" -gt "$MAX_LIGNES_CONTEXTE" ] && problemes="$problemes
- $lignes lignes (plafond $MAX_LIGNES_CONTEXTE)."
    anciennes=$(grep -ciE 'supersed|pour l.historique|ne prime plus|remplace (la|le|l.|les) .*(du|le) 20[0-9]{2}-' "$f")
    [ "$anciennes" -gt 0 ] && problemes="$problemes
- $anciennes ligne(s) qui gardent une version remplacée (« supersédé », « pour l'historique », « remplace X du … »)."
    journal=$(grep -cE '^#{2,4} .*20[0-9]{2}-[0-9]{2}-[0-9]{2}.*\((messagerie|telegram|journal)\)' "$f")
    [ "$journal" -gt 0 ] && problemes="$problemes
- $journal entrée(s) de journal datées (« ## AAAA-MM-JJ (messagerie) »)."
    ;;
  AGENTS.md)
    octets=$(wc -c < "$f" | tr -d ' ')
    [ "$octets" -gt "$MAX_OCTETS_AGENTS" ] && problemes="$problemes
- $octets octets (plafond $MAX_OCTETS_AGENTS) : ce fichier est chargé à chaque session."
    ;;
  *) exit 0 ;;
esac

[ -z "$problemes" ] && exit 0

cat >&2 <<EOF
Garde-contexte : $f déborde.$problemes
À faire maintenant, avant de continuer :
- Une version remplacée : réécrire la ligne avec la décision actuelle, l'ancienne disparaît (git la garde).
- Un détail long ou un raisonnement réutilisable : une note dans Docs/ (frontmatter date + source), et une ligne de routing ici.
- Une info datée : une note datée du terrain, jamais un bloc daté dans ce fichier.
- Une règle de domaine dans un AGENTS.md racine : la descendre dans le terrain concerné.
EOF
exit 2
