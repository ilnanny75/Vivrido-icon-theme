#!/bin/bash
# --- CONFIGURAZIONE PERCORSI ---
BASE="$HOME/.local/share/icons/Vivrido"
APPS="$BASE/scalable/apps"
PLACES="$BASE/scalable/places"
DEVICES="$BASE/scalable/devices"
MIMES="$BASE/scalable/mimetypes"

echo "🚀 Ricostruzione completa tema Vivrido (con Places)..."

# Creazione struttura cartelle
mkdir -p "$APPS" "$PLACES" "$DEVICES" "$MIMES"

# --- 1. SEZIONE PLACES (LE CARTELLE) ---
echo "📂 Generazione cartelle personalizzate..."

# Base Cartella Blu (Standard)
FOLDER_SVG='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#00C6FF"/><stop offset="100%" style="stop-color:#0072FF"/></linearGradient></defs><path d="M4,10 C4,8 5,8 6,8 L16,8 C18,8 19,11 21,11 L42,11 C43,11 44,12 44,13 L44,16 L4,16 Z" fill="#0072FF" opacity="0.8"/><rect x="4" y="14" width="40" height="26" rx="3" fill="url(#g)"/></svg>'

# Creazione cartella base e varianti
echo "$FOLDER_SVG" > "$PLACES/folder.svg"

# Cartella Home (con simbolo casa)
cat << 'EOF' > "$PLACES/folder-home.svg"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#00C6FF"/><stop offset="100%" style="stop-color:#0072FF"/></linearGradient></defs><path d="M4,10 C4,8 5,8 6,8 L16,8 C18,8 19,11 21,11 L42,11 C43,11 44,12 44,13 L44,16 L4,16 Z" fill="#0072FF" opacity="0.8"/><rect x="4" y="14" width="40" height="26" rx="3" fill="url(#g)" /><path d="M24,20 L16,27 L16,34 L21,34 L21,29 L27,29 L27,34 L32,34 L32,27 L24,20 Z" fill="#FFF" opacity="0.9"/></svg>
EOF

# Cartella Giochi (Viola con Gamepad)
cat << 'EOF' > "$PLACES/folder-games.svg"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#8E2DE2"/><stop offset="100%" style="stop-color:#4A00E0"/></linearGradient></defs><path d="M4,10 C4,8 5,8 6,8 L16,8 C18,8 19,11 21,11 L42,11 C43,11 44,12 44,13 L44,16 L4,16 Z" fill="#4A00E0" opacity="0.8"/><rect x="4" y="14" width="40" height="26" rx="3" fill="url(#g)" /><path d="M18,22 C16,22 14,24 14,26 L14,30 C14,32 16,34 18,34 L20,34 L22,32 L26,32 L28,34 L30,34 C32,34 34,32 34,30 L34,26 C34,24 32,22 30,22 L18,22 Z M29,26 A1,1 0 1 1 29,28 A1,1 0 1 1 29,26 Z M31,28 A1,1 0 1 1 31,30 A1,1 0 1 1 31,28 Z" fill="#FFF" opacity="0.9"/></svg>
EOF

# --- 2. SEZIONE APPS ---
echo "📱 Generazione applicazioni..."

# Web Browser (Orange)
cat << 'EOF' > "$APPS/web-browser.svg"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#FF512F"/><stop offset="100%" style="stop-color:#DD2476"/></linearGradient></defs><rect x="4" y="4" width="40" height="40" rx="10" fill="url(#g)"/><circle cx="24" cy="24" r="12" fill="none" stroke="#FFF" stroke-width="2" opacity="0.8"/></svg>
EOF

# Multimedia (Pink)
cat << 'EOF' > "$APPS/multimedia-player.svg"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#F02FC2"/><stop offset="100%" style="stop-color:#6094EA"/></linearGradient></defs><rect x="4" y="4" width="40" height="40" rx="10" fill="url(#g)"/><path d="M20,16 L20,32 L32,24 Z" fill="#FFF"/></svg>
EOF

# --- 3. SEZIONE DEVICES ---
echo "💾 Generazione hardware..."
DEV_SVG='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#bdc3c7"/><stop offset="100%" style="stop-color:#2c3e50"/></linearGradient></defs><rect x="6" y="8" width="36" height="32" rx="3" fill="url(#g)"/><circle cx="36" cy="34" r="2" fill="#00C6FF"/></svg>'
for d in drive-harddisk drive-removable-media computer; do echo "$DEV_SVG" > "$DEVICES/$d.svg"; done

# --- 4. CREAZIONE SYMLINKS ---
echo "🔗 Collegamento icone..."
# Places
cd "$PLACES"
ln -sf folder.svg folder-documents.svg
ln -sf folder.svg folder-download.svg
ln -sf folder.svg folder-music.svg
ln -sf folder.svg folder-pictures.svg
ln -sf folder-games.svg games.svg
# Apps
cd "$APPS"
ln -sf web-browser.svg firefox.svg
ln -sf web-browser.svg google-chrome.svg
ln -sf multimedia-player.svg vlc.svg

# --- 5. FINISH ---
gtk-update-icon-cache -f -t "$BASE"
echo "✅ TEMA VIVRIDO AGGIORNATO! Controlla ora il tuo file manager."
