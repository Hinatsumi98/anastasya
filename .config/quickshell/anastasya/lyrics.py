#!/usr/bin/env python3
import json
import re
import subprocess
import sys
import urllib.parse
import urllib.request

def run(cmd):
    try:
        return subprocess.check_output(cmd, text=True, stderr=subprocess.DEVNULL).strip()
    except Exception:
        return ""

def parse_lrc(lrc_text):
    lines = []
    for raw in lrc_text.splitlines():
        m = re.match(r"\[(\d+):(\d+(?:\.\d+)?)\](.*)", raw)
        if m:
            mins, secs, text = int(m.group(1)), float(m.group(2)), m.group(3).strip()
            if text:
                lines.append((mins * 60 + secs, text))
    return lines

def fetch_lyrics(artist, title):
    q = urllib.parse.urlencode({"artist_name": artist, "track_name": title})
    url = f"https://lrclib.net/api/get?{q}"
    req = urllib.request.Request(url, headers={"User-Agent": "Quickshell-Anastasya/1.0"})
    try:
        with urllib.request.urlopen(req, timeout=5) as resp:
            data = json.loads(resp.read().decode("utf-8"))
            if data.get("syncedLyrics"):
                return ("synced", parse_lrc(data["syncedLyrics"]))
            if data.get("plainLyrics"):
                return ("plain", data["plainLyrics"].splitlines())
    except Exception:
        pass
    return ("none", [])

def main():
    status = run(["playerctl", "-p", "spotify", "status"])
    if not status:
        print(json.dumps({"status": "Stopped", "title": "", "artist": "", "lyric": ""}))
        return

    artist = run(["playerctl", "-p", "spotify", "metadata", "xesam:artist"])
    title = run(["playerctl", "-p", "spotify", "metadata", "xesam:title"])
    pos_str = run(["playerctl", "-p", "spotify", "position"])
    try:
        pos = float(pos_str)
    except ValueError:
        pos = 0.0

    cache_file = "/tmp/anastasya_lyrics_cache.json"
    track_key = f"{artist} - {title}"
    mode, lyrics = "none", []

    try:
        with open(cache_file, "r", encoding="utf-8") as f:
            cached = json.load(f)
            if cached.get("key") == track_key:
                mode = cached.get("mode", "none")
                lyrics = cached.get("lyrics", [])
    except Exception:
        pass

    if mode == "none" and artist and title:
        mode, lyrics = fetch_lyrics(artist, title)
        try:
            with open(cache_file, "w", encoding="utf-8") as f:
                json.dump({"key": track_key, "mode": mode, "lyrics": lyrics}, f)
        except Exception:
            pass

    active_line = ""
    if mode == "synced" and lyrics:
        for ts, text in lyrics:
            if pos >= ts:
                active_line = text
            else:
                break
    elif mode == "plain" and lyrics:
        active_line = lyrics[0]

    print(json.dumps({
        "status": status,
        "title": title,
        "artist": artist,
        "lyric": active_line or "❄"
    }))

if __name__ == "__main__":
    main()
