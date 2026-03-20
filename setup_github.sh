#!/bin/bash
# Percorso del tema
THEME_DIR="$HOME/.local/share/icons/Vivrido"
cd "$THEME_DIR"

echo "--- Creazione Documentazione per GitHub ---"

# 1. Creazione README.md
cat << 'EOF' > README.md
# 🌈 Vivrido Icon Theme

**Vivrido** è un tema di icone moderno, vibrante e pulito per desktop Linux, progettato seguendo le specifiche Freedesktop. Caratterizzato da gradienti audaci e uno stile minimalista, è nato su **MX Linux** per portare colore e modernità alla tua esperienza desktop.

## ✨ Caratteristiche
- 🎨 **Gradienti Vibranti**: Colori intensi e moderni.
- 📐 **Scalabilità**: Icone SVG perfette a qualsiasi dimensione.
- 🐧 **Compatibilità**: Testato su XFCE, GNOME, KDE e altri.
- 📂 **Standard XDG**: Segue rigorosamente le specifiche di naming.

## 🚀 Installazione

### Terminale (Metodo veloce)
Copia la cartella nel tuo percorso locale:
```bash
git clone [https://github.com/TUO_UTENTE/Vivrido.git](https://github.com/TUO_UTENTE/Vivrido.git) ~/.local/share/icons/Vivrido
gtk-update-icon-cache -f ~/.local/share/icons/Vivrido
