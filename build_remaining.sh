#!/bin/bash
# Percorsi base
SCALABLE="$HOME/.local/share/icons/Vivrido/scalable"
APPS="$SCALABLE/apps"
DEVICES="$SCALABLE/devices"
MIMETYPES="$SCALABLE/mimetypes"
PLACES="$SCALABLE/places"

# Funzione helper per scrivere file SVG
write_svg() {
    echo "$2" > "$1"
}

echo "--- Generazione pacchetto DEVICES (Hardware) ---"
mkdir -p "$DEVICES"

# Template per i Devices (Grigio Tech con LED Blu)
DEV_TEMPLATE='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" style="stop-color:#bdc3c7"/><stop offset="100%" style="stop-color:#2c3e50"/></linearGradient></defs><rect x="6" y="8" width="36" height="32" rx="3" fill="url(#g)"/><circle cx="36" cy="34" r="2" fill="#00C6FF"/></svg>'

for dev in drive-harddisk drive-optical drive-removable-media computer multimedia-player audio-card video-display network-wired network-wireless; do
    write_svg "$DEVICES/$dev.svg" "$DEV_TEMPLATE"
done

echo "--- Generazione pacchetto MIMETYPES (Tipi di file) ---"
mkdir -p "$MIMETYPES"

# Template per Documenti (Foglio bianco con banda colorata in basso)
MIME_DOC='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><path d="M10,4 L30,4 L38,12 L38,40 C38,42 36,44 34,44 L14,44 C12,44 10,42 10,40 Z" fill="#FDFDFD" stroke="#D0D0D0"/><path d="M30,4 L30,12 L38,12 Z" fill="#E0E0E0"/><rect x="10" y="38" width="28" height="6" fill="#0072FF" opacity="0.8"/></svg>'
MIME_IMAGE='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><path d="M10,4 L30,4 L38,12 L38,40 C38,42 36,44 34,44 L14,44 C12,44 10,42 10,40 Z" fill="#FDFDFD" stroke="#D0D0D0"/><circle cx="28" cy="20" r="4" fill="#8E2DE2" opacity="0.6"/></svg>'

write_svg "$MIMETYPES/text-x-generic.svg" "$MIME_DOC"
write_svg "$MIMETYPES/image-x-generic.svg" "$MIME_IMAGE"
write_svg "$MIMETYPES/video-x-generic.svg" "$MIME_IMAGE" # Usiamo lo stesso per ora

echo "--- Generazione icone APPS mancanti ---"
# Calcolatrice (Giallo/Arancio)
CALC_SVG='<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#f39c12"/><stop offset="100%" style="stop-color:#e67e22"/></linearGradient></defs><rect x="4" y="4" width="40" height="40" rx="8" fill="url(#g)"/><rect x="12" y="12" width="24" height="6" fill="#FFF" opacity="0.9"/><path d="M14,24 L20,24 M14,30 L20,30 M28,24 L34,24 M28,30 L34,30" stroke="#FFF" stroke-width="3"/></svg>'
write_svg "$APPS/accessories-calculator.svg" "$CALC_SVG"

# Aggiornamento Symlinks finali
echo "Applicazione collegamenti simbolici..."
ln -sf accessories-calculator.svg "$APPS/gnome-calculator.svg"
ln -sf accessories-calculator.svg "$APPS/galculator.svg"
ln -sf drive-harddisk.svg "$DEVICES/drive-fixed.svg"

# Refresh Cache finale
gtk-update-icon-cache -f -t "$HOME/.local/share/icons/Vivrido"

echo "TUTTE LE ICONE SONO STATE GENERATE!"
