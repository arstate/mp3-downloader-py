#!/bin/bash

# ============================================
# INSTALL SCRIPT - MP3 DOWNLOADER
# Install semua dependencies yang diperlukan
# ============================================

echo "╔════════════════════════════════════════╗"
echo "║  MP3 DOWNLOADER - INSTALLER            ║"
echo "╚════════════════════════════════════════╝"
echo ""

# Cek apakah sudah install yt-dlp
echo "📦 Checking yt-dlp..."
if command -v yt-dlp &> /dev/null; then
    echo "✅ yt-dlp sudah terinstall"
    yt-dlp --version
else
    echo "⏳ Installing yt-dlp..."
    pip install --break-system-packages yt-dlp
    if [ $? -eq 0 ]; then
        echo "✅ yt-dlp berhasil diinstall"
    else
        echo "❌ Gagal install yt-dlp"
        exit 1
    fi
fi

# Cek apakah sudah install ffmpeg
echo ""
echo "📦 Checking ffmpeg..."
if command -v ffmpeg &> /dev/null; then
    echo "✅ ffmpeg sudah terinstall"
    ffmpeg -version | head -1
else
    echo "⚠️  ffmpeg belum terinstall"
    echo "📥 Install ffmpeg dengan command:"
    echo "   sudo pacman -S ffmpeg  (untuk Arch/Manjaro)"
    echo "   sudo apt install ffmpeg  (untuk Debian/Ubuntu)"
fi

# Beri permission ke script
echo ""
echo "📝 Setting permissions..."
chmod +x download.sh
chmod +x install.sh
echo "✅ Permissions set"

# Test download
echo ""
echo "🧪 Testing download..."
echo "   Download test lagu instrumental..."

# Buat folder test
mkdir -p test

# Download test (lagu pendek instrumental)
yt-dlp -f bestaudio -x --audio-format mp3 --audio-quality 0 \
    -o "test/%(title)s.%(ext)s" \
    "https://www.youtube.com/results?search_query=royalty+free+music+instrumental" \
    --max-downloads 1 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Test download berhasil!"
    echo ""
    echo "📁 File test ada di folder: test/"
    rm -rf test
else
    echo "⚠️  Test download gagal (mungkin karena network)"
fi

echo ""
echo "╔════════════════════════════════════════╗"
echo "║  ✅ INSTALLATION COMPLETE!             ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "📖 Cara menggunakan:"
echo "   ./download.sh single <URL>"
echo "   ./download.sh playlist <URL>"
echo "   ./download.sh search <query>"
echo "   ./download.sh channel <URL>"
echo ""
echo "📝 Atau lihat README.md untuk dokumentasi lengkap"
echo ""
