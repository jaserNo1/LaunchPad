# LaunchPad Docker Setup

Dieses Docker-Setup ermöglicht es, das LaunchPad Projekt (Next.js + Strapi) unabhängig von den Entwicklungsservern zu betreiben.

## Voraussetzungen
- Docker und Docker Compose installiert
- Node.js 20 (wird im Container verwendet)

## Verwendung

### Services starten
```bash
./docker.sh start
# oder
docker-compose up -d
```

### Services stoppen
```bash
./docker.sh stop
# oder
docker-compose down
```

### Logs anzeigen
```bash
./docker.sh logs
# oder
docker-compose logs -f
```

### Services neu bauen
```bash
./docker.sh build
# oder
docker-compose build
```

## Zugriff
- **Next.js Frontend**: http://localhost:3001
- **Strapi Backend**: http://localhost:1338

## Port-Mapping
Die Docker-Container verwenden andere Ports als die Standard-Ports, um Konflikte mit lokalen Entwicklungsservern zu vermeiden:
- Strapi: Container-Port 1337 → Host-Port 1338
- Next.js: Container-Port 3000 → Host-Port 3001

## Docker Netzwerk
Das Setup verwendet intern ein eigenes Docker-Netzwerk:
- **Netzwerk**: 172.20.0.0/16
- **Strapi**: 172.20.0.10 (intern)
- **Next.js**: 172.20.0.11 (intern)
- **Strapi Backend**: http://172.20.0.10:1337

## Docker Netzwerk
Das Setup verwendet ein eigenes Docker-Netzwerk mit festen IP-Adressen:
- **Netzwerk**: 172.20.0.0/16
- **Strapi**: 172.20.0.10
- **Next.js**: 172.20.0.11

Durch die Verwendung von Docker-IPs (172.20.0.x) statt localhost ist sofort erkennbar, dass man auf die Docker-Umgebung zugreift.

## Umgebungsvariablen
Stelle sicher, dass folgende Dateien vorhanden sind:
- `strapi/.env` - Strapi Umgebungsvariablen
- `next/.env.local` - Next.js Umgebungsvariablen

## Volumes
Die Docker-Konfiguration verwendet Volumes für:
- Strapi Datenbank (SQLite)
- Strapi Uploads
- Hot-Reload für Entwicklung