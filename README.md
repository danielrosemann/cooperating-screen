# Cooperating Screen

Share a screen and work on it together across devices: a Flutter app, WebRTC peer-to-peer video, and a small Node.js signaling server. Not a Teams/Zoom clone — the idea is real co-working: multi-user control, app-level sharing instead of the whole desktop, one shared workspace.

**What you need:** Flutter SDK 3.0+ and Node.js 18+ (Docker optional).

**Run it (one command for the backend):**

```bash
git clone https://github.com/danielrosemann/cooperating-screen.git && cd cooperating-screen && docker compose up --build
# signaling: ws://localhost:3000 · web UI: http://localhost:8080
```

Then start the app: `cd cosc && flutter pub get && flutter run`.

**What actually runs today:** device registration and pairing, WebRTC offer/answer with ICE candidate relay, health and stats endpoints on the signaling server, a light web client for rooms, and Supabase-compatible backend points. The project is currently on ice — focus is kranwerk and Daniel's apprenticeship — so treat it as a working concept, not an active product.

## Start here (beginners)

1. Start the signaling server: `cd signaling_server && npm install && npm run dev` (default `ws://localhost:3000`).
2. Copy the config template: `cp signaling_server/.env.example signaling_server/.env` and fill in your Supabase values.
3. Start the Flutter app and pair two devices.

## Configuration

Signaling server environment: `PORT` (default `3000`), `NODE_ENV`, `LOG_LEVEL`, `SUPABASE_URL`, `SUPABASE_KEY`. Flutter config lives in `cosc/lib/main.dart`; replace it with secure runtime config for production.

## Build

```bash
cd cosc && flutter build apk   # or: flutter build ios
cd signaling_server && npm install && npm start   # production signaling
```

## Troubleshooting

- **WebSocket problems:** is port 3000 free, URL correct, firewall open?
- **Flutter dependencies:** `flutter clean && flutter pub get`.
- **Server does not start:** check `.env`, run `npm install` again, read the logs from `npm run dev`.

## History

The idea came from a summer holiday on the island of Nordee with Daniel's sister: she wanted to be marketing head, Daniel dev/infra. Years later, when OpenAI Codex became good and free, Daniel fed the idea in and made a repo from the result (first commit 2026-01-15, three files, +6,074 lines). It was briefly called "LinkScreen" and renamed back because that sounded AI-generated.

## Licence

MIT since 2026-10-24, see [LICENSE](LICENSE). Older states remain GPLv3.

## Resources

- [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md)
- [Code of conduct](CODE_OF_CONDUCT.md) · [Changelog](CHANGELOG.md)
- [Cheat sheet](cheat-sheet.md)
