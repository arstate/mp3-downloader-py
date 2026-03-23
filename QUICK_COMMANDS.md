# 🎵 QUICK COMMANDS - MP3 Downloader

## Download Single Lagu
```bash
cd "mp3 downloader"
./download.sh single https://youtu.be/W97cSHwzquA
```

## Download Playlist
```bash
./download.sh playlist https://www.youtube.com/playlist?list=PLxxxxxx
```

## Download dari Search
```bash
./download.sh search "waliband full album" wali 50
```

## Download dari Channel
```bash
./download.sh channel https://www.youtube.com/@WalibandOfficial wali 50
```

## Download dengan Python
```bash
python download.py single https://youtu.be/W97cSHwzquA
python download.py search "waliband" wali 30
```

## Langsung dengan yt-dlp
```bash
# Single
yt-dlp -x --audio-format mp3 --audio-quality 0 <URL>

# Playlist
yt-dlp -x --audio-format mp3 --audio-quality 0 --yes-playlist <PLAYLIST_URL>

# Search
yt-dlp -x --audio-format mp3 --audio-quality 0 "ytsearch20:lagu keroncong"

# Channel
yt-dlp -x --audio-format mp3 --audio-quality 0 --max-downloads 50 <CHANNEL_URL>/videos
```

## Install Dependencies
```bash
# Install yt-dlp
pip install --break-system-packages yt-dlp

# Install ffmpeg
sudo pacman -S ffmpeg
```

## Run Installer
```bash
chmod +x install.sh
./install.sh
```
