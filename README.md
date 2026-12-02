# Event Gallery
QR-based event photo gallery. Guests scan a QR code, look into their camera, and download only the photos they are in.

## Setup
1. Supabase (free): New project > SQL Editor > run `schema.sql` (already run? skip). Authentication > Users > Add user (tick Auto Confirm).
2. Put your Project URL and anon key in `config.js`. Put the service_role key in `watcher.py` (never upload that file).
3. GitHub Pages: upload `config.js, style.css, index.html, admin.html, guest.html`, then Settings > Pages > main branch.
4. Open `admin.html`, sign in, create an event, keep that tab open (it reads faces in new photos).
5. Set `EVENT_SLUG` and `WATCH_DIR` in `watcher.py`, then: `pip install watchdog pillow requests` and `python watcher.py`.
6. Download the QR from admin > Guest QR code.

Match strictness: `0.58` in `guest.html` (lower = stricter).
