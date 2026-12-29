> 📖 Consulta [BIBLIA.md](BIBLIA.md): el documento completo del proyecto, explicado paso a paso para principiantes.
# 🏠 Domótica con Home Assistant — tu casa en un solo panel

Home Assistant en **Docker** sobre tu PC Windows: un panel único desde el móvil, la tablet o el PC para ver y controlar las luces y los enchufes de casa (Google Home y Smart Life/Tuya), tanto con Internet como en modo local.

> Pensado para una persona principiante: todo se arranca y se para con dos scripts `.bat`, sin conocimientos técnicos previos.

## Qué hace

- **Panel único**: Google Home y Smart Life/Tuya integrados en una sola interfaz (spec 007), sin cambiar entre aplicaciones.
- **Configuración guiada**: un asistente paso a paso con inventario de dispositivos que indica cuál se controla en local directo y cuál pasa por la nube del fabricante.
- **Sin Internet**: los dispositivos con control local directo siguen funcionando en la red local, y el botón «Apagar todo lo local» apaga todos de una vez usando solo la red local.
- **Acceso desde fuera de casa**: Tailscale (VPN privada) + Tailscale Funnel (URL HTTPS pública hacia el puerto 8123).

## Cómo arrancarlo

Requisitos previos en el PC (Windows): **Docker Desktop** y **Tailscale** instalados.

1. Doble clic en `iniciar-todo.bat` (pedirá permisos de administrador): arranca Docker Desktop si hace falta, levanta Home Assistant (`docker compose up -d`), conecta Tailscale y activa el Funnel HTTPS.
2. El panel responde en `http://localhost:8123`. Desde fuera de casa se usa la URL pública de tu cuenta de Tailscale (ver `iniciar-todo.bat`).
3. Para parar todo: `parar-todo.bat` (desactiva el Funnel, baja el contenedor **sin borrar datos** y desconecta Tailscale).

Nota: Docker Desktop **no se autoarranca** con Windows por decisión del proyecto; el script lo levanta solo cuando tú lo ejecutas.

## Estructura del proyecto

| Carpeta / archivo | Qué es |
|---|---|
| `ha_config/` | Configuración real de Home Assistant (ignorada por git: contiene tus claves y service accounts) |
| `docker-compose.yml` | El contenedor de Home Assistant (imagen estable, puerto 8123, zona horaria de Madrid) |
| `iniciar-todo.bat` / `parar-todo.bat` | Arrancar y parar todo en un clic |
| `specs/007-home-assistant-domotico/` | La spec activa del proyecto («la spec manda») |
| `docs/constitution.md` | Principios de trabajo del proyecto |
| `MEMORY.md` | Memoria entre sesiones del proyecto |
| `tests/` | Pruebas del proyecto |
| `.agents/`, `.opencode/`, `scripts/` | Harness de trabajo con IA: agentes, skills, flujo SDD y scripts de comprobación |

## Secretos

Ninguna clave vive en el repo: `ha_config/` y `.env.local` están ignorados por git. Para añadir claves nuevas, usa `.env.example` como plantilla y guárdalas solo en `.env.local` o en variables de entorno.

## Cómo se trabaja con IA en este proyecto

Ver [AGENTS.md](AGENTS.md) y [CLAUDE.md](CLAUDE.md): flujo SDD (spec → plan → tasks → tests primero), agentes `coordinator` / `planner` / `implementer` / `reviewer` en OpenCode, y memoria entre sesiones en [MEMORY.md](MEMORY.md). El historial de trabajo y decisiones está en `CHANGELOG.md` y `specs/`.
