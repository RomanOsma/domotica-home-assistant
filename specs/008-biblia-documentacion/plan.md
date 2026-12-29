# Plan 008 — Biblia de documentación del proyecto

## Objetivo

Crear `BIBLIA.md` en la raíz del proyecto como documento único y completo que reúna toda la documentación real del proyecto (qué tiene, qué puede hacer hoy, cómo se usa y qué no hace), en español sencillo para una persona novata. Además, añadir solo una línea de referencia a `BIBLIA.md` al principio de `README.md` y `LEEME-PRIMERO.txt`.

## Alcance

- **Dentro de alcance**: redactar `BIBLIA.md` (nuevo) y añadir 1 línea en `README.md` y 1 línea en `LEEME-PRIMERO.txt` (RF-1 a RF-10).
- **Fuera de alcance** (spec 008): tocar código, YAML de Home Assistant, scripts `.bat`, `docker-compose.yml`, `ha_config/*`, tests, ni ninguna otra configuración; integrar SmartThings; resolver T6; preparar fase de control local; publicar fuera del repo; reescribir README/LEEME más allá de la línea 1.

## Fuentes autorizadas (trazabilidad)

Solo se puede afirmar lo respaldado por: `docs/constitution.md`; `specs/007-home-assistant-domotico/spec.md`, `notas-instalacion.md`, `guia-integraciones.md`; `README.md`, `LEEME-PRIMERO.txt`, `AGENTS.md`/`CLAUDE.md`, `CHANGELOG.md`; `MEMORY.md` (manda si hay discrepancia); `docker-compose.yml`, `iniciar-todo.bat`, `parar-todo.bat`, `scripts/`, `tests/`, `.env.example` y la **lista de nombres** de `ha_config/` (jamás el contenido de `ha_config/SERVICE_ACCOUNT.json`, `ha_config/secrets.yaml` ni `.env.local`).

Valores de red trazables (marcarlos como «ejemplo de hoy»): `192.168.1.18` (notas-instalacion.md), `100.98.221.17` (notas-instalacion.md, guia-integraciones.md), `https://pc.tail5d1127.ts.net` (MEMORY.md, iniciar-todo.bat, notas-instalacion.md).

## Archivos a crear/modificar

| Archivo | Acción | Nota |
|---|---|---|
| `BIBLIA.md` (raíz) | Crear | Documento único. UTF-8 sin BOM. |
| `README.md` | Modificar (solo línea 1) | Insertar 1 línea nueva al principio; contenido actual intacto desde la línea 2. UTF-8 sin BOM. |
| `LEEME-PRIMERO.txt` | Modificar (solo línea 1) | Insertar 1 línea nueva al principio; contenido actual intacto desde la línea 2. UTF-8 sin BOM. |

## Archivos que NO se tocan

- `docker-compose.yml`, `iniciar-todo.bat`, `parar-todo.bat`, `scripts/*`, `tests/*`, `.env.example`, `.gitignore`.
- `ha_config/*` (incluidos `SERVICE_ACCOUNT.json` y `secrets.yaml`), `.env.local`.
- `AGENTS.md`, `CLAUDE.md`, `CHANGELOG.md`, `docs/constitution.md`, `MEMORY.md`, `specs/007-*`.
- Cualquier otro archivo no listado en «Archivos a crear/modificar».

## Estructura propuesta de `BIBLIA.md` (RF-1, RF-2)

Orden fijo, con índice interno al principio que enlaza a los 12 capítulos:

