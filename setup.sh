#!/bin/bash
echo "═══════════════════════════════════════"
echo "🔥 SETUP BAILEYS - HERIKEYZENLOCKER 🔥"
echo "═══════════════════════════════════════"

# Install dependensi
echo "📦 Install Node.js dan Git..."
pkg update && pkg upgrade -y
pkg install nodejs git -y

# Clone repo Bos
echo "📥 Clone repo wiskesocketbaileys-Heri..."
git clone https://github.com/HeriTezzRorw2/wiskesocketbaileys-Heri.git

# Masuk ke folder
cd wiskesocketbaileys-Heri

# Update Baileys
echo "🔄 Update Baileys ke versi terbaru..."
git pull https://github.com/WhiskeySockets/Baileys.git master
git push origin main --force

# Tambah alias ke .bashrc
echo "⚡ Menambahkan alias update-baileys..."
grep -q "alias update-baileys" ~/.bashrc || echo 'alias update-baileys="cd ~/wiskesocketbaileys-Heri && git pull https://github.com/WhiskeySockets/Baileys.git master && git push origin main --force"' >> ~/.bashrc

source ~/.bashrc

echo "═══════════════════════════════════════"
echo "✅ SELESAI! BAILEYS BOS SIAP PAKE!"
echo "🔥 Besok update cukup ketik: update-baileys"
echo "═══════════════════════════════════════"
