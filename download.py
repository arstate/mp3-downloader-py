#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
MP3 YOUTUBE DOWNLOADER
Download MP3 dari YouTube dengan kualitas terbaik
Author: Auto-generated
"""

import os
import sys
import subprocess
from pathlib import Path


class MP3Downloader:
    """Class untuk download MP3 dari YouTube"""
    
    def __init__(self, output_folder: str = "."):
        self.output_folder = Path(output_folder)
        self.output_folder.mkdir(parents=True, exist_ok=True)
    
    def download_single(self, url: str) -> bool:
        """Download single video dari YouTube"""
        print(f"\n🎵 Downloading: {url}")
        
        cmd = [
            "yt-dlp",
            "-f", "bestaudio",
            "-x",
            "--audio-format", "mp3",
            "--audio-quality", "0",
            "-o", str(self.output_folder / "%(title)s.%(ext)s"),
            url
        ]
        
        try:
            subprocess.run(cmd, check=True)
            print("✅ Download selesai!")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Error: {e}")
            return False
        except FileNotFoundError:
            print("❌ Error: yt-dlp tidak ditemukan. Install dengan: pip install yt-dlp")
            return False
    
    def download_playlist(self, url: str, max_downloads: int = None) -> bool:
        """Download playlist dari YouTube"""
        print(f"\n🎵 Downloading playlist: {url}")
        
        cmd = [
            "yt-dlp",
            "-f", "bestaudio",
            "-x",
            "--audio-format", "mp3",
            "--audio-quality", "0",
            "-o", str(self.output_folder / "%(title)s.%(ext)s"),
            "--yes-playlist"
        ]
        
        if max_downloads:
            cmd.extend(["--max-downloads", str(max_downloads)])
        
        cmd.append(url)
        
        try:
            subprocess.run(cmd, check=True)
            print("✅ Playlist download selesai!")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Error: {e}")
            return False
        except FileNotFoundError:
            print("❌ Error: yt-dlp tidak ditemukan. Install dengan: pip install yt-dlp")
            return False
    
    def download_search(self, query: str, max_songs: int = 10) -> bool:
        """Download dari search query"""
        print(f"\n🎵 Searching: {query}")
        
        cmd = [
            "yt-dlp",
            "-f", "bestaudio",
            "-x",
            "--audio-format", "mp3",
            "--audio-quality", "0",
            "-o", str(self.output_folder / "%(title)s.%(ext)s"),
            "--max-downloads", str(max_songs),
            f"ytsearch{max_songs}:{query}"
        ]
        
        try:
            subprocess.run(cmd, check=True)
            print("✅ Download selesai!")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Error: {e}")
            return False
        except FileNotFoundError:
            print("❌ Error: yt-dlp tidak ditemukan. Install dengan: pip install yt-dlp")
            return False
    
    def download_channel(self, url: str, max_downloads: int = 50) -> bool:
        """Download dari YouTube channel"""
        print(f"\n🎵 Downloading dari channel: {url}")
        
        cmd = [
            "yt-dlp",
            "-f", "bestaudio",
            "-x",
            "--audio-format", "mp3",
            "--audio-quality", "0",
            "-o", str(self.output_folder / "%(title)s.%(ext)s"),
            "--yes-playlist",
            "--max-downloads", str(max_downloads),
            f"{url}/videos"
        ]
        
        try:
            subprocess.run(cmd, check=True)
            print("✅ Download selesai!")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Error: {e}")
            return False
        except FileNotFoundError:
            print("❌ Error: yt-dlp tidak ditemukan. Install dengan: pip install yt-dlp")
            return False


def show_banner():
    """Menampilkan banner"""
    print("\n" + "=" * 50)
    print("       🎵 MP3 YOUTUBE DOWNLOADER 🎵")
    print("       Kualitas Terbaik (320kbps)")
    print("=" * 50 + "\n")


def show_help():
    """Menampilkan bantuan"""
    print("""
📖 Cara Penggunaan:

1. Download single video:
   python download.py single <URL> [folder]

2. Download playlist:
   python download.py playlist <URL> [folder] [max_songs]

3. Download dari search query:
   python download.py search <query> [folder] [max_songs]

4. Download dari channel YouTube:
   python download.py channel <URL> [folder] [max_songs]

5. Tampilkan bantuan ini:
   python download.py help

📝 Contoh:
   python download.py single https://youtu.be/W97cSHwzquA
   python download.py playlist https://www.youtube.com/playlist?list=PLxxx
   python download.py search "Wali band full album" wali 50
   python download.py channel https://www.youtube.com/@WalibandOfficial wali 50
    """)


def main():
    """Main function"""
    show_banner()
    
    if len(sys.argv) < 2:
        show_help()
        sys.exit(1)
    
    command = sys.argv[1]
    
    if command == "help":
        show_help()
        sys.exit(0)
    
    if len(sys.argv) < 3:
        print("❌ Error: Argument tidak lengkap!")
        show_help()
        sys.exit(1)
    
    url_or_query = sys.argv[2]
    output_folder = sys.argv[3] if len(sys.argv) > 3 else "."
    max_downloads = int(sys.argv[4]) if len(sys.argv) > 4 else 50
    
    downloader = MP3Downloader(output_folder)
    
    if command == "single":
        downloader.download_single(url_or_query)
    elif command == "playlist":
        downloader.download_playlist(url_or_query, max_downloads)
    elif command == "search":
        downloader.download_search(url_or_query, max_downloads)
    elif command == "channel":
        downloader.download_channel(url_or_query, max_downloads)
    else:
        print(f"❌ Error: Command '{command}' tidak dikenal!")
        show_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
