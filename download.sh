#!/bin/bash

# ============================================
# MP3 DOWNLOADER SCRIPT
# Download MP3 dari YouTube dengan kualitas terbaik
# ============================================

# Warna output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Fungsi untuk menampilkan banner
show_banner() {
    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════╗"
    echo "║     MP3 YOUTUBE DOWNLOADER             ║"
    echo "║     Kualitas Terbaik (320kbps)         ║"
    echo "╚════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Fungsi untuk download single video
download_single() {
    local url=$1
    local output_folder=$2
    
    if [ -z "$output_folder" ]; then
        output_folder="."
    fi
    
    echo -e "${GREEN}Downloading: ${url}${NC}"
    yt-dlp -f bestaudio \
           -x \
           --audio-format mp3 \
           --audio-quality 0 \
           -o "${output_folder}/%(title)s.%(ext)s" \
           "$url"
    
    echo -e "${GREEN}✓ Download selesai!${NC}"
}

# Fungsi untuk download playlist
download_playlist() {
    local url=$1
    local output_folder=$2
    
    if [ -z "$output_folder" ]; then
        output_folder="."
    fi
    
    echo -e "${GREEN}Downloading playlist: ${url}${NC}"
    yt-dlp -f bestaudio \
           -x \
           --audio-format mp3 \
           --audio-quality 0 \
           -o "${output_folder}/%(title)s.%(ext)s" \
           --yes-playlist \
           "$url"
    
    echo -e "${GREEN}✓ Playlist download selesai!${NC}"
}

# Fungsi untuk download dari search query
download_search() {
    local query=$1
    local output_folder=$2
    local max_downloads=${3:-10}
    
    if [ -z "$output_folder" ]; then
        output_folder="."
    fi
    
    echo -e "${GREEN}Searching: ${query}${NC}"
    yt-dlp -f bestaudio \
           -x \
           --audio-format mp3 \
           --audio-quality 0 \
           -o "${output_folder}/%(title)s.%(ext)s" \
           --max-downloads $max_downloads \
           "ytsearch${max_downloads}:${query}"
    
    echo -e "${GREEN}✓ Download selesai!${NC}"
}

# Fungsi untuk menampilkan bantuan
show_help() {
    echo -e "${YELLOW}Cara Penggunaan:${NC}"
    echo ""
    echo "1. Download single video:"
    echo "   ./download.sh single <URL> [folder]"
    echo ""
    echo "2. Download playlist:"
    echo "   ./download.sh playlist <URL> [folder]"
    echo ""
    echo "3. Download dari search query:"
    echo "   ./download.sh search <query> [folder] [max_songs]"
    echo ""
    echo "4. Download dari channel YouTube:"
    echo "   ./download.sh channel <URL> [folder] [max_songs]"
    echo ""
    echo "5. Tampilkan bantuan ini:"
    echo "   ./download.sh help"
    echo ""
    echo -e "${YELLOW}Contoh:${NC}"
    echo "   ./download.sh single https://youtu.be/W97cSHwzquA"
    echo "   ./download.sh playlist https://www.youtube.com/playlist?list=PLxxx"
    echo "   ./download.sh search 'Wali band full album' wali 50"
    echo "   ./download.sh channel https://www.youtube.com/@WalibandOfficial wali 50"
}

# Main script
show_banner

if [ $# -lt 1 ]; then
    show_help
    exit 1
fi

case $1 in
    single)
        if [ -z "$2" ]; then
            echo -e "${RED}Error: URL tidak boleh kosong!${NC}"
            exit 1
        fi
        download_single "$2" "$3"
        ;;
    playlist)
        if [ -z "$2" ]; then
            echo -e "${RED}Error: URL playlist tidak boleh kosong!${NC}"
            exit 1
        fi
        download_playlist "$2" "$3"
        ;;
    search)
        if [ -z "$2" ]; then
            echo -e "${RED}Error: Search query tidak boleh kosong!${NC}"
            exit 1
        fi
        download_search "$2" "$3" "$4"
        ;;
    channel)
        if [ -z "$2" ]; then
            echo -e "${RED}Error: URL channel tidak boleh kosong!${NC}"
            exit 1
        fi
        echo -e "${GREEN}Downloading dari channel: ${2}${NC}"
        yt-dlp -f bestaudio \
               -x \
               --audio-format mp3 \
               --audio-quality 0 \
               -o "${3:-.}/%(title)s.%(ext)s" \
               --yes-playlist \
               --max-downloads ${4:-50} \
               "$2/videos"
        echo -e "${GREEN}✓ Download selesai!${NC}"
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        echo -e "${RED}Error: Command tidak dikenal!${NC}"
        show_help
        exit 1
        ;;
esac

echo ""
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${GREEN}Terima kasih telah menggunakan MP3 Downloader!${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
