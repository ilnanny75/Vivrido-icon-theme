#!/bin/bash
BASE_DIR="$HOME/.local/share/icons/Vivrido/scalable"

# Funzione per creare SVG velocemente
create_svg() {
    echo "$3" > "$BASE_DIR/$1/$2.svg"
}

echo "Generazione icone in corso..."

# --- CATEGORIES (Menu di Sistema) ---
# Usiamo il gradiente Blu/Ciano per le categorie
CAT_SVG='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#00C6FF"/><stop offset="100%" style="stop-color:#0072FF"/></linearGradient></defs><rect x="4" y="4" width="40" height="40" rx="20" fill="url(#g)"/><circle cx="24" cy="24" r="10" fill="#FFF" opacity="0.7"/></svg>'

create_svg "categories" "applications-education" "$CAT_SVG"
create_svg "categories" "applications-games" "$CAT_SVG"
create_svg "categories" "applications-graphics" "$CAT_SVG"
create_svg "categories" "applications-internet" "$CAT_SVG"
create_svg "categories" "applications-multimedia" "$CAT_SVG"
create_svg "categories" "applications-office" "$CAT_SVG"
create_svg "categories" "applications-system" "$CAT_SVG"
create_svg "categories" "applications-utilities" "$CAT_SVG"

# --- DEVICES (Hardware) ---
# Usiamo un gradiente Grigio Tech/Argento
DEV_SVG='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#bdc3c7"/><stop offset="100%" style="stop-color:#2c3e50"/></linearGradient></defs><rect x="6" y="6" width="36" height="36" rx="4" fill="url(#g)"/><rect x="10" y="32" width="28" height="4" rx="1" fill="#FFF" opacity="0.3"/></svg>'

create_svg "devices" "drive-harddisk" "$DEV_SVG"
create_svg "devices" "drive-removable-media" "$DEV_SVG"
create_svg "devices" "input-gaming" "$DEV_SVG"
create_svg "devices" "input-keyboard" "$DEV_SVG"
create_svg "devices" "input-mouse" "$DEV_SVG"
create_svg "devices" "multimedia-player" "$DEV_SVG"
create_svg "devices" "printer" "$DEV_SVG"

# --- STATUS (Barra di sistema - Simboliche) ---
# Queste sono solitamente bianche semplici per la leggibilità
STA_SVG='<svg width="16" height="16" viewBox="0 0 16 16" xmlns="http://www.w3.org/2000/svg"><path d="M8,2 L2,14 L14,14 Z" fill="#FFF" opacity="0.9"/></svg>'

create_svg "status" "audio-volume-high" "$STA_SVG"
create_svg "status" "audio-volume-medium" "$STA_SVG"
create_svg "status" "audio-volume-low" "$STA_SVG"
create_svg "status" "audio-volume-muted" "$STA_SVG"
create_svg "status" "battery-full" "$STA_SVG"
create_svg "status" "network-transmit-receive" "$STA_SVG"
create_svg "status" "user-available" "$STA_SVG"

echo "Icone generate! Ora applico i symlink..."

# --- AGGIORNAMENTO SYMLINK ---
./apply_links.sh

# Aggiornamento Cache
gtk-update-icon-cache -f "$HOME/.local/share/icons/Vivrido"

# Aggiungi questo alla fine dei tuoi script .sh
echo "Aggiornamento cache icone..."
gtk-update-icon-cache -q -f -t ~/.local/share/icons/Vivrido


echo "Operazione completata con successo. Controlla il tuo menu!"
