# Instrucciones para agentes de IA (OpenCode, Antigravity, …) — Domótica con Home Assistant

> Mismo contenido que CLAUDE.md: cada herramienta lee su archivo
> (Claude Code lee CLAUDE.md; OpenCode y otros agentes leen este).
> Si cambias una regla, cámbiala en los dos archivos.

## De qué va este proyecto

- Qué es: Home Assistant en Docker (PC Windows) para domótica doméstica:
  panel único con Google Home y Smart Life/Tuya, accesible en red local
  y desde Internet (Tailscale + Funnel).
- Para quién es: una persona principiante en Windows; la interfaz y los
  textos van en español sencillo, sin errores técnicos que paralicen.
- Tecnologías: Home Assistant (contenedor Docker vía `docker-compose.yml`),
  Tailscale + Funnel para acceso remoto, YAML de HA (automations, scenes,
  scripts, dashboards) y PowerShell/Batch para los scripts de arranque.

## Cómo trabajo yo (reglas)

- Responde siempre en **español**, sencillo y paso a paso: soy
  principiante y quiero entender el porqué de cada cosa.
- **Explícame antes de hacer:** si hay que crear o cambiar
  archivos, primero presenta los pasos y espera mi confirmación
  («sí, hazlo»). Para leer y explicar, no hace falta permiso.
- **Secretos:** ninguna clave en el código ni en archivos del
  repo. Las claves viven en `.env.local` (fuera de git), en el
  gestor de secretos de la nube o dentro de `ha_config/`
  (también ignorado por git). Tampoco las pegues en el chat.
- **Git:** mensajes de commit limpios y cortos, **sin** trailers
  de atribución (nada de `Co-Authored-By`): el historial va solo
  a mi nombre.
- Si una guía o un vídeo menciona **Antigravity**, adapta el paso
  a mi setup (VS Code + Claude Code) en vez de pedirme cambiar
  de editor.

## Antes de trabajar en este proyecto

- Lee `docs/constitution.md` (principios de este proyecto:
  manda sobre el resto), la spec activa en `specs/NNN-*/`
  si existe, y `MEMORY.md` (ver sección Memoria).
- Si hay una spec activa, no implementes nada que no esté
  en ella («la spec manda»). Si falta una decisión, para
  y pregunta.

## Memoria

- Al empezar, lee `MEMORY.md` para conocer el estado del
  proyecto y las decisiones tomadas.
- Al terminar una tarea, actualízalo: estado actual,
  decisiones importantes (con su porqué) y errores a evitar.
- Mantenlo breve (máximo ~50 líneas): resume o elimina lo
  que ya no aporte.
- Si algo se convierte en una regla permanente, propón
  moverlo a `AGENTS.md`/`CLAUDE.md` (los dos, igual) en
  lugar de dejarlo solo en la memoria.
- No guardes nunca datos sensibles (claves, tokens, datos
  personales).

## SDD y harness (rutas de este proyecto)

- Flujo SDD: `/sdd-spec` → `/sdd-clarify` → `/sdd-plan` →
  `/sdd-tasks` → `/sdd-implement` → `/sdd-validate` →
  `/sdd-status` (skill `sdd` en `.agents/skills/sdd`).
  Una tarea cada vez: tests primero y en rojo, luego
  código, tests en verde, marcar la tarea y parar.
  `/feature` es para ideas pequeñas, en modo plan.
- Agentes en `.opencode/agents/`: `coordinator` (primary;
  con él hablas) delega en los subagentes `planner`,
  `implementer` y `reviewer`. Pásales el contexto completo
  en cada llamada: no ven esta conversación.
- Skills en `.agents/skills/`: cárgalas cuando la tarea
  encaje con su `description` (p. ej. `sdd` para el flujo
  y `local-dates` para fechas en hora local).
- MCPs en `opencode.json`: `google-cloud` y
  `chrome-devtools` en local; remotos `context7`,
  `github`, `figma` y `supabase` declarados. GitHub usa
  token por variable de entorno (`{env:...}`); Figma y
  Supabase se conectan la primera vez con `/mcps` si piden
  OAuth. Sin claves API en el archivo: siempre variables
  de entorno.

## Límites y verificación

- ✅ Siempre: leer la constitution, la spec activa y
  `MEMORY.md`; textos e interfaz en español (código en
  inglés); actualizar `MEMORY.md` al terminar cada tarea.
- ⚠️ Pregunta antes: crear archivos nuevos, cambiar el
  formato de los datos guardados o tocar secretos.
- 🚫 Nunca: claves en archivos del repo ni en el chat;
  implementar fuera de la spec activa.
- Antes de dar una tarea por terminada: los tests del
  proyecto en verde y la configuración de Home Assistant
  validada (ver «Comandos útiles»). Si hay interfaz web,
  verifícala además en un navegador real (MCP
  `chrome-devtools`): funcionalidad, consola sin errores
  y vista móvil.

## Comandos útiles

- Arrancar todo (admin): `.\iniciar-todo.bat` — Docker Desktop +
  Home Assistant + Tailscale + Funnel.
- Parar todo (admin): `.\parar-todo.bat` — no borra datos ni
  apaga dispositivos domóticos.
- Validar la configuración de HA tras tocar YAML:
  `docker exec homeassistant hass --script check_config -c /config`
  (nunca solo `yaml.safe_load`: un YAML válido puede dejar
  una automatización deshabilitada).
- Mirar el entorno: `.\scripts\comprobar-entorno.ps1`
- Pruebas del proyecto: `tests/` (PowerShell) y validación
  de config con el comando de arriba.

## Notas del proyecto

- Spec activa: `specs/007-home-assistant-domotico/` (aprobada).
  V1 = panel único Google Home + Smart Life/Tuya; SmartThings
  pendiente (requiere plan de pago no disponible en España).
- Docker Desktop sin autocargue con Windows (decisión del
  usuario); ningún apagado automático al arrancar HA: el
  apagado masivo solo es manual («Apagar todo lo local»).
- Acceso remoto: Tailscale por defecto; Funnel HTTPS
  (`--bg` en el puerto público) adicional al túnel privado.
- El panel se valida en la UI de HA (proxy inverso en
  *Ajustes → Sistema → Red → Servidor HTTP*), no con el
  bloque `http:` de `configuration.yaml` (migrado/ignorado).
- T6 (horario de rutinas de enchufes) en pausa: ver `MEMORY.md`.
