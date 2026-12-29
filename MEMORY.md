# MEMORY.md — Domótica con Home Assistant

Memoria del proyecto entre sesiones. Máxima ~50 líneas: resume o elimina lo que ya no aporte. Lee este archivo al iniciar y al terminar cada tarea; la memoria entre sesiones NO existe si no se escribe.

## Estado actual

Spec 007 aprobada (con RF-8): v1 = panel único con Google Home + Smart Life/Tuya; SmartThings queda pendiente para fase posterior. Control local directo donde el dispositivo lo permita; dispositivos solo‑nube se mantienen con aviso visible y no se excluyen; inventario local vs. nube obligatorio en el asistente inicial (RF‑5); botón manual "Apagar todo lo local" disponible en local sin Internet (RF‑8); Docker Desktop NO se autoarranca (el usuario lo inicia a distancia); el contenedor de HA se levanta solo dentro de Docker y se documenta cómo arrancar/parar todo y el comportamiento ante cortes de luz (criterio 11). **T1–T5, T7 y T8 completadas y verificadas; T6 en pausa**. 400 resuelto configurando en la IU *Ajustes → Sistema → Red → Servidor HTTP → Proxy inverso* (`Confiar en X-Forwarded-For` + `Proxies de confianza: 172.18.0.1/32`); las 4 URLs devuelven 200 OK; Funnel `--bg` activo en `https://pc.tail5d1127.ts.net`; Google Home (Opción A) + Smart Life/Tuya integrados; Docker Desktop sin autocargue y sin apagado automático al arrancar HA. T7: panel YAML «Inicio guiado» con pasos, modo local/Internet, inventario de 5 dispositivos activos (3 luces + 2 enchufes, todos «Nube») e interruptor `input_boolean.asistente_completado` («He completado el asistente») que oculta/muestra tarjetas avanzadas del panel; aviso de que hoy no hay dispositivos con control local directo (sin `localtuya`/MQTT). T8: botón manual "Apagar todo lo local" (`input_button.apagar_todo_lo_local`) en los paneles "Inicio guiado" y "Panel principal", automatización manual validada con `hass --script check_config` (sin apagado automático al arrancar HA, sin tocar dispositivos de nube) y aviso visible "☁️ Nube" para los 5 dispositivos activos; al pulsarlo hoy avisa que no hay dispositivos con control local directo y no apaga nada. Scripts `.bat` manuales `iniciar-todo.bat` / `parar-todo.bat` creados (arrancar/parar todo, documentados en notas-instalacion.md sección 10); no autocargan con Windows, no apagan dispositivos ni cortan Internet. **Biblia**: `BIBLIA.md` creado (spec 008) con los 12 capítulos, sin secretos y validada por @reviewer (VALIDACIÓN APROBADA); `README.md` y `LEEME-PRIMERO.txt` solo reciben una línea de enlace (RF-10).

## Decisiones (y por qué)

