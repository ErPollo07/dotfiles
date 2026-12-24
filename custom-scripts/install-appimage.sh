#!/bin/bash
# install-appimage — installs an AppImage in ~/Applications and creates its menu entry
#
# Usage: install-appimage path/to/Program.AppImage

set -euo pipefail

APPS_DIR="$HOME/Applications"
ICONS_DIR="$HOME/.local/share/icons"
DESKTOP_DIR="$HOME/.local/share/applications"

# ---------- Checks ----------------------------------------------------------
if [[ $# -ne 1 ]]; then
    echo "Usage: $(basename "$0") path/to/Program.AppImage" >&2
    exit 1
fi

src="$1"
if [[ ! -f "$src" ]]; then
    echo "Error: file '$src' not found." >&2
    exit 1
fi

file_name="$(basename "$src")"

# ---------- Program name ----------------------------------------------------
default_name="${file_name%.AppImage}"
default_name="${default_name%.appimage}"
read -rp "Program name [$default_name]: " program_name
program_name="${program_name:-$default_name}"

# Name used for the .desktop and icon files: no spaces, lowercase
safe_name="$(echo "$program_name" | tr ' ' '-' | tr '[:upper:]' '[:lower:]')"

# ---------- Move the AppImage -----------------------------------------------
mkdir -p "$APPS_DIR" "$ICONS_DIR" "$DESKTOP_DIR"
app_path="$APPS_DIR/$file_name"

if [[ "$(realpath "$src")" != "$(realpath -m "$app_path")" ]]; then
    mv "$src" "$app_path"
fi

chmod +x "$app_path"

echo "AppImage moved to $app_path"

# ---------- Extract in a temporary folder (deleted on exit) -----------------
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

echo "Extracting the AppImage (it may take a few seconds)..."
(cd "$tmp_dir" && "$app_path" --appimage-extract > /dev/null)
root="$tmp_dir/squashfs-root"

# ---------- Search for the icon ---------------------------------------------
icon_src=""

# 1. .DirIcon in the root (often a link to the real icon)
if [[ -e "$root/.DirIcon" ]]; then
    icon_src="$(realpath "$root/.DirIcon")"
fi

# 2. A png/svg in the root
if [[ -z "$icon_src" ]]; then
    icon_src="$(find "$root" -maxdepth 1 \( -name '*.png' -o -name '*.svg' \) | head -n1)"
fi

# 3. The biggest icon in usr/share/icons
if [[ -z "$icon_src" && -d "$root/usr/share/icons" ]]; then
    icon_src="$(find "$root/usr/share/icons" \( -name '*.png' -o -name '*.svg' \) \
                  -printf '%s %p\n' | sort -n | tail -n1 | cut -d' ' -f2-)"
fi

# 4. Not found: ask the user
if [[ -z "$icon_src" || ! -f "$icon_src" ]]; then
    echo "No icon found inside the AppImage."
    read -rp "Path of an icon (png/svg), or Enter to skip: " icon_src
    icon_src="${icon_src/#\~/$HOME}"   # expand a leading ~
fi

icon_line="Icon=application-x-executable"   # generic icon as a fallback
if [[ -n "$icon_src" && -f "$icon_src" ]]; then
    # Keep the real extension (an SVG renamed .png would not be shown)
    if file --mime-type -b "$icon_src" | grep -q svg; then ext="svg"; else ext="png"; fi
    icon_dest="$ICONS_DIR/$safe_name.$ext"
    cp "$icon_src" "$icon_dest"
    icon_line="Icon=$icon_dest"
    echo "Icon saved to $icon_dest"
else
    echo "No icon: the generic one will be used."
fi

# ---------- Category ----------------------------------------------------------
echo "Choose the menu category:"
categories=(Utility Development Office Graphics AudioVideo Network Game Education System Settings Science)
PS3="Number: "
select category in "${categories[@]}"; do
    [[ -n "${category:-}" ]] && break
    echo "Invalid choice, try again."
done

# ---------- Desktop entry ----------------------------------------------------
desktop_file="$DESKTOP_DIR/$safe_name.desktop"
cat > "$desktop_file" <<DESKTOP
[Desktop Entry]
Type=Application
Name=$program_name
Exec="$app_path"
$icon_line
Categories=$category;
Terminal=false
DESKTOP

# Refresh the menu (if the tools are installed)
command -v update-desktop-database > /dev/null && update-desktop-database "$DESKTOP_DIR" 2>/dev/null || true
command -v kbuildsycoca6 > /dev/null && kbuildsycoca6 > /dev/null 2>&1 || true

echo "Done! Menu entry created: $desktop_file"

