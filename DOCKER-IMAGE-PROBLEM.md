# Docker Setup - Aktueller Stand und Problem

## Projektstand

### Strapi (Backend)
- ✅ Läuft erfolgreich im Docker Container
- ✅ SQLite Datenbank als Bind Mount: `./strapi/.tmp:/opt/app/.tmp`
- ✅ Uploads als Bind Mount: `./strapi/public/uploads:/opt/app/public/uploads`
- ✅ Datenbank ist befüllt und funktioniert
- ✅ Erreichbar auf `http://localhost:1338` (Host) und `http://strapi:1337` (Docker-Netzwerk)
- ✅ Konfiguriert mit `PUBLIC_URL=http://localhost:1338` (für Browser-URLs)

### Next.js (Frontend)
- ✅ Läuft im Docker Container
- ✅ Erreichbar auf `http://localhost:3001`
- ✅ Kann Strapi-API über Docker-Netzwerk erreichen (`http://strapi:1337`)
- ✅ Seiten laden erfolgreich
- ❌ **Bilder werden nicht geladen**

### Docker-Netzwerk
- Bridge-Netzwerk `launchpad` (172.20.0.0/16)
- Strapi: 172.20.0.10
- Next.js: 172.20.0.11

## Das Problem

**Bilder werden nicht geladen**, weil:

1. **Strapi gibt Image-URLs aus:** `http://localhost:1338/uploads/image.jpg`
   - Diese URLs funktionieren im Browser ✅
   
2. **Next.js Server-Side Rendering versucht Bilder zu laden:**
   - Next.js läuft im Container
   - `localhost:1338` zeigt im Container auf sich selbst, nicht auf Strapi ❌
   - Next.js kann die Bilder nicht laden

3. **Aktueller Workaround:**
   - Next.js-Code ist als Volume gemountet: `./next:/opt/app`
   - Ermöglicht Live-Entwicklung, aber nicht gewünscht für Demo-Projekt

## Anforderungen

1. **Frontend-Code soll ins Image** (kein Volume-Mount)
   - Es ist ein Demo-Projekt, Code ändert sich nicht
   - Sauberes, selbstständiges Image

2. **Bilder müssen laden**
   - Browser muss Bilder von `http://localhost:1338` laden können
   - Next.js im Container muss Bilder von Strapi laden können

3. **Infrastruktur-Lösung bevorzugt**
   - Keine Code-Änderungen am Frontend
   - Lösung auf Docker/Netzwerk-Ebene

## Mögliche Lösungsansätze (zur Diskussion)

### Option A: Nginx Reverse Proxy
- Nginx vor Strapi und Next.js
- Beide Services unter einer Domain
- Nginx routet `/api` → Strapi, `/uploads` → Strapi, Rest → Next.js

### Option B: Production Build mit angepassten URLs
- Next.js als Production Build
- Build-Zeit Environment-Variablen für interne Docker-URLs
- Image Optimization deaktivieren oder anpassen

### Option C: Strapi URL-Konfiguration
- Strapi gibt relative URLs aus (`/uploads/...` statt `http://localhost:1338/uploads/...`)
- Next.js ergänzt die richtige Base-URL je nach Kontext

### Option D: Host-Netzwerk oder Port-Mapping
- Komplexere Netzwerk-Konfiguration
- `localhost:1338` im Container auf Host-Strapi mappen

## Nächste Schritte

1. Lösungsansatz diskutieren und auswählen
2. Implementierung auf Infrastruktur-Ebene
3. Next.js Volume-Mount entfernen
4. Production-ready Docker Setup erstellen
