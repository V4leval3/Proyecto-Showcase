Place the following images in this folder (`frontend/public/images/`) with exact filenames:

- `yape.png`          → Yape QR/logo for donation method
- `alphakids.png`     → AlphaKids project image
- `campus-3d.png`     → Campus Virtual 3D: Tecsup XR project image
- `parkingtec.png`    → ParkingTec project image
- `airguarnet.png`    → AirGuardNet project image
- `tecsup.png`        → Project/site logo (tecsup)
- `placeholder.png`   → Fallback image used when no project-specific image exists

Preferred pattern (recommended):

- `proyecto-<id>.png` → Use this for explicit per-project images, e.g. `proyecto-1.png`, `proyecto-15.png`.

Notes:
- The UI will now first try `/images/proyecto-<id>.png`. If it doesn't exist it falls back to the name-based images listed above, and finally to `placeholder.png`.
- Filenames must match exactly (case-sensitive on some systems). Use PNG or JPG, aspect ratio 2:1 (e.g. 800x400).

Tips:
- Use PNG (or JPG) files, 800x400 or similar aspect ratio for good display.
- After adding images, rebuild the frontend Docker image so they are copied into the production image.

How to build locally (PowerShell):

```powershell
cd c:\Users\Valeria\Desktop\Integrador
# Ensure .env contains VITE_STRIPE_PUBLIC_KEY and STRIPE_SECRET_KEY for local dev
docker-compose up -d --build frontend
```

If you prefer to serve images from Django or another static server, let me know and I'll adapt the components to use that path instead.
