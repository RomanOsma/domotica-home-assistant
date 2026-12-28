# Plan 007 — Home Assistant domótico (v1)

## Objetivo

Configurar Home Assistant en PC Windows (modo local), con acceso remoto vía Tailscale, integrando luces y enchufes desde Google Home y Smart Life/Tuya mediante configuración guiada paso a paso, y rutinas básicas de enchufes programadas.

## Fases

1. **Fase 1 – Setup inicial**: preparar entorno de desarrollo (git, .venv, .env.local).
2. **Fase 2 – Configuración local**: instalar Home Assistant (Docker Container), crear usuario principal, autenticación, modo local; **sin autocargue de Docker Desktop** (el usuario lo inicia manualmente a distancia); el contenedor de HA se levanta solo dentro de Docker; documentar cómo arrancar y parar Docker Desktop y el contenedor, y el comportamiento ante cortes de luz (sin prometer disponibilidad si Docker no se inicia). Verificar que el panel queda accesible en red local sin Internet (RF-7). Documentar si el PC se apaga al cortar la luz y si reinicia solo al volver la corriente (BIOS, opción por defecto en la mayoría de los PCs modernos).
3. **Fase 3 – Acceso remoto**: configurar túnel Tailscale (Nabu Casa alternativa) (RF-4).
4. **Fase 4 – Integración luces + enchufes**: Google Home y Smart Life/Tuya, configuración guiada paso a paso (RF-1, RF-2, RF-6). Google Home por Opción A (Google Cloud/YAML, `project_id: homeasistantpyc`, `SERVICE_ACCOUNT.json` en `ha_config/` con `!include`, sin secretos en el repo) y URL HTTPS pública vía Tailscale Funnel para Account Linking, adicional a Tailscale (no sustitutiva).
5. **Fase 5 – Rutinas básicas**: horarios de encendido/apagado de enchufes (RF-3, HU-4).
6. **Fase 6 – Asistente de configuración**: HU-5, RF-5 (paso obligatorio: inventario local vs. nube).

## Tareas

### T1: Preparar entorno de desarrollo

- Entrada: crear carpeta `specs/007-home-assistant-domotico`, git init, `.env.local`.
- Salida: `plan.md`, `.venv/` con requisitos de Python.
- Verificación: `node --test` o `.\scripts\verificar-plantilla.ps1`.
- Cubre: setup (no RF directo).

### T2: Instalar Home Assistant base en PC Windows (Docker Container)

- Entrada: Docker 29.2.1 instalado; el usuario inicia Docker Desktop manualmente a distancia (sin autocargue).
- Salida: HA corriendo en modo local en contenedor Docker; documentación paso a paso de arranque y parada (Docker Desktop y contenedor) y comportamiento ante cortes de luz.
- Verificación: `node --test` / `.\scripts\comprobar-entorno.ps1`.
- Cubre: RF-7 (servidor HA independiente de las apps del móvil y de las nubes de los fabricantes; accesible en red local aunque falte Internet); criterio 11 de la spec (Docker Desktop sin autocargue; contenedor con arranque automático dentro de Docker; sin prometer disponibilidad si Docker no se inicia); decisión de no apagar automáticamente al arrancar HA (alternativa descartada por seguridad).
- Justificación: el usuario eligió Docker Container; la doc oficial recomienda HA OS en VM, pero el usuario prefiere Docker porque cree tenerlo instalado (alternativa descartada: HA OS en VM). Se descarta el autoarranque de Docker Desktop con Windows porque el usuario prefiere iniciarlo él a distancia; el contenedor de HA sí se levanta solo dentro de Docker. Se documenta el comportamiento del PC ante cortes de luz: se comprobará durante la instalación si el PC se apaga y si reinicia solo al volver la corriente.

### T3: Activar modo local y disponibilidad sin Internet

- Entrada: activar modo local en HA; configurar disponibilidad en red local sin Internet.
- Salida: HA solo responde a comandos locales; panel accesible en red local sin Internet; botón "Apagar todo lo local" disponible en el panel (RF-8).
- Verificación: comprobar que el panel sigue accesible en local sin Internet y que los dispositivos con control local directo funcionan (RF-7). Verificar que el botón "Apagar todo lo local" está presente y funcional sin Internet (RF-8).
- Cubre: RF-7, RF-8 (disponibilidad del botón en local sin Internet; comportamiento inicial del sistema).

### T4: Configurar acceso remoto (Tailscale)

- Entrada: instalar Tailscale en PC.
- Salida: túnel activo; acceso desde Internet con las mismas funcionalidades que en red local.
- Verificación: `node --test` + verifica conexión.
- Cubre: RF-4.
- Justificación: Tailscale por defecto (VPN privada, sin cuota); Nabu Casa como alternativa (descartada por defecto pero posible después).

### T5: Configuración guiada paso a paso de Google Home y Smart Life/Tuya (luces, enchufes)

- Entrada: proyecto Google Home Developer Console (`project_id: homeasistantpyc`); cuenta de servicio con clave JSON guardada en `ha_config/SERVICE_ACCOUNT.json` (`!include` en `configuration.yaml`, sin secretos en el repo ni en el chat); activar Tailscale Funnel (puerto 443 → `localhost:8123`, URL `https://pc.tail5d1127.ts.net`, Funnel en segundo plano (`--bg`), y configurar `external_url: https://pc.tail5d1127.ts.net` y un proxy inverso configurado desde la IU (Ajustes → Sistema → Red → Proxy inverso): Confiar en X-Forwarded-For y Proxies de confianza `172.18.0.1`; el bloque `http:` en YAML está migrado y se ignora) para las 3 URLs de Account Linking de Google; icono 144×144 para la integración; inicio de sesión en cada app si hace falta; vinculación en la app Google Home hecha por el usuario.
- Salida: luces y enchufes de Google Home y Smart Life/Tuya aparecen en el panel único local y web; Google Home integrado por Opción A (Google Cloud/YAML) con URL HTTPS pública vía Tailscale Funnel adicional a Tailscale (no sustitutiva); cada dispositivo indica si se controla en local directo o por la nube del fabricante; dispositivos solo-nube se mantienen en el panel con aviso visible y no se excluyen; se genera el inventario local vs. nube.
- Verificación: `node --test`; panel único muestra dispositivos de Google Home y Smart Life/Tuya juntos; inventario visible en panel o ajustes; usuario confirma dispositivos en el panel.
- Cubre: RF-1, RF-2, RF-5 (conexión guiada de apps + inventario), RF-6.
- Justificación: configuración guiada paso a paso con login si hace falta (decisión del usuario); se descarta el método automático y Home Assistant Link (de pago); Tailscale sigue siendo el acceso remoto privado por defecto (RF-4) y Funnel es adicional para Google.

### T6: Rutina de encendido/apagado de enchufes programada (ej. 19h–23h)

- Entrada: crear automation/Task programada en HA.
- Salida: automación activa, prueba con `node --test`.
- Verificación: prueba automación en horario.
- Cubre: RF-3, HU-4.

### T7: Configuración guiada paso a paso (HU-5)

- Entrada: guiar al usuario mediante prompts interactivos (creación de usuario, selección de modo local o Internet, pasos mínimos).
- Salida: usuario completa los pasos mínimos; no permite acceso a funciones avanzadas hasta que el asistente finalice.
- Verificación: confirmación verbal del usuario.
- Cubre: RF-5 (creación de usuario, selección de modo, bloqueo de avanzado hasta terminar), HU-5.

### T8: Botón manual "Apagar todo lo local" (RF-8)

- Entrada: disponer el botón en el panel único; probar apagado de dispositivos con control local directo sin Internet.
- Salida: botón "Apagar todo lo local" apaga de una sola vez todos los dispositivos con control local directo usando solo la red local; dispositivos solo-nube permanecen encendidos con aviso claro; si un dispositivo con control local directo no responde, el sistema continúa apagando los demás y avisa cuáles no respondieron; no hay apagado automático al arrancar HA.
- Verificación: `node --test`; pulsar el botón sin Internet y verificar que solo se apagan los dispositivos locales; verificar aviso claro en dispositivos solo-nube; confirmar que no hay errores técnicos rojos en la interfaz.
- Cubre: RF-8.
- Justificación: decisión del usuario: botón manual "Apagar todo lo local" (sin apagado automático al arrancar), coherente con RF-8 de la spec. Alternativa descartada: apagado automático al arrancar HA (por seguridad, evitar apagar todas las luces tras un corte nocturno).

## Criterios de aceptación (fase por fase)

- T1: tests en verde (`node --test`).
- T2–T3: HA corriendo en local; panel accesible en red local sin Internet (RF-7); Docker Desktop SIN autocargue (iniciado manualmente por el usuario); contenedor con arranque automático dentro de Docker; documentación de arranque/parada y comportamiento ante cortes de luz entregada (sin prometer disponibilidad si Docker no se inicia).
- T4: túnel Tailscale activo y acceso remoto funcional (RF-4).
- T5: panel único con Google Home (Opción A: Google Cloud/YAML, `SERVICE_ACCOUNT.json` en `ha_config/` con `!include`, sin secretos en el repo), Smart Life/Tuya (RF-1, RF-2); URL HTTPS pública vía Tailscale Funnel para Account Linking, adicional a Tailscale (no sustitutiva); cada dispositivo indica control local directo o por nube, con aviso claro si solo hay modo nube y sin excluir el dispositivo (RF-6); inventario local vs. nube visible (RF-5); usuario confirma dispositivos en el panel.
- T6: prueba automación en horario (RF-3).
- T7: usuario confirma que completa el asistente y que no se accede a funciones avanzadas hasta terminarlo (RF-5, HU-5).
- T8: botón "Apagar todo lo local" pulsa sin Internet y solo se apagan dispositivos con control local directo; dispositivos solo-nube permanecen encendidos con aviso claro; si un dispositivo local no responde, el sistema avisa y continúa con los demás; no hay errores técnicos rojos (RF-8).

## Notas

- Acceso remoto predeterminado: Tailscale; Nabu Casa como alternativa.
- Dispositivos: PC Windows, Android, Huawei tablet (iOS quitado).
- Climatización/persianas fuera de alcance v1.
- Comandos útiles: `.\scripts\verificar-plantilla.ps1`, `.\scripts\comprobar-entorno.ps1`, `node --test`.
- Máximo 8 tareas (secuencia T1 → T8); ninguna tarea extra más allá de las necesarias por la spec, incluyendo la nueva T8 para RF-8.
- Decisión documentada: **Docker Desktop sin autoarranque con Windows** (el usuario lo inicia manualmente a distancia); una vez Docker Desktop está en marcha, el contenedor de HA se levanta solo dentro de Docker; se documenta cómo arrancar y parar Docker Desktop y el contenedor; **ningún apagado automático al arrancar Home Assistant** (alternativa descartada por seguridad; el apagado masivo solo ocurre cuando la persona pulsa manualmente "Apagar todo lo local").
- Decisión añadida: Google Home por Opción A (Google Cloud/YAML, `project_id: homeasistantpyc`, `SERVICE_ACCOUNT.json` en `ha_config/` con `!include`, sin secretos en el repo) + URL HTTPS pública vía Tailscale Funnel para Account Linking, adicional a Tailscale (no sustitutiva, protegido por autenticación de HA); se descartan Home Assistant Link (de pago) y dejar Google Home para después.
- Configuración HTTP migrada a la IU: HA ignora `http:` en `configuration.yaml`; la configuración se gestiona desde Ajustes → Sistema → Red (Proxy inverso): Confiar en X-Forwarded-For y Proxies de confianza `172.18.0.1`, evitando avisos de reparación.
- SmartThings queda pendiente para fase posterior: su API de desarrollador requiere plan de pago (4,99 $/mes) no disponible en España; si se conecta más adelante, se integrará en el panel único sin excluir sus dispositivos.
