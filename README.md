# 🎵 MP3 YouTube Downloader

Download MP3 dari YouTube dengan kualitas terbaik (320kbps) menggunakan `yt-dlp`.

## 📋 Prerequisites

Pastikan sudah terinstall:
- **Python 3** 
- **yt-dlp** - Install dengan: `pip install yt-dlp`
- **ffmpeg** - Untuk konversi audio (biasanya sudah terinstall di Linux)

### Install Dependencies

```bash
# Install yt-dlp
pip install --break-system-packages yt-dlp

# Install ffmpeg (jika belum ada)
sudo pacman -S ffmpeg  # Arch/Manjaro
sudo apt install ffmpeg  # Debian/Ubuntu
```

## 🚀 Cara Penggunaan

### Metode 1: Menggunakan Bash Script

```bash
# Beri permission executable
chmod +x download.sh

# Download single video
./download.sh single <URL> [folder]

# Download playlist
./download.sh playlist <URL> [folder]

# Download dari search query
./download.sh search <query> [folder] [max_songs]

# Download dari channel YouTube
./download.sh channel <URL> [folder] [max_songs]
```

### Metode 2: Menggunakan Python Script

```bash
# Download single video
python download.py single <URL> [folder]

# Download playlist
python download.py playlist <URL> [folder] [max_songs]

# Download dari search query
python download.py search <query> [folder] [max_songs]

# Download dari channel YouTube
python download.py channel <URL> [folder] [max_songs]
```

### Metode 3: Langsung dengan yt-dlp

```bash
# Download single MP3
yt-dlp -x --audio-format mp3 --audio-quality 0 <URL>

# Download playlist
yt-dlp -x --audio-format mp3 --audio-quality 0 --yes-playlist <PLAYLIST_URL>

# Download dengan folder output khusus
yt-dlp -x --audio-format mp3 --audio-quality 0 -o "folder/%(title)s.%(ext)s" <URL>

# Download dari search
yt-dlp -x --audio-format mp3 --audio-quality 0 "ytsearch10:judul lagu"
```

## 📝 Contoh Penggunaan

### Download 1 Lagu
```bash
./download.sh single https://youtu.be/W97cSHwzquA
```

### Download Playlist ke Folder Khusus
```bash
./download.sh playlist https://www.youtube.com/playlist?list=PLxxx keroncong
```

### Download Lagu Wali Band
```bash
./download.sh search "Wali band full album" wali 50
```

### Download dari Channel Official
```bash
./download.sh channel https://www.youtube.com/@WalibandOfficial wali 50
```

## 🎯 Kualitas Audio

Script ini menggunakan setting kualitas terbaik:
- `--audio-quality 0` = Kualitas terbaik (0 = best, 9 = worst)
- `-f bestaudio` = Format audio terbaik yang tersedia
- `--audio-format mp3` = Konversi ke MP3

## 📁 Struktur Folder

```
mp3 downloader/
├── download.sh          # Bash script
├── download.py          # Python script
├── README.md           # Dokumentasi ini
└── install.sh          # Script instalasi otomatis
```

## ⚠️ Troubleshooting

### Error: yt-dlp not found
```bash
pip install --break-system-packages yt-dlp
```

### Error: ffmpeg not found
```bash
sudo pacman -S ffmpeg  # Arch/Manjaro
```

### Error: Permission denied (bash script)
```bash
chmod +x download.sh
```

### Download lambat
- Cek koneksi internet
- YouTube mungkin throttle download
- Gunakan proxy/VPN jika perlu

## 📌 Tips

1. **Download playlist besar**: Gunakan `--max-downloads` untuk batasi jumlah
2. **Skip file yang sudah ada**: yt-dlp otomatis skip file yang sudah ter-download
3. **Resume download**: Script bisa dilanjutkan jika terputus
4. **Metadata lengkap**: yt-dlp otomatis save judul, artist, dll

## 🎵 Contoh Download Lagu Keroncong

```bash
# Buat folder
mkdir keroncong

# Download playlist keroncong
./download.sh playlist https://www.youtube.com/watch?v=hCVJ54w9SYU keroncong 100
```

## 📄 License

Script ini dibuat untuk penggunaan pribadi. Hormati hak cipta dan gunakan untuk konten yang legal.

---
**Happy Downloading! 🎶**
