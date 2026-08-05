#!/usr/bin/env bash
#
# cleanup-cache.sh — measure (and optionally clear) regenerable dev caches on macOS.
#
# Usage:
#   ./cleanup-cache.sh            # REPORT ONLY — measures sizes, deletes nothing
#   ./cleanup-cache.sh --clean    # clears the clearly-safe caches (asks before each)
#   ./cleanup-cache.sh --clean -y # clears safe caches without prompting
#
# Philosophy: report by default. Only the "obviously regenerable" caches are ever
# auto-cleared. Anything personal or expensive-to-redownload (Archives, iOS
# DeviceSupport, simulator devices, SDK runtimes) is REPORTED ONLY with guidance —
# you delete those by hand after eyeballing them.

set -uo pipefail

CLEAN=0
ASSUME_YES=0
for arg in "$@"; do
  case "$arg" in
    --clean) CLEAN=1 ;;
    -y|--yes) ASSUME_YES=1 ;;
    -h|--help) grep '^#' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  esac
done

# ---- helpers ---------------------------------------------------------------

size() { du -sh "$1" 2>/dev/null | cut -f1; }   # human size or empty

report() {  # report <label> <path>
  local label="$1" path="$2" s
  [ -e "$path" ] || return 0
  s=$(size "$path"); [ -z "$s" ] && s="?"
  printf "  %-7s %s\n" "$s" "$label"
}

confirm() {  # confirm "<question>" -> 0 if yes
  [ "$ASSUME_YES" = "1" ] && return 0
  printf "    -> %s [y/N] " "$1"; read -r ans
  [ "$ans" = "y" ] || [ "$ans" = "Y" ]
}

clear_path() {  # clear_path <label> <path>   (rm -rf contents, keep the dir)
  local label="$1" path="$2"
  [ -e "$path" ] || return 0
  if confirm "clear $label ($(size "$path"))?"; then
    rm -rf "${path:?}/"* 2>/dev/null
    echo "    cleared $label"
  else
    echo "    skipped $label"
  fi
}

run_cmd() {  # run_cmd <label> <command...>
  local label="$1"; shift
  if confirm "run: $label?"; then
    "$@" && echo "    done: $label"
  else
    echo "    skipped: $label"
  fi
}

# ---- REPORT ----------------------------------------------------------------

echo "==================== DEV CACHE REPORT ===================="
echo

echo "[ SAFE — regenerable, auto-cleared with --clean ]"
report "Yarn cache"              "$HOME/Library/Caches/Yarn"
report "Yarn cache (.yarn)"      "$HOME/.yarn/cache"
report "npm cache"               "$HOME/.npm/_cacache"
report "Xcode DerivedData"       "$HOME/Library/Developer/Xcode/DerivedData"
report "Expo cache"              "$HOME/.expo"
report "CocoaPods cache"         "$HOME/Library/Caches/CocoaPods"
report "Homebrew cache"          "$HOME/Library/Caches/Homebrew"
report "HuggingFace cache"       "$HOME/.cache/huggingface"
report "Puppeteer Chromium"      "$HOME/.cache/puppeteer"
report "go-build cache"          "$HOME/Library/Caches/go-build"
echo

echo "[ REVIEW BY HAND — personal or costly to re-download ]"
report "Xcode Archives (release builds!)" "$HOME/Library/Developer/Xcode/Archives"
report "iOS DeviceSupport (debug symbols)" "$HOME/Library/Developer/Xcode/iOS DeviceSupport"
report "Simulator devices"        "$HOME/Library/Developer/CoreSimulator/Devices"
echo

# simulator device breakdown (largest first) — handy when devices balloon
if [ -d "$HOME/Library/Developer/CoreSimulator/Devices" ]; then
  echo "  Largest simulator devices:"
  du -sh "$HOME/Library/Developer/CoreSimulator/Devices/"* 2>/dev/null | sort -rh | head -6 | sed 's/^/    /'
  echo
fi

# installed SDK runtimes (the multi-GB downloads) — manual deletion only
if command -v xcrun >/dev/null 2>&1; then
  echo "  Installed simulator runtimes (delete unused ones manually):"
  xcrun simctl runtime list 2>/dev/null | sed 's/^/    /'
  echo
fi

if [ "$CLEAN" = "0" ]; then
  cat <<'EOF'
========================================================
Report only. Nothing deleted.
  Re-run with --clean to clear the SAFE caches (asks first).

For the REVIEW-BY-HAND items:
  # remove simulator devices you don't use (keep your daily driver UDID):
  xcrun simctl delete <UDID>
  xcrun simctl delete unavailable          # only nukes broken/missing-runtime ones
  # remove an unused SDK runtime (re-download needed if you want it back):
  xcrun simctl runtime delete <runtime-id>
  # old iOS debug symbols — delete versions you no longer debug on:
  ls ~/Library/Developer/Xcode/iOS\ DeviceSupport/
========================================================
EOF
  exit 0
fi

# ---- CLEAN (safe items only) -----------------------------------------------

echo "==================== CLEANING (safe items) ===================="
command -v yarn >/dev/null 2>&1 && run_cmd "yarn cache clean" yarn cache clean
command -v npm  >/dev/null 2>&1 && run_cmd "npm cache clean --force" npm cache clean --force
clear_path "Xcode DerivedData" "$HOME/Library/Developer/Xcode/DerivedData"
clear_path "Expo cache"        "$HOME/.expo"
clear_path "CocoaPods cache"   "$HOME/Library/Caches/CocoaPods"
clear_path "HuggingFace cache" "$HOME/.cache/huggingface"
clear_path "Puppeteer Chromium" "$HOME/.cache/puppeteer"
command -v brew >/dev/null 2>&1 && run_cmd "brew cleanup --prune=all" brew cleanup --prune=all
command -v xcrun >/dev/null 2>&1 && run_cmd "xcrun simctl delete unavailable" xcrun simctl delete unavailable

echo
echo "Done. Archives, iOS DeviceSupport, simulator devices and SDK runtimes were"
echo "left untouched — handle those by hand using the commands printed above."
