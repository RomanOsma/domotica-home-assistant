# Tasks 008 — Biblia de documentación del proyecto

> Spec: `specs/008-biblia-documentacion/spec.md` (aprobada). Plan: `specs/008-biblia-documentacion/plan.md`.
> Regla: una tarea cada vez; no tocar código/YAML/scripts de HA; guardar archivos en UTF-8 **sin BOM**.

## T1 — Crear `BIBLIA.md` con índice y capítulos 1-4 ✅ completada

- **Objetivo**: Crear el documento único `BIBLIA.md` en la raíz con índice interno y los capítulos 1 a 4 completos.
- **Cubre**: RF-1, RF-2 (parcial), RF-3 puntos 1-4, RF-4 (parcial), RF-6, RF-7, RF-8 (parcial), RNF-1, RNF-3, RNF-4.
- **Archivos**: `BIBLIA.md` (crear). No tocar otros archivos.
- **Pasos**:
  1. Crear `BIBLIA.md` en UTF-8 sin BOM.
  2. Escribir título y un índice interno con enlaces/anclas a los 12 capítulos en el orden de RF-2.
  3. Redactar capítulo 1 «Qué es y para qué sirve» (qué es HA en este proyecto, para quién, para qué).
  4. Redactar capítulo 2 «Qué puede hacer hoy» reflejando `MEMORY.md`: panel único Google Home + Smart Life/Tuya, asistente guiado con inventario local vs. nube, botón manual «Apagar todo lo local», acceso remoto por Tailscale y Funnel. Precisar: 5 dispositivos activos (3 luces + 2 enchufes), todos «Nube», sin control local directo; T6 EN PAUSA (no disponible hoy).
  5. Redactar capítulo 3 «Qué NO hace por ahora» distinguiendo fuera de alcance v1 (SmartThings, climatización/persianas, Alexa/Siri, automatizaciones complejas, historiales de consumo, apagado automático al arrancar) de T6 EN PAUSA; indicar que dispositivos solo-nube necesitan Internet y que hoy no hay control local directo operativo (el botón avisa y no apaga nada).
  6. Redactar capítulo 4 «Arrancar y parar»: paso a paso de `iniciar-todo.bat` y `parar-todo.bat`, requisitos previos/permisos, qué NO hacen, Docker Desktop no se autoarranca; mencionar `docker-compose.yml` como definición del contenedor.
  7. Dejar marcadores claros solo si es necesario (no dejar el documento incompleto al final de T3); asegurar tono novato.
- **Verificación**: Revisión manual contra `MEMORY.md`, `README.md`, `iniciar-todo.bat`, `parar-todo.bat`, `docker-compose.yml`, spec 007. Confirmar que no hay secretos ni contenido de `secrets.yaml`/`.env.local`/`SERVICE_ACCOUNT.json`.
- **Hecho cuando**: `BIBLIA.md` existe en la raíz, en UTF-8 sin BOM, con índice a 12 capítulos y capítulos 1-4 con el contenido mínimo de RF-3 puntos 1-4, sin secretos y coherente con `MEMORY.md`.

## T2 — Redactar capítulos 5-8 (acceso, asistente, configuración, modo local) ✅ completada

- **Objetivo**: Completar los capítulos de uso diario y configuración de casa.
- **Cubre**: RF-2 (parcial), RF-3 puntos 5-8, RF-4 (parcial), RF-5, RF-6, RF-7, RF-8, RNF-1, RNF-4.
- **Archivos**: `BIBLIA.md` (modificar). No tocar otros archivos.
- **Pasos**:
  1. Capítulo 5 «Acceder al panel»: explicar acceso desde el PC, desde otro dispositivo en la misma Wi-Fi y desde fuera de casa. Incluir método (`ipconfig`, `tailscale status`) y valores reales actuales como **ejemplo de hoy** (`192.168.1.18`, `100.98.221.17`, `https://pc.tail5d1127.ts.net`), con advertencia de que pueden cambiar y sin secretos. Trazable a notas-instalacion/guia-integraciones/MEMORY.
  2. Capítulo 6 «El asistente de inicio guiado»: pasos del asistente y qué se marca al completarlo (`input_boolean.asistente_completado` / «He completado el asistente») y qué muestra/oculta.
  3. Capítulo 7 «La configuración de casa»: qué contiene `ha_config/` (solo nombres de archivos y función; sin contenido de secretos), integraciones activas y dispositivos actuales según `MEMORY.md`; mencionar `docker-compose.yml`.
  4. Capítulo 8 «Modo local y sin Internet»: qué funciona sin Internet y cómo usar «Apagar todo lo local»; precisar que hoy los 5 dispositivos activos son solo-nube y no hay ninguno con control local directo, por lo que el botón existe pero al pulsarlo avisa y no apaga ningún dispositivo; sin apagado automático al arrancar.
  5. Mantener UTF-8 sin BOM.
- **Verificación**: Revisión contra `notas-instalacion.md`, `guia-integraciones.md`, `MEMORY.md`, spec 007 (RF-5/7/8). Confirmar que los valores de red están marcados como «ejemplo de hoy» y que no hay secretos.
- **Hecho cuando**: Capítulos 5-8 existen con el contenido mínimo de RF-3 puntos 5-8; los 3 valores de red aparecen como ejemplo de hoy con método y advertencia; ninguna promesa de control local operativo/T6.

## T3 — Redactar capítulos 9-12, glosario y regla de actualización ✅ completada

- **Objetivo**: Completar seguridad, mantenimiento, glosario y capítulo de IA, y dejar la biblia autocontenida.
- **Cubre**: RF-2 (completa), RF-3 puntos 9-12, RF-4, RF-5, RF-9, RNF-1, RNF-2, RNF-4.
- **Archivos**: `BIBLIA.md` (modificar). No tocar otros archivos.
- **Pasos**:
  1. Capítulo 9 «Seguridad y secretos»: dónde viven las claves, regla de oro; mencionar `.env.example` como plantilla sin secretos; indicar que `ha_config/secrets.yaml`, `ha_config/SERVICE_ACCOUNT.json` y `.env.local` existen y se ignoran por git, sin exponer contenido.
  2. Capítulo 10 «Mantenimiento y problemas comunes»: validar YAML tras tocarlo (`docker exec homeassistant hass --script check_config -c /config`); comprobar entorno (`.\scripts\comprobar-entorno.ps1`); pruebas en `tests/`. Fallos frecuentes: Docker Desktop no autoarranca; tras reinicio ejecutar `iniciar-todo.bat`; `parar-todo.bat` no apaga dispositivos ni borra datos; validar YAML con `hass --script check_config` (YAML válido puede deshabilitar automatización); error 400/proxy inverso; «Login attempt failed» por sesión caducada. Aprendizajes internos solo si ayudan a mantener.
  3. Capítulo 11 «Glosario»: definir en una frase cada término técnico usado (Docker, contenedor, imagen, túnel, VPN, Funnel, YAML, panel/dashboard, integración, automatización, nube, control local directo, spec, SDD, etc.).
  4. Capítulo 12 «Cómo se trabaja con IA»: resumen del flujo SDD (fases y parada de aprobación), agentes `coordinator`/`planner`/`implementer`/`reviewer`, memoria entre sesiones (`MEMORY.md`) y regla de secretos; mencionar `CHANGELOG.md`, `AGENTS.md` y `CLAUDE.md` como referencias sin reproducirlos.
  5. Añadir una nota breve de actualización: cuando cambie el estado o decisiones, se actualiza la parte correspondiente de la biblia en el mismo ciclo y `MEMORY.md` manda (RNF-2).
  6. Revisar que todos los términos técnicos usados aparezcan en el glosario (RF-4) y que el documento se entienda sin abrir otros archivos (RNF-4).
  7. Mantener UTF-8 sin BOM.
- **Verificación**: Revisión manual de RF-4/RF-5/RF-9/RNF-2/RNF-4; comprobar que el glosario cubre los términos usados; confirmar ausencia de secretos.
- **Hecho cuando**: Los 12 capítulos existen en el orden de RF-2, el glosario define los términos usados, el capítulo de IA está resumido (sin detalle de harness), y la biblia incluye la regla de actualización; archivo en UTF-8 sin BOM.

## T4 — Añadir la línea 1 en `README.md` y `LEEME-PRIMERO.txt` ✅ completada

- **Objetivo**: Insertar la referencia mínima a `BIBLIA.md` sin reescribir los documentos existentes.
- **Cubre**: RF-10, RNF-3.
- **Archivos**: `README.md` (modificar línea 1), `LEEME-PRIMERO.txt` (modificar línea 1). No tocar otros archivos.
- **Pasos**:
  1. Comprobar si `README.md` o `LEEME-PRIMERO.txt` ya contienen una línea que apunte a `BIBLIA.md` con el texto mínimo de RF-10; si ya existe, no duplicar.
  2. En `README.md`, insertar como **nueva línea 1** una línea en español sencillo que contenga el enlace `BIBLIA.md` y la expresión «documento completo» (ejemplo orientativo: `> 📖 **Documento completo:** ver [BIBLIA.md](BIBLIA.md).`). El contenido actual debe quedar intacto a partir de la línea 2.
  3. En `LEEME-PRIMERO.txt`, insertar como **nueva línea 1** una línea en español sencillo que contenga `BIBLIA.md` y la expresión «documento completo». El contenido actual debe quedar intacto a partir de la línea 2.
  4. Guardar ambos archivos en UTF-8 sin BOM.
- **Verificación**: Revisar diff de ambos archivos: exactamente 1 línea añadida por archivo, 0 borradas y 0 modificadas. Confirmar presencia de `BIBLIA.md` y «documento completo» en la línea 1.
- **Hecho cuando**: La línea 1 de `README.md` y la de `LEEME-PRIMERO.txt` contienen `BIBLIA.md` y «documento completo»; el resto del contenido queda intacto; ambos en UTF-8 sin BOM.

## T5 — Verificación final (no-secretos, trazabilidad, diff y regresión) ✅ completada

- **Objetivo**: Confirmar que la entrega cumple la spec 008 y no rompe el estado del proyecto.
- **Cubre**: RF-4, RF-5, RF-6, RF-7, RF-8, RF-10, RNF-1, RNF-2, RNF-3; criterios de finalización 1-5, 7-9.
- **Archivos**: Ninguno nuevo (solo lectura/verificación; correcciones menores solo si se detecta incumplimiento, manteniendo UTF-8 sin BOM).
- **Pasos**:
  1. **No-secretos (RF-5)**: buscar en `BIBLIA.md` patrones sensibles (`password`, `contraseña`, `token`, `api_key`, `private_key`, `client_secret`, `SERVICE_ACCOUNT`, `Bearer`, `-----BEGIN`). Confirmar que no aparece contenido de `secrets.yaml`, `.env.local` ni `SERVICE_ACCOUNT.json`.
  2. **Trazabilidad/estado real (RF-6/RF-7/RF-8)**: revisar contra `MEMORY.md` que: T6 aparece como EN PAUSA y no disponible hoy (distinto de fuera de alcance v1); 5 dispositivos activos (3 luces + 2 enchufes) todos «Nube»; sin control local directo; el botón «Apagar todo lo local» existe pero avisa y no apaga nada hoy; no se promete apagado automático al arrancar.
  3. **Valores de red (RF-3.5, RF-6)**: confirmar método (`ipconfig`, `tailscale status`) y valores `192.168.1.18`, `100.98.221.17`, `https://pc.tail5d1127.ts.net` marcados como «ejemplo de hoy».
  4. **Línea 1 README/LEEME (RF-10)**: confirmar línea 1 con `BIBLIA.md` + «documento completo» y diff de una sola línea añadida por archivo, sin cambios desde la línea 2.
  5. **Estructura (RF-1/RF-2/RF-4/RF-9)**: confirmar índice + 12 capítulos en orden; glosario cubre términos técnicos; capítulo IA resumido.
  6. **Regresión / comandos del proyecto**: ejecutar `node --test` y `.\scripts\comprobar-entorno.ps1`. Registrar resultado. (Nota: `docker exec homeassistant hass --script check_config -c /config` NO aplica porque no se tocó YAML de HA.)
  7. Confirmar que `BIBLIA.md`, `README.md` y `LEEME-PRIMERO.txt` están en UTF-8 sin BOM.
- **Verificación**: Salida de los comandos y checklist de criterios 1-5 y 7-9.
- **Hecho cuando**: No hay secretos en `BIBLIA.md`; el estado real coincide con `MEMORY.md`; README/LEEME solo tienen la línea 1 añadida; `node --test` y `.\scripts\comprobar-entorno.ps1` pasan (o se documenta un fallo previo no relacionado); los 3 archivos están en UTF-8 sin BOM.