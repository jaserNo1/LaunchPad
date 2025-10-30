# Docker Image Problem - GELÖST ✅

## Ursprüngliches Problem

Das Hauptproblem war, dass Bilder im Next.js Frontend nicht geladen wurden, da Strapi URLs mit `http://localhost:1338` ausgab, die im Next.js Container nicht korrekt aufgelöst werden konnten.

### Symptome:
- Strapi gibt Image-URLs aus: `http://localhost:1338/uploads/image.jpg`
- Diese URLs funktionieren im Browser ✅
- Next.js im Container kann `localhost:1338` nicht auflösen ❌
- Server-Side Rendering schlägt fehl

## Implementierte Lösung

Wir haben eine reine Infrastruktur-Lösung ohne Code-Änderungen implementiert:

### 1. Nginx Reverse Proxy
- Zentraler Eintrittspunkt auf Port 3333
- Routet Anfragen an die entsprechenden Services
- URL-Rewriting für Bildpfade: `/api/uploads/*` → `/uploads/*`

### 2. Sidecar-Proxy für Next.js
- Ein nginx-Container, der das Netzwerk des Next.js Containers nutzt
- Leitet `localhost:3333` innerhalb des Containers an den nginx-Service weiter
- Ermöglicht es Next.js, Bilder über die gleiche URL wie der Browser zu laden

### 3. Docker-Netzwerk mit festen IPs
```yaml
networks:
  launchpad:
    driver: bridge
    ipam:
      config:
        - subnet: 172.20.0.0/16
```

Services:
- nginx: 172.20.0.2
- strapi: 172.20.0.10
- nextjs: 172.20.0.11

### 4. Extra Hosts Konfiguration
Next.js Container mappt `localhost` auf die nginx IP-Adresse

## Ergebnis

✅ **Alle Probleme gelöst:**
- Website lädt unter `http://localhost:3333`
- Bilder werden korrekt angezeigt
- Strapi Admin Panel erreichbar unter `http://localhost:3333/admin`
- Keine Code-Änderungen notwendig
- Production-ready Docker Setup

## Architektur-Diagramm

```
Browser
   |
   v
[nginx:3333] <------ [nextjs-proxy]
   |     |                  |
   |     |           (network_mode: 
   |     |            service:nextjs)
   |     |
   v     v
[strapi] [nextjs]
```

## Verwendete Techniken

1. **nginx Reverse Proxy**: Zentrales Routing und URL-Rewriting
2. **Docker Network Mode**: Sidecar-Container teilt sich das Netzwerk mit Next.js
3. **URL Rewriting**: Anpassung der Bildpfade ohne Code-Änderungen
4. **Extra Hosts**: Auflösung von localhost innerhalb der Container

## Lessons Learned

- Sidecar-Proxy Pattern ist sehr effektiv für Container-interne localhost-Probleme
- nginx URL-Rewriting kann viele Pfad-Probleme lösen
- Docker Network Modes bieten flexible Lösungen für Netzwerk-Herausforderungen
- Infrastruktur-Lösungen sind oft eleganter als Code-Änderungen

Diese Lösung zeigt, wie Docker-Netzwerk-Features kreativ genutzt werden können, um komplexe Routing-Probleme zu lösen.