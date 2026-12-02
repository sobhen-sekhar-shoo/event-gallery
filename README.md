# Event Photo Share
1. **Supabase** (supabase.com, free): New project > SQL Editor > run `schema.sql`.
   Authentication > Users > Add user (your admin email + password, tick auto-confirm).
2. Project Settings > API: copy URL and anon key into `config.js`; copy the service_role key into `watcher.py` (never commit that one).
3. **GitHub Pages**: push `config.js, style.css, index.html, admin.html, guest.html` to a repo (not `watcher.py`), Settings > Pages > deploy from main branch.
4. Open `https://<user>.github.io/<repo>/admin.html`, sign in, create the event, keep this tab open (it indexes faces).
5. Put the event slug into `watcher.py`, set `WATCH_DIR`, run `pip install watchdog pillow requests` then `python watcher.py`.
6. Download the QR from admin and print or show it. Guests scan, take a selfie, and get their photos.
Test tonight with 20 photos. Match strictness: change `0.5` in guest.html (lower = stricter).