- Plataforma: Home Assistant oficial (home-assistant.io); método Docker Container elegido por el usuario (la doc recomienda HA OS en VM, pero el usuario prefiere Docker porque cree tenerlo instalado).
- Panel único que une Google Home, Smart Life/Tuya y SmartThings (v1 = Google Home + Smart Life/Tuya; SmartThings pendiente por plan API de pago no disponible en España y, al conectar en el futuro, **elegir solo la casa del usuario y excluir la de su madre**).
- Configuración guiada paso a paso con inicio de sesión si hace falta (el método automático está descartado para no confundir al principiante).
- Control local directo prioritario; dispositivos solo‑nube se mantienen con aviso visible, sin excluirlos del panel.
- Inventario local vs. nube obligatorio como paso del asistente inicial (RF‑5).
- Acceso remoto: Tailscale por defecto (VPN privada, sin cuota); Nabu Casa como alternativa.
- Dispositivos: PC Windows, móvil Android, tablet Huawei (iOS quitado). Alcance v1: luces + enchufes; climatización y persianas fuera de alcance.
- Google Home: Opción A elegida por el usuario (integración Google Cloud / cuenta de servicio YAML, sin cuota); se descarta Home Assistant Link de pago y dejar Google Home para después.
- Tailscale Funnel: URL HTTPS pública (puerto 443 → localhost:8123) adicional al túnel privado (RF‑4); requiere PowerShell como Administrador y aprobación web en la consola de Tailscale; se desactiva con `tailscale funnel --https=443 off`.
- Decisión documentada: **ningún apagado automático al arrancar Home Assistant**; el apagado masivo solo ocurre cuando la persona pulsa manualmente "Apagar todo lo local" (seguridad, evita apagar todas las luces tras un corte nocturno).
- Docker Desktop sin autocargue por decisión del usuario (control remoto del PC); el contenedor de HA sí se levanta solo dentro de Docker y se documenta arranque/parada paso a paso.
- La sustitución o adaptación de dispositivos solo‑nube a control local queda planeada para una fase posterior fuera del alcance v1; no se requiere comprar hardware ahora, y el inventario local vs. nube (RF‑5) sirve para identificar cuáles migrar.
- Biblia única: `BIBLIA.md` en la raíz; `README.md` y `LEEME-PRIMERO.txt` solo reciben una línea de referencia, sin reescribirlos.

## Aprendizajes y errores a evitar

- En Windows, guarda los `.md` en UTF‑8 **sin BOM**: con BOM el frontmatter `---` deja de reconocerse y los comandos `/feature` y `/sdd-*` no aparecen en OpenCode.
- Al limpiar worktrees vacíos en `C:\Users\roman\.local\share\opencode\worktree`, pueden bloquearlos procesos huérfanos de MCP (`comfyui-mcp`) con esa carpeta como directorio de trabajo; hay que cerrarlos antes de borrar y quitar filas huérfanas de la tabla `worktree` en `opencode.db` (backup previo).
- En esta versión de HA la configuración `http:` en YAML está migrada y se ignora; la configuración se gestiona desde la UI: **Ajustes → Sistema → Red → Servidor HTTP → Proxy inverso** → activar **Confiar en X-Forwarded-For** y añadir `172.18.0.1/32` en **Proxies de confianza** (no dejar el bloque `http:` en `configuration.yaml`).
- En YAML de Lovelace, un `content:` con dos puntos (`disponibles: rutinas...`) sin comillas ni bloque `|` produce `mapping values are not allowed here`; usar siempre `content: |` para textos en español con `:` o comillas, y validar con `yaml.safe_load` antes de reiniciar HA.
- La entidad `switch.salon_estufa_3_enchufe` es huérfana (deleted_entities/deleted_devices): no es un enchufe físico activo; solo quedan el ordenador y la estufa 2/brasero.
- En automatizaciones YAML de HA 2026, `choose` usa `sequence:` y el bucle es `repeat:` con `for_each:`/`sequence:` (NO `- action: repeat` con `method:`/`loop:`); valida siempre con `docker exec homeassistant hass --script check_config -c /config`, no solo `yaml.safe_load`, porque un YAML válido puede dejar la automatización deshabilitada.

## Próximos pasos

- T6: decidir horario de la rutina de encendido/apagado de enchufes (2 reales: Ordenador y Estufa 2/brasero; no programar el apagado del enchufe del PC si se controla a distancia) y retomar la tarea cuando el usuario lo pida; entidad huérfana `switch.salon_estufa_3_enchufe` ignorada por decisión del usuario.
- Prueba real sin Internet de RF‑8 pendiente de coordinar si en el futuro se añaden dispositivos con control local directo (hoy no los hay y no se corta el Internet del PC mientras el usuario lo controla a distancia); validación final RF‑1 a RF‑8 por @reviewer y, si el usuario lo pide, `/feature` para los dos scripts .bat manuales de iniciar/parar todo.
- Los scripts `.bat` `iniciar-todo.bat` / `parar-todo.bat` ya existen en la raíz y están documentados (notas-instalacion.md sección 10); si hay que cambiar algo, se vuelve a hacer en modo /feature sin spec.