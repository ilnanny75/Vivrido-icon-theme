#!/bin/bash

# --- CONFIGURAZIONE BASE ---
BASE_DIR="$HOME/.local/share/icons/Vivrido"
SCALABLE="$BASE_DIR/scalable"

# --- FUNZIONI DI SUPPORTO ---
find_lila() {
    LILA_FOUND=$(find "$HOME" -maxdepth 4 -type d -name "Lila_HD" | head -n 1)
    if [ -z "$LILA_FOUND" ]; then return 1; else LILA_SORGENTE="$LILA_FOUND"; return 0; fi
}

generate_svg() {
    # $1:path, $2:col1, $3:col2, $4:simbolo(opzionale)
    cat << EOF > "$1"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
<defs><linearGradient id="g" x1="0%" y1="0%" x2="100%" y2="100%">
<stop offset="0%" style="stop-color:$2"/><stop offset="100%" style="stop-color:$3"/>
</linearGradient></defs>
<rect x="4" y="4" width="40" height="40" rx="10" fill="url(#g)"/>
<g fill="#FFF" opacity="0.8">$4</g>
</svg>
EOF
}

draw_folder() {
    # $1:path, $2:simbolo
    cat << EOF > "$1"
<svg width="48" height="48" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
<defs><linearGradient id="g" x1="0%" y1="0%" x2="0%" y2="100%">
<stop offset="0%" style="stop-color:#00C6FF"/><stop offset="100%" style="stop-color:#0072FF"/>
</linearGradient></defs>
<path d="M4,12 C4,10 5,10 6,10 L16,10 C18,10 19,13 21,13 L42,13 C43,13 44,14 44,15 L44,18 L4,18 Z" fill="#0072FF" opacity="0.6"/>
<rect x="4" y="16" width="40" height="24" rx="3" fill="url(#g)"/>
<g fill="#FFF" opacity="0.5" transform="translate(16,22) scale(0.6)">$2</g>
</svg>
EOF
}

# --- MENU ---
while true; do
    clear
    echo "=========================================="
    echo "      VIVRIDO CONTROL CENTER v3.0        "
    echo "=========================================="
    echo "1) 🏗️  Crea Struttura & Categorie"
    echo "2) 🧬 Sincronizza Nomi da Lila HD"
    echo "3) 🎨 Disegna App Custom (Terminale, Web...)"
    echo "4) 📂 Disegna Cartelle (Places)"
    echo "5) 🔄 Refresh Sistema (Cache & Panel)"
    echo "6) 🚀 GitHub: Commit & Push"
    echo "7) 🧹 Pulizia Script Vecchi"
    echo "q) Esci"
    echo "------------------------------------------"
    read -p "Scegli un'opzione: " opt

    case $opt in
        1)
            mkdir -p "$SCALABLE"/{apps,categories,devices,mimetypes,places,status}
            # Generazione categorie colorate
            generate_svg "$SCALABLE/categories/applications-internet.svg" "#00c6ff" "#0072ff"
            generate_svg "$SCALABLE/categories/applications-system.svg" "#eb3349" "#f45c43"
            generate_svg "$SCALABLE/categories/applications-office.svg" "#f2994a" "#f2c94c"
            echo "✅ Struttura e Categorie create."; sleep 1 ;;
        2)
            if find_lila; then
                find "$LILA_SORGENTE/apps" -maxdepth 1 -name "*.svg" -type f | while read -r icon; do
                    name=$(basename "$icon")
                    [ ! -f "$SCALABLE/apps/$name" ] && generate_svg "$SCALABLE/apps/$name" "#FF512F" "#DD2476"
                done
                echo "✅ Nomi sincronizzati."; sleep 1
            else
                echo "❌ Lila_HD non trovata!"; sleep 2
            fi ;;
        3)
            echo "🎨 Disegno icone App specifiche..."
            generate_svg "$SCALABLE/apps/utilities-terminal.svg" "#434343" "#000000" '<path d="M12,14 L14,12 L26,24 L14,36 L12,34 L22,24 Z M22,32 L34,32 L34,35 L22,35 Z"/>'
            generate_svg "$SCALABLE/apps/web-browser.svg" "#00c6ff" "#0072ff" '<path d="M24,12 A12,12 0 1 0 24,36 A12,12 0 1 0 24,12 M24,14 A10,10 0 1 1 24,34 A10,10 0 1 1 24,14 M14,24 L34,24 M24,14 Q28,24 24,34 Q20,24 24,14"/>'
            echo "✅ App principali aggiornate."; sleep 1 ;;
        4)
            echo "📂 Disegno cartelle Places..."
            draw_folder "$SCALABLE/places/folder-home.svg" '<path d="M12,4 L2,12 L2,24 L10,24 L10,16 L14,16 L14,24 L22,24 L22,12 Z"/>'
            draw_folder "$SCALABLE/places/folder-download.svg" '<path d="M12,2 V16 M6,10 L12,16 L18,10 M4,20 H20"/>'
            echo "✅ Cartelle aggiornate."; sleep 1 ;;
        5)
            gtk-update-icon-cache -f -t "$BASE_DIR"
            xfce4-panel -r
            echo "✅ Sistema rinfrescato."; sleep 1 ;;
        6)
            cd "$BASE_DIR"
            git add .
            read -p "Messaggio commit: " msg
            git commit -m "$msg"
            git push origin main
            echo "✅ GitHub aggiornato!"; sleep 2 ;;
        7)
            cd "$BASE_DIR"
            find . -maxdepth 1 -name "*.sh" ! -name "vivrido-manager.sh" -delete
            echo "✅ Cartella pulita."; sleep 1 ;;
        q) exit ;;
    esac
done