1. **Qué es y para qué sirve** — (RF-3.1) Qué es Home Assistant en este proyecto y para qué sirve; público novato; fuentes: README, spec 007, constitution. Trazabilidad: spec 007 contexto, README.
2. **Qué puede hacer hoy** — (RF-3.2, RF-7) Capacidades reales según `MEMORY.md`: panel único Google Home + Smart Life/Tuya, asistente guiado con inventario local vs. nube, botón manual «Apagar todo lo local», acceso remoto por Tailscale y Funnel. Precisa: 5 dispositivos activos (3 luces + 2 enchufes), todos «Nube», sin control local directo; T6 EN PAUSA (no disponible hoy). Trazabilidad: MEMORY.md, spec 007 RF-1/2/4/5/8.
3. **Qué NO hace por ahora** — (RF-3.3, RF-8) Fuera de alcance v1: SmartThings, climatización y persianas, Alexa/Siri, automatizaciones complejas, historiales de consumo, apagado automático al arrancar. Distingue T6 como EN PAUSA (no fuera de alcance). Repite: dispositivos solo-nube necesitan Internet; hoy no hay control local directo operativo; botón «Apagar todo lo local» avisa y no apaga nada hoy. Trazabilidad: spec 007 fuera de alcance + MEMORY.md.
4. **Arrancar y parar** — (RF-3.4) Qué hace `iniciar-todo.bat` y `parar-todo.bat` paso a paso; requisitos previos (Docker Desktop y Tailscale instalados, permisos de administrador); qué NO hacen (no apagan dispositivos, no borran datos, no autocargan con Windows). Menciona `docker-compose.yml` como definición del contenedor que se levanta/para. Docker Desktop no se autoarranca (decisión del usuario). Trazabilidad: iniciar-todo.bat, parar-todo.bat, docker-compose.yml, MEMORY.md, notas-instalacion.md.
5. **Acceder al panel** — (RF-3.5, RF-6) Cómo abrir desde el PC, desde otro dispositivo en la misma Wi-Fi y desde fuera de casa. Método para obtener cada dirección (`ipconfig`, `tailscale status`) y valores reales actuales como «ejemplo de hoy»: `192.168.1.18`, `100.98.221.17`, `https://pc.tail5d1127.ts.net`, con advertencia de que pueden cambiar y sin secretos. Trazabilidad: notas-instalacion.md, guia-integraciones.md, MEMORY.md, iniciar-todo.bat.
6. **El asistente de inicio guiado** — (RF-3.6) Pasos del asistente y qué se marca al completarlo (`input_boolean.asistente_completado` / «He completado el asistente»), qué muestra/oculta. Trazabilidad: spec 007 RF-5/T7, MEMORY.md.
7. **La configuración de casa** — (RF-3.7) Qué contiene `ha_config/` (nombres de archivos y qué es cada parte; sin contenido de secretos), integraciones activas y dispositivos actuales según `MEMORY.md`. Menciona `docker-compose.yml`. Trazabilidad: lista de nombres ha_config/, docker-compose.yml, MEMORY.md, guia-integraciones.md.
8. **Modo local y sin Internet** — (RF-3.8) Qué funciona sin Internet y cómo se usa el botón manual «Apagar todo lo local»: hoy los 5 dispositivos activos son solo-nube y no hay ninguno con control local directo, por lo que el botón existe pero al pulsarlo avisa de esa situación y no apaga ningún dispositivo. Sin apagado automático al arrancar. Trazabilidad: MEMORY.md, spec 007 RF-7/RF-8, notas-instalacion.md.
9. **Seguridad y secretos** — (RF-3.9, RF-5) Dónde viven las claves y regla de oro de no compartirlas. Menciona `.env.example` como plantilla sin secretos. Nombra que `ha_config/secrets.yaml`, `ha_config/SERVICE_ACCOUNT.json` y `.env.local` existen y están ignorados por git; nunca su contenido. Trazabilidad: constitution, AGENTS, .gitignore, .env.example.
10. **Mantenimiento y problemas comunes** — (RF-3.10) Validar config tras tocar YAML (`docker exec homeassistant hass --script check_config -c /config`); comprobar entorno (`scripts/comprobar-entorno.ps1`); dónde están las pruebas (`tests/`). Fallos frecuentes útiles: Docker Desktop no autoarranca; tras reinicio ejecutar `iniciar-todo.bat`; `parar-todo.bat` no apaga dispositivos ni borra datos; validar YAML con `hass --script check_config` (un YAML válido puede deshabilitar automatización); error 400/proxy inverso; aviso «Login attempt failed» por sesión caducada. Aprendizajes internos solo si ayudan a mantener, sin jerga. Trazabilidad: MEMORY.md, notas-instalacion.md, guia-integraciones.md, AGENTS.
11. **Glosario** — (RF-3.11, RF-4) Cada término técnico usado en la biblia explicado en una frase (Docker, contenedor, túnel, YAML, panel, nube, control local directo, Funnel, Tailscale, integración, automatización, dashboard, spec/SDD, etc.).
12. **Cómo se trabaja con IA** — (RF-3.12, RF-9) Resumen: flujo SDD (spec → plan → tareas → implementación → validación) con parada de aprobación; agentes `coordinator`/`planner`/`implementer`/`reviewer`; memoria entre sesiones (`MEMORY.md`); regla de secretos en el trabajo con IA. Menciona `CHANGELOG.md`, `AGENTS.md` y `CLAUDE.md` como referencias, sin reproducirlos ni detallar el harness. Trazabilidad: AGENTS.md, constitution.

Notas de redacción (transversales): español sencillo, pasos numerados, párrafos cortos; definir términos en glosario (RF-4); sin secretos (RF-5); `MEMORY.md` manda ante discrepancias (RF-6); marcar «ejemplo de hoy» en valores de red; incluir regla de actualización alineada con `MEMORY.md` (RNF-2); indicar que se lee sin Internet ni otros archivos (RNF-4).

