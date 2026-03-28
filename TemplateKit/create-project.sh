#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_TEMPLATE_DIR="$SCRIPT_DIR/StandardAppleApp.xctemplate"
INSTALLED_TEMPLATE_DIR="$HOME/Library/Developer/Xcode/Templates/Project Templates/iOS/StandardAppleApp.xctemplate"

usage() {
  cat <<'USAGE'
Usage:
  bash TemplateKit/create-project.sh --name <Projektname> [Optionen]

Optionen:
  --name <name>                 Projektname (Pflicht)
  --destination <dir>           Zielordner (Default: aktuelles Verzeichnis)
  --bundle-prefix <prefix>      Bundle Prefix (Default: com.example)
  --team-id <id>                Apple Team ID (Default: leer)
  --target-strategy <value>     iosOnly | iosWithOptionalExtensions (Default: iosOnly)
  --persistence <value>         true | false (Default: true)
  --init-git <value>            true | false (Default: true)
  --open                        Öffnet den erzeugten Ordner im Finder
  --help                        Hilfe anzeigen

Hinweis:
  Dieses Skript erzeugt ein Codex-/Scaffold-Projekt aus Template-Dateien.
  Für ein vollständig generiertes Xcode-Projekt (.xcodeproj) nutze weiterhin
  in Xcode: File > New > Project > Standard Apple App.
USAGE
}

escape_sed_replacement() {
  printf '%s' "$1" | sed -e 's/[&|\\]/\\&/g'
}

to_identifier() {
  local raw="$1"
  local identifier
  identifier="$(printf '%s' "$raw" | tr -cd '[:alnum:]')"
  if [ -z "$identifier" ]; then
    identifier="App"
  fi
  printf '%s' "$identifier"
}

project_name=""
destination="$(pwd)"
bundle_prefix="com.example"
team_id=""
target_strategy="iosOnly"
persistence_enabled="true"
init_git="true"
open_dir="false"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --name)
      project_name="${2:-}"
      shift 2
      ;;
    --destination)
      destination="${2:-}"
      shift 2
      ;;
    --bundle-prefix)
      bundle_prefix="${2:-}"
      shift 2
      ;;
    --team-id)
      team_id="${2:-}"
      shift 2
      ;;
    --target-strategy)
      target_strategy="${2:-}"
      shift 2
      ;;
    --persistence)
      persistence_enabled="${2:-}"
      shift 2
      ;;
    --init-git)
      init_git="${2:-}"
      shift 2
      ;;
    --open)
      open_dir="true"
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unbekannte Option: $1"
      usage
      exit 1
      ;;
  esac
done

if [ -z "$project_name" ]; then
  echo "Fehler: --name ist erforderlich."
  usage
  exit 1
fi

if [ "$target_strategy" != "iosOnly" ] && [ "$target_strategy" != "iosWithOptionalExtensions" ]; then
  echo "Fehler: --target-strategy muss iosOnly oder iosWithOptionalExtensions sein."
  exit 1
fi

if [ "$persistence_enabled" != "true" ] && [ "$persistence_enabled" != "false" ]; then
  echo "Fehler: --persistence muss true oder false sein."
  exit 1
fi

if [ "$init_git" != "true" ] && [ "$init_git" != "false" ]; then
  echo "Fehler: --init-git muss true oder false sein."
  exit 1
fi

template_dir=""
if [ -d "$LOCAL_TEMPLATE_DIR" ]; then
  template_dir="$LOCAL_TEMPLATE_DIR"
elif [ -d "$INSTALLED_TEMPLATE_DIR" ]; then
  template_dir="$INSTALLED_TEMPLATE_DIR"
else
  echo "Fehler: Kein Template gefunden."
  echo "Erwartet unter:"
  echo "  - $LOCAL_TEMPLATE_DIR"
  echo "  - $INSTALLED_TEMPLATE_DIR"
  exit 1
fi

mkdir -p "$destination"
project_dir="$destination/$project_name"

if [ -e "$project_dir" ]; then
  echo "Fehler: Ziel existiert bereits: $project_dir"
  exit 1
fi

mkdir -p "$project_dir"
rsync -a --exclude 'TemplateInfo.plist' --exclude '.DS_Store' "$template_dir/" "$project_dir/"

if [ "$target_strategy" = "iosOnly" ] && [ -d "$project_dir/Extensions" ]; then
  rm -rf "$project_dir/Extensions"
fi

project_identifier="$(to_identifier "$project_name")"

escaped_project_name="$(escape_sed_replacement "$project_name")"
escaped_project_identifier="$(escape_sed_replacement "$project_identifier")"
escaped_bundle_prefix="$(escape_sed_replacement "$bundle_prefix")"
escaped_team_id="$(escape_sed_replacement "$team_id")"
escaped_target_strategy="$(escape_sed_replacement "$target_strategy")"
escaped_persistence="$(escape_sed_replacement "$persistence_enabled")"

while IFS= read -r -d '' file; do
  sed -i '' \
    -e "s|___PACKAGENAME:identifier___|$escaped_project_identifier|g" \
    -e "s|___PACKAGENAMEASIDENTIFIER___|$escaped_project_identifier|g" \
    -e "s|___PACKAGENAME___|$escaped_project_name|g" \
    -e "s|___VARIABLE_bundlePrefix___|$escaped_bundle_prefix|g" \
    -e "s|___VARIABLE_teamIdentifier___|$escaped_team_id|g" \
    -e "s|___VARIABLE_targetStrategy___|$escaped_target_strategy|g" \
    -e "s|___VARIABLE_persistenceEnabled___|$escaped_persistence|g" \
    "$file"
done < <(find "$project_dir" -type f -print0)

if [ -f "$project_dir/___PACKAGENAME___App.swift" ]; then
  mv "$project_dir/___PACKAGENAME___App.swift" "$project_dir/${project_identifier}App.swift"
fi

if [ -d "$project_dir/Scripts" ]; then
  chmod +x "$project_dir/Scripts"/*.sh 2>/dev/null || true
fi

if [ "$init_git" = "true" ]; then
  (
    cd "$project_dir"
    if git init -b main >/dev/null 2>&1; then
      echo "Git initialisiert (main)."
    elif git init >/dev/null 2>&1; then
      echo "Git initialisiert (Standard-Branch)."
    else
      echo "Warnung: Git konnte nicht initialisiert werden."
      echo "Falls du Xcode-Tools nutzt, prüfe ggf. die Xcode-Lizenz mit: sudo xcodebuild -license"
    fi
  )
fi

echo "Projektgerüst erstellt: $project_dir"
echo ""
echo "Nächste Schritte:"
echo "1) Öffne den Ordner in Codex und arbeite direkt mit den Artefakten."
echo "2) Für ein echtes .xcodeproj nutze Xcode: File > New > Project > Standard Apple App."
echo "3) Führe danach im Projekt aus: bash Scripts/bootstrap.sh"

if [ "$open_dir" = "true" ]; then
  open "$project_dir"
fi
