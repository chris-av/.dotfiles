#!/usr/bin/env bash
#
# Generate GTK 3/4 colors from the active kitty theme so GTK windows (Thunar,
# file pickers, dialogs) match the rest of the desktop.
#
# Source of truth: ~/.config/kitty/tmp/current-theme.conf (written by
# select-wallpaper.sh). Safe to run any time; it is idempotent.

set -euo pipefail

PALETTE_FILE="$HOME/.config/kitty/tmp/current-theme.conf"
THEME_DIR="$HOME/.config/gtk-theme"
TEMPLATE="$THEME_DIR/template.css"
GTK3_DIR="$HOME/.config/gtk-3.0"
GTK4_DIR="$HOME/.config/gtk-4.0"

if [[ ! -f "$PALETTE_FILE" ]]; then
  echo "update-gtk-theme: no palette at $PALETTE_FILE, skipping" >&2
  exit 0
fi
if [[ ! -f "$TEMPLATE" ]]; then
  echo "update-gtk-theme: missing template $TEMPLATE (did you 'stow gtk'?)" >&2
  exit 1
fi

# ── parse kitty palette (same keys as quickshell/Theme.qml) ──
declare -A pal
while read -r key value _; do
  if [[ "$value" =~ ^#[0-9a-fA-F]{6}$ ]]; then pal["$key"]="$value"; fi
done < <(grep -E '^\s*(background|foreground|selection_background|selection_foreground|active_border_color|color[0-9]+)\s' "$PALETTE_FILE")

theme_name=$(grep -oP 'TERM_PROFILE=\K\S+' "$PALETTE_FILE" || true)

: "${pal[background]:=#191724}"
: "${pal[foreground]:=#e0def4}"
: "${pal[color4]:=${pal[foreground]}}"
for i in 1 2 3 5 6; do : "${pal[color$i]:=${pal[color4]}}"; done
: "${pal[accent]:=${pal[active_border_color]:-${pal[color4]}}}"
: "${pal[selection_background]:=${pal[accent]}}"
: "${pal[selection_foreground]:=${pal[background]}}"

# ── light or dark? (perceived luminance of the background) ──
bg_hex=${pal[background]#\#}
r=$((16#${bg_hex:0:2})); g=$((16#${bg_hex:2:2})); b=$((16#${bg_hex:4:2}))
if (( 299 * r + 587 * g + 114 * b > 128000 )); then
  gtk_theme="adw-gtk3";      color_scheme="prefer-light"; prefer_dark=0
else
  gtk_theme="adw-gtk3-dark"; color_scheme="prefer-dark";  prefer_dark=1
fi

# ── render template ──
sed_args=()
for key in "${!pal[@]}"; do
  sed_args+=(-e "s/{{$key}}/${pal[$key]}/g")
done

mkdir -p "$GTK3_DIR" "$GTK4_DIR"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
sed "${sed_args[@]}" "$TEMPLATE" > "$tmp"

if grep -q '{{' "$tmp"; then
  echo "update-gtk-theme: unresolved placeholders:" >&2
  grep -o '{{[^}]*}}' "$tmp" | sort -u >&2
  exit 1
fi

override="$THEME_DIR/overrides/$theme_name.css"
if [[ -n "$theme_name" && -f "$override" ]]; then
  printf '\n/* ── overrides/%s.css ── */\n' "$theme_name" >> "$tmp"
  cat "$override" >> "$tmp"
fi

cp "$tmp" "$GTK3_DIR/gtk.css.new" && mv "$GTK3_DIR/gtk.css.new" "$GTK3_DIR/gtk.css"
cp "$tmp" "$GTK4_DIR/gtk.css.new" && mv "$GTK4_DIR/gtk.css.new" "$GTK4_DIR/gtk.css"

# ── settings.ini (keep any other keys, e.g. icon/cursor theme) ──
set_ini() { # file key value
  local file=$1 key=$2 value=$3
  [[ -f "$file" ]] || printf '[Settings]\n' > "$file"
  if grep -q "^$key=" "$file"; then
    sed -i "s|^$key=.*|$key=$value|" "$file"
  else
    sed -i "/^\[Settings\]/a $key=$value" "$file"
  fi
}
set_ini "$GTK3_DIR/settings.ini" gtk-theme-name "$gtk_theme"
set_ini "$GTK3_DIR/settings.ini" gtk-application-prefer-dark-theme "$prefer_dark"
# libadwaita ignores gtk-theme-name; drop it to avoid warnings
[[ -f "$GTK4_DIR/settings.ini" ]] && sed -i '/^gtk-theme-name=/d' "$GTK4_DIR/settings.ini"
set_ini "$GTK4_DIR/settings.ini" gtk-application-prefer-dark-theme "$prefer_dark"

# ── apply live ──
if command -v gsettings > /dev/null; then
  gsettings set org.gnome.desktop.interface color-scheme "$color_scheme"
  # toggling the theme name forces running GTK3 apps to re-read gtk.css
  gsettings set org.gnome.desktop.interface gtk-theme ''
  gsettings set org.gnome.desktop.interface gtk-theme "$gtk_theme"
fi

# a resident thunar daemon would keep stale state for new windows
if pgrep -f 'thunar --daemon' > /dev/null; then
  thunar -q || true
  (setsid thunar --daemon > /dev/null 2>&1 &)
fi

echo "gtk theme : $gtk_theme ($color_scheme) from ${theme_name:-unknown} palette"
