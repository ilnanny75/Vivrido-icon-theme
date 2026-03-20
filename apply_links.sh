#!/bin/bash
CDIR=$HOME/.local/share/icons/Vivrido/scalable/apps

cd "$CDIR"

# Multimedia Audio
ln -sf multimedia-audio-player.svg rhythmbox.svg
ln -sf multimedia-audio-player.svg audacious.svg
ln -sf multimedia-audio-player.svg mplayer.svg
ln -sf multimedia-audio-player.svg vlc-audio.svg

# Multimedia Video
ln -sf multimedia-video-player.svg vlc.svg
ln -sf multimedia-video-player.svg mpv.svg
ln -sf multimedia-video-player.svg totem.svg
ln -sf multimedia-video-player.svg xfce4-vlc.svg

# Grafica
ln -sf multimedia-photo-viewer.svg ristretto.svg
ln -sf multimedia-photo-viewer.svg eog.svg
ln -sf multimedia-photo-viewer.svg gwenview.svg
ln -sf multimedia-photo-viewer.svg shotwell.svg

# Sistema & Utility
ln -sf utilities-system-monitor.svg xfce4-taskmanager.svg
ln -sf utilities-system-monitor.svg gnome-system-monitor.svg
ln -sf utilities-system-monitor.svg htop.svg

# Editor e File Manager (Re-link per sicurezza)
ln -sf accessories-text-editor.svg mousepad.svg
ln -sf accessories-text-editor.svg gedit.svg
ln -sf accessories-text-editor.svg geany.svg
ln -sf system-file-manager.svg thunar.svg

# Aggiungi questo alla fine dei tuoi script .sh
echo "Aggiornamento cache icone..."
gtk-update-icon-cache -q -f -t ~/.local/share/icons/Vivrido

echo "Vivrido: Script Symlinks aggiornato e applicato!"
