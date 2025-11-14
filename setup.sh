#!/usr/bin/env bash

### ===============================
###   CONSTANTS
### ===============================

ARCHI_URL="https://www.archimatetool.com/downloads/archi/5.7/Archi-Linux64-5.7.0.tgz"
ARCHI_TARBALL="Archi-Linux64-5.7.0.tgz"
ARCHI_INSTALL_DIR="$HOME/.local/share/Archi"

DESKTOP_URL="https://raw.githubusercontent.com/Diogo1457/ArchiMate-GNOME-Integration/refs/heads/main/archi.desktop"
DESKTOP_FILE="$HOME/.local/share/applications/archi.desktop"

### ===============================
###   DOWNLOAD ARCHI
### ===============================

echo "[INFO] Downloading ArchiMate (Archi)..."
wget -O "$ARCHI_TARBALL" "$ARCHI_URL"

echo "[INFO] Extracting..."
mkdir -p "$ARCHI_INSTALL_DIR"
tar -xvzf "$ARCHI_TARBALL" -C "$ARCHI_INSTALL_DIR" --strip-components=1

### ===============================
###   CLEAN UP
### ===============================

echo "[INFO] Removing downloaded archive..."
rm -f "$ARCHI_TARBALL"

### ===============================
###   DOWNLOAD DESKTOP FILE
### ===============================

echo "[INFO] Downloading GNOME desktop file..."
wget -O "$DESKTOP_FILE" "$DESKTOP_URL"

### ===============================
###   FIX USERNAME IN DESKTOP FILE
### ===============================

echo "[INFO] Replacing <USERNAME> with '$USER'..."
sed -i "s|<USERNAME>|${USER}|g" "$DESKTOP_FILE"

### ===============================
###   FIX DESKTOP FILE PERMISSIONS
### ===============================

echo "[INFO] Setting permissions..."
chmod +x "$DESKTOP_FILE"

### ===============================
###   DONE
### ===============================

echo "[SUCCESS] ArchiMate GNOME integration installed!"
echo "You should now see 'ArchiMate' in your GNOME app launcher."