## Decisiones y alternativas

1. **Un solo archivo `BIBLIA.md` en la raíz** (constitución: simplicidad primero). *Alternativa descartada*: wiki/múltiples archivos o generador de docs; añade complejidad y dependencias, y la spec exige un único Markdown.
2. **Dividir la redacción en 3 bloques de capítulos (T1-T3) dentro de un mismo archivo**. *Alternativa descartada*: una sola tarea gigante (más difícil de verificar) o una tarea por capítulo (fragmentación excesiva, >10 tareas).
3. **Añadir solo la línea 1 en README/LEEME** (RF-10). *Alternativa descartada*: reescribir esos archivos; la spec lo prohíbe y aumentaría riesgo de romper contenido útil.
4. **Valores reales + método, marcados como «ejemplo de hoy»** (decisión del usuario). *Alternativa descartada*: solo método (menos útil para novato) o solo valores (se quedan obsoletos sin contexto).
5. **Verificación por revisión trazable + búsqueda de secretos + comandos de entorno/tests** (feature de docs). *Alternativa descartada*: añadir herramientas nuevas de lint/docs; innecesario y va contra simplicidad.

## Estrategia de verificación (tests / comprobaciones)

No hay lógica de código ni cambios de YAML/config ejecutable en esta feature (no se toca `ha_config/`, ni scripts, ni `docker-compose.yml`), por lo que:
- **`docker exec homeassistant hass --script check_config -c /config` NO aplica** en esta spec; se indica explícitamente para evitar confusión. (Constitución princ. 3 aplica cuando se toca YAML de HA; aquí no se toca.)
- **Comprobaciones obligatorias**:
  - Revisión manual contra fuentes para RF-3/RF-6/RF-7/RF-8/RF-9 (estado real, T6 en pausa, 5 dispositivos «Nube», botón avisa y no apaga, sin promesas prohibidas).
  - Búsqueda de patrones de secreto en `BIBLIA.md` (p. ej. `token`, `password`, `contraseña`, `api_key`, `private_key`, `SERVICE_ACCOUNT`, contenido tipo JSON de credenciales) y confirmación de que no se incluye contenido de `secrets.yaml` / `.env.local` / `SERVICE_ACCOUNT.json` (RF-5).
  - Confirmación de que `README.md` y `LEEME-PRIMERO.txt` tienen como línea 1 una referencia a `BIBLIA.md` con «documento completo» (o equivalente) y que el resto queda intacto desde la línea 2 (RF-10, criterio 9).
  - Confirmación de UTF-8 sin BOM en `BIBLIA.md`, `README.md`, `LEEME-PRIMERO.txt`.
- **Comandos del proyecto (puerta de regresión, deben seguir en verde)**:
  - `node --test` (tests del proyecto).
  - `.\scripts\comprobar-entorno.ps1` (comprobación de entorno).
  - Nota: si algún comando falla por causa previa no relacionada con estos cambios de documentación, se registrará el resultado y no se ocultará.

## Riesgos y mitigaciones

| Riesgo | Mitigación |
|---|---|
| Filtrar un secreto por copia accidental | No abrir/copiar contenido de `secrets.yaml`, `.env.local`, `SERVICE_ACCOUNT.json`; búsqueda de patrones antes de cerrar; revisión manual de capítulo 9. |
| Inventar datos o contradecir `MEMORY.md` | Cada afirmación trazada a fuente; `MEMORY.md` manda; revisar capítulos 2,3,8 contra MEMORY.md. |
| Dejar desactualizado el estado real (T6, dispositivos, botón) | Texto explícito: T6 EN PAUSA; 5 dispositivos, todos «Nube»; botón avisa y no apaga hoy. |
| Romper README/LEEME más allá de la línea 1 | Insertar solo línea 1; verificar diff (1 línea añadida, 0 borradas/modificadas desde línea 2). |
| UTF-8 con BOM rompe comandos/herramientas | Guardar los 3 archivos en UTF-8 sin BOM y verificarlo. |
| Discrepancia de fuentes (p. ej. cierre Docker) | Seguir `MEMORY.md` y comportamiento real del repo (caso límite de la spec). |

## Criterio de finalización del plan

Plan listo cuando cubre RF-1 a RF-10 con trazabilidad por capítulo, define archivos tocados/no tocados, verificación (incluido `hass --script check_config` NO aplica), riesgos y una descomposición en tareas pequeñas (máx. 10) con criterio de hecho. No se implementa nada en esta fase.