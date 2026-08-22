# Changelog

User-facing release notes for the NullSpot Homebrew cask.

## 0.2.2 - 2026-08-22

- Fixed the `+` button on album and playlist rows in search doing nothing — it now adds all of the album's or playlist's tracks to your queue

## 0.2.1 - 2026-08-22

- Fixed playback never starting — the player failed to register as a Spotify Connect device, so every play command was rejected and the app got stuck in a reconnect loop
- Note: you'll see one extra Spotify permission prompt in your browser the first time you launch this version

## 0.2 - 2026-06-12

- Install via Homebrew: `brew install --cask michaelh03/nullspot/nullspot`
- New volume slider in the player
- Revamped search — filter by Songs, Artists, Albums, Playlists & Podcasts
- Podcasts now remember where you left off ("Continue listening")
- Manage your queue: remove tracks with Delete/Backspace, and it's restored when you reopen the app
- Much lower CPU usage during playback
