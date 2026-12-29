# Spec 008 — Biblia de documentación del proyecto

Estado: aprobada (implementada)

## Contexto y objetivo

La documentación del proyecto está repartida en varios archivos
(`README.md`, `LEEME-PRIMERO.txt`, `MEMORY.md`, la spec 007 con sus
notas de instalación y guía de integraciones, `docs/constitution.md`,
`AGENTS.md`/`CLAUDE.md`). Una persona novata no puede obtener con ellos
una imagen completa: qué tiene el proyecto, qué puede hacer hoy, cómo se
usa y qué no hace. El objetivo es un **documento único y completo**
(`BIBLIA.md` en la raíz) que reúna toda la documentación del proyecto en
español sencillo, para que cualquier persona, aunque sea novata, pueda
usarlo. La biblia describe lo real: todo lo escrito debe poder trazar a
las fuentes existentes, sin inventar nada.

**Fuentes autorizadas que alimentan la biblia** (la biblia no puede
afirmar nada fuera de ellas):

- `docs/constitution.md` (principios; manda sobre el resto).
- `specs/007-home-assistant-domotico/` (`spec.md`, `notas-instalacion.md`,
  `guia-integraciones.md`): alcance, RF-1 a RF-8, instalación y
  integraciones reales.
- `README.md`, `LEEME-PRIMERO.txt`, `AGENTS.md`/`CLAUDE.md`,
  `CHANGELOG.md`.
- `MEMORY.md`: **fuente que manda** para el estado actual y las decisiones
  (si dos fuentes discrepan, se sigue a `MEMORY.md`).
- Archivos del proyecto visibles en el repo: `docker-compose.yml`,
  `iniciar-todo.bat`, `parar-todo.bat`, `scripts/`, `tests/`, `.env.example`
  y la **lista de nombres** de `ha_config/` (jamás el contenido de
  `ha_config/SERVICE_ACCOUNT.json`, `ha_config/secrets.yaml` ni
  `.env.local`: solo se puede decir que existen y que se ignoran por git).

**Trazabilidad de los tres valores concretos de red** (RF-6, criterio 8):
`192.168.1.18` aparece en `specs/007-home-assistant-domotico/notas-instalacion.md`
(líneas 120, 122 y 133); `100.98.221.17` aparece en
`specs/007-home-assistant-domotico/notas-instalacion.md` (líneas 151 y 154)
y en `specs/007-home-assistant-domotico/guia-integraciones.md` (línea 15);
`https://pc.tail5d1127.ts.net` aparece en `MEMORY.md`, `iniciar-todo.bat` y
`specs/007-home-assistant-domotico/notas-instalacion.md`. Son valores de hoy
extraídos de esas fuentes autorizadas, no inventados; la biblia los marca
como ejemplo de hoy y enseña además el método para recalcularlos.

**Decisiones confirmadas con el usuario (29-12-2026)**:

- **Valores reales + método** (duda 1): la biblia enseña el método para
  obtener cada dirección (`ipconfig`, `tailscale status`) y, además, da
  los valores reales actuales (`192.168.1.18`, `100.98.221.17` y
  `https://pc.tail5d1127.ts.net`) como ejemplo claramente marcado de
  «valores de hoy», sin secretos, con la trazabilidad indicada arriba
  (RF-3 punto 5, RF-6, RF-5).
- **Añadir enlace** (duda 2): se añade solo una línea al principio de
  `README.md` y otra al principio de `LEEME-PRIMERO.txt` que apunten a
  `BIBLIA.md` como documento completo; no se reescriben, sustituyen ni
  borran esos archivos (RF-10).

## Usuarios

- **Persona novata en Windows** (propietaria del proyecto): nivel básico
  de ordenador, sin experiencia en Home Assistant ni Docker. Necesita
  pasos cortos, en español sencillo y sin errores técnicos que la
  paralicen.
- **Persona que vuelve al proyecto pasados meses** sin recordar nada: el
  documento debe bastarle para recuperarlo todo (mismo uso que ya tiene
  `LEEME-PRIMERO.txt`, pero completo y único).
- **Quien ayude al proyecto** (otra persona o un agente de IA): necesita
  el mapa completo de qué existe y cómo se trabaja, para no inventar ni
  pisar decisiones ya tomadas.

## Historias de usuario

- HU-1. Como persona novata, quiero un único documento que explique qué
  tiene mi domótica, qué puede hacer y cómo se usa, para poder operarla
  sin preguntar a nadie.
- HU-2. Como persona que vuelve pasados meses, quiero releer todo en un
  solo documento, para no tener que buscar entre varios archivos.
- HU-3. Como persona que quiere saber qué puede esperar, quiero ver en un
  mismo lugar «qué hace hoy» y «qué NO hace por ahora», para no esperar
  cosas que no existen.
- HU-4. Como persona que trabaja con IA en el proyecto, quiero un capítulo
  resumido de cómo se trabaja con IA (flujo SDD, agentes, memoria), para
  entender el flujo sin leer el harness entero.

## Definiciones

- **Biblia**: el documento único `BIBLIA.md` de la raíz del proyecto con
  toda la documentación del proyecto.
- **Fuente**: archivo del proyecto citado arriba como «fuentes
  autorizadas»; la biblia solo puede describir lo que respaldan.
- **Secretos**: contraseñas, tokens, claves de API, credenciales JSON y
  cualquier valor de `secrets.yaml`, `.env.local` o
  `SERVICE_ACCOUNT.json`. Nunca se escriben en la biblia.
- **Estado actual**: lo que `MEMORY.md` dice del proyecto hoy (specs
  aprobadas, tareas completadas o en pausa, dispositivos conectados y
  pendiente). La biblia lo refleja tal cual.
- **Control local directo / control por nube**: como en la spec 007 (mando
  por la red local sin pasar por la nube del fabricante / mando que pasa
  por la nube del fabricante y necesita Internet).
- **SDD**: el flujo de trabajo «spec → plan → tareas → implementación →
  validación» con parada de aprobación del usuario.

## Requisitos funcionales

- **RF-1**: EL SISTEMA mantiene la biblia como un único documento
  Markdown llamado `BIBLIA.md`, en la raíz del proyecto, y con un índice
  interno al principio que liste sus capítulos.
- **RF-2**: EL SISTEMA cubre, en este orden y sin omitir ninguno, los
  capítulos aprobados por el usuario: 1) Qué es y para qué sirve;
  2) Qué puede hacer hoy; 3) Qué NO hace por ahora (fuera de alcance v1);
  4) Arrancar y parar (`iniciar-todo.bat` y `parar-todo.bat`, requisitos
  previos y por qué Docker Desktop no se autoarranca); 5) Acceder al panel
  (formas de acceso desde móvil, PC y tablet); 6) El asistente de inicio
  guiado; 7) La configuración de casa (`ha_config/`, integraciones y
  dispositivos actuales); 8) Modo local y sin Internet («Apagar todo lo
  local»); 9) Seguridad y secretos; 10) Mantenimiento y problemas comunes;
  11) Glosario; y 12) Cómo se trabaja con IA.
- **RF-3**: EL SISTEMA da a cada capítulo, al menos, este contenido:
  1) qué es Home Assistant en este proyecto y para qué sirve;
  2) las capacidades reales de hoy según el estado actual de `MEMORY.md`
  (panel único con Google Home y Smart Life/Tuya, asistente guiado con
  inventario local vs. nube, botón manual «Apagar todo lo local», acceso
  remoto por Tailscale y Funnel), y precisa que hoy los 5 dispositivos
  activos (3 luces + 2 enchufes) son todos «Nube», que no hay dispositivos
  con control local directo y que las rutinas programadas de encendido y
  apagado de enchufes (T6) están EN PAUSA, no disponibles hoy (estado
  distinto de «fuera de alcance v1»);
  3) lo fuera de alcance v1 de la spec 007 (SmartThings, climatización y
  persianas, Alexa/Siri, automatizaciones complejas, historiales de
  consumo, apagado automático al arrancar), distinguiéndolo de T6, que no
  está fuera de alcance sino EN PAUSA según `MEMORY.md`;
  4) qué hace cada `.bat` paso a paso, requisitos de permisos y qué NO
  hacen (no apagan dispositivos, no borran datos, no autocargan con
  Windows); y menciona `docker-compose.yml` (capítulo 4 o 7) como la
  definición del contenedor que esos scripts arrancan y paran;
  5) cómo abrir el panel desde el propio PC, desde otro dispositivo de la
  misma Wi-Fi y desde fuera de casa, con el método para obtener cada
  dirección (`ipconfig`, `tailscale status`) y, además, los valores reales
  actuales (`192.168.1.18`, `100.98.221.17` y
  `https://pc.tail5d1127.ts.net`) como ejemplo claramente marcado de
  «valores de hoy», sin secretos y con la trazabilidad de «Fuentes
  autorizadas»;
  6) los pasos del asistente de inicio guiado y qué se marca al
  completarlo;
  7) qué contiene `ha_config/` (nombres de archivos y qué es cada parte;
  sin contenido de secretos), las integraciones activas y los dispositivos
  actuales según `MEMORY.md`; y menciona `docker-compose.yml` en este
  capítulo 7 (configuración del contenedor);
  8) qué funciona sin Internet y cómo se usa el botón manual «Apagar todo
  lo local»: precisando que hoy los 5 dispositivos activos son solo-nube
  y no hay ninguno con control local directo, de modo que el botón existe
  pero al pulsarlo avisa de esa situación y no apaga ningún dispositivo;
  9) dónde viven las claves y la regla de oro de no compartirlas, y
  menciona `.env.example` en este capítulo 9 como plantilla sin secretos;
  10) cómo validar la configuración tras tocar YAML (`docker exec
  homeassistant hass --script check_config -c /config`), cómo comprobar el
  entorno (`scripts/comprobar-entorno.ps1`) y dónde están las pruebas
  (`tests/`), todo en este capítulo 10; los fallos frecuentes se seleccionan
  priorizando los útiles para operar el proyecto: Docker Desktop no
  autoarranca, tras reinicio de Windows hay que ejecutar
  `iniciar-todo.bat`, `parar-todo.bat` no apaga dispositivos ni borra
  datos, validar YAML con `hass --script check_config` porque un YAML
  válido puede dejar una automatización deshabilitada, error 400 / proxy
  inverso y aviso «Login attempt failed» por sesión caducada; los
  aprendizajes internos de desarrollo y harness (BOM UTF-8, worktrees
  huérfanos, detalles de YAML de automatizaciones) solo se incluyen si
  ayudan a quien mantiene el proyecto, redactados sin jerga innecesaria;
  11) cada término técnico usado en la biblia, explicado en una frase;
  12) el flujo SDD, los agentes y la memoria, en versión resumida; y
  menciona `CHANGELOG.md`, `AGENTS.md` y `CLAUDE.md` como referencias a
  otros documentos del repo, sin reproducirlos ni detallar el harness.
- **RF-4**: EL SISTEMA redacta todo el documento en español y define en el
  glosario (capítulo 11) todo término técnico que use (Docker, contenedor,
  túnel, YAML, panel, nube, etc.); un lector novato debe poder seguir los
  pasos sin ayuda externa ni buscar términos fuera del documento.
- **RF-5**: EL SISTEMA no incluye ningún secreto en la biblia: ni
  contraseñas, ni tokens, ni claves de API, ni el contenido de
  `secrets.yaml`, `.env.local` o `SERVICE_ACCOUNT.json`. Solo puede decir
  que esos archivos existen y que se ignoran por git.
- **RF-6**: EL SISTEMA traza cada dato y cada afirmación de la biblia a
  las fuentes autorizadas listadas arriba, incluidos los tres valores
  concretos de red (`192.168.1.18`, `100.98.221.17` y
  `https://pc.tail5d1127.ts.net`) según la nota de trazabilidad de
  «Fuentes autorizadas»; SI una afirmación no está respaldada por ninguna
  fuente, ENTONCES la biblia no la incluye. SI dos fuentes discrepan sobre
  un hecho, EL SISTEMA sigue a `MEMORY.md`.
- **RF-7**: EL SISTEMA describe el estado actual del proyecto tal como lo
  registra `MEMORY.md` (spec 007 aprobada; tareas T1–T5, T7 y T8
  completadas y verificadas, T6 EN PAUSA; los dispositivos conectados y su
  tipo de control), incluyendo explícitamente lo que está pendiente, sin
  presentarlo como hecho. Precisa que T6 (rutinas programadas de
  encendido/apagado de enchufes) está EN PAUSA y por tanto no está
  disponible hoy —estado distinto de «fuera de alcance v1»—, y que hoy
  los 5 dispositivos activos (3 luces + 2 enchufes) son todos «Nube», sin
  ningún dispositivo con control local directo: el botón manual «Apagar
  todo lo local» existe, pero al pulsarlo hoy avisa de que no hay
  dispositivos locales y no apaga ninguno.
- **RF-8**: EL SISTEMA no promete nada que el proyecto no hace: el
  capítulo 3 dice con claridad que no hay apagado automático al arrancar,
  que SmartThings no está conectado, que climatización y persianas están
  fuera de alcance, que los dispositivos solo-nube necesitan Internet, que
  las rutinas programadas de enchufes (T6) están EN PAUSA y no se pueden
  usar hoy, y que hoy no hay control local directo operativo (el botón
  «Apagar todo lo local» avisa y no apaga ningún dispositivo).
- **RF-9**: EL SISTEMA mantiene el capítulo de «cómo se trabaja con IA»
  resumido (flujo SDD con sus fases y parada de aprobación, los agentes
  `coordinator`/`planner`/`implementer`/`reviewer`, la memoria entre
  sesiones y la regla de los secretos en el trabajo con IA), sin detalle
  interno del harness.
- **RF-10**: CUANDO se entrega la biblia, EL SISTEMA inserta como nueva
  línea 1 (antes del contenido actual, que queda intacto a partir de la
  línea 2) una única línea en `README.md` y otra única línea en
  `LEEME-PRIMERO.txt`. Cada línea debe contener el enlace `BIBLIA.md` y la
  expresión «documento completo» (o equivalente en español sencillo) para
  presentarlo como documento completo del proyecto; EL SISTEMA no
  reescribe, sustituye ni borra el resto de esos documentos.

## Requisitos no funcionales

- **RNF-1**: Todo el documento está en español (la constitución exige
  documentación en español) y con textos legibles por una persona
  novata: párrafos cortos, pasos numerados y sin jerga sin explicación.
- **RNF-2**: La biblia se mantiene al día con `MEMORY.md`: cuando el
  estado o las decisiones cambien, la parte correspondiente de la biblia
  se actualiza en el mismo ciclo de trabajo; la propia biblia indica esta
  regla de actualización.
- **RNF-3**: La biblia respeta la constitución del proyecto:
  simplicidad primero (un solo archivo Markdown, sin herramientas ni
  dependencias extra para leerla), y nada se publica fuera del repo sin
  aprobación del usuario.
- **RNF-4**: La biblia es autocontenida: se puede leer completa sin
  Internet y sin abrir otros archivos (los documentos que ya existen
  quedan como referencia, pero la biblia no depende de ellos para
  entenderse).

## Casos límite

- **Dos fuentes discrepan** (p. ej. `notas-instalacion.md` describe el
  cierre de Docker Desktop como «amable» y el `parar-todo.bat` actual y
  `MEMORY.md` documentan el cierre forzoso con `taskkill /F`): se sigue a
  `MEMORY.md` y se describe el comportamiento real del archivo del repo.
- **Datos que cambian con el tiempo** (dirección IP local del PC, IP de
  Tailscale, URL pública): la biblia explica el método para obtenerlos
  (`ipconfig`, `tailscale status`) y además da los valores reales actuales
  (`192.168.1.18`, `100.98.221.17` y
  `https://pc.tail5d1127.ts.net`) **como ejemplo claramente marcado de
  «valores de hoy»**, advirtiendo que pueden cambiar y sin incluir
  secretos. Los tres valores son trazables a `notas-instalacion.md`,
  `guia-integraciones.md` y `MEMORY.md` (ver «Fuentes autorizadas», RF-6,
  RF-3 punto 5, RF-5).
- **Referencia desde documentos que ya existen**: si `README.md` o
  `LEEME-PRIMERO.txt` ya contienen una línea que apunta a `BIBLIA.md` con
  el texto mínimo de RF-10, no se añade otra (se evita duplicar); si no la
  contienen, se inserta solo una línea nueva como línea 1, con el contenido
  actual intacto a partir de la línea 2 (RF-10, criterio 9).
- **Funcionalidad en pausa o futura** (T6 EN PAUSA, SmartThings pendiente,
  fase de control local posterior): se describe en el capítulo 3 como
  «no lo hace por ahora» con su motivo, distinguiendo T6 (en pausa, no
  disponible hoy) de lo que está fuera de alcance v1; tampoco se presenta
  como operativo el botón «Apagar todo lo local», que hoy avisa y no apaga
  ningún dispositivo (RF-3 puntos 2, 3 y 8, RF-7, RF-8).
- **El documento se lee tras un cambio grande del proyecto**: si una parte
  de la biblia va desactualizada frente a `MEMORY.md`, `MEMORY.md` manda
  y la parte desactualizada se corrige en el siguiente ciclo de trabajo
  (RNF-2).
- **Alguien pega en el chat un valor de la biblia que sea un secreto**: no
  puede ocurrir porque la biblia no contiene secretos (RF-5); si aparece
  uno por error, se retira y se avisa antes de guardar.

## Fuera de alcance

- Escribir el `plan.md` y el `tasks.md` de esta spec (son fases
  posteriores, tras la aprobación del usuario).
- Escribir o modificar código, YAML de Home Assistant, scripts `.bat`,
  `docker-compose.yml` o cualquier configuración del proyecto: esta spec
  solo produce documentación.
- Integrar SmartThings, resolver la tarea T6 en pausa o preparar la fase
  de dispositivos con control local directo (todo ello queda para specs
  futuras, según la spec 007).
- Traducir la biblia a otros idiomas, generar versiones en PDF/HTML o
  publicar el documento fuera del repo.
- No se reescribe, sustituye ni borra el resto del contenido de
  `README.md`, `LEEME-PRIMERO.txt`, `AGENTS.md` ni las notas de la spec
  007; solo se permite la línea de referencia a `BIBLIA.md` definida en
  RF-10.
- Cualquier clave, token o valor sensible en el documento o en el chat
  (prohibición permanente de la constitución).

## Criterios de finalización

1. `BIBLIA.md` existe en la raíz del proyecto y contiene los 12 capítulos
   del índice aprobado en el orden de RF-2, con el contenido mínimo de
   RF-3 en cada uno y un índice interno (RF-1).
2. Se verifica RF-5: el documento no contiene ningún secreto ni el
   contenido de `secrets.yaml`, `.env.local` o `SERVICE_ACCOUNT.json`
   (revisión completa del documento y búsqueda de patrones de clave,
   token y contraseña).
3. Se verifica RF-6, RF-7 y RF-8 con una revisión contra las fuentes: las
   afirmaciones del estado actual coinciden con `MEMORY.md` y no hay
   afirmaciones sin fuente; en particular, T6 aparece como EN PAUSA y no
   disponible hoy (distinto de «fuera de alcance v1»), los 5 dispositivos
   activos aparecen como «Nube» sin control local directo y el botón
   «Apagar todo lo local» se describe como existente pero avisa y no apaga
   nada hoy, sin prometer rutinas programadas ni control local operativo.
4. Se verifica RF-4 y la legibilidad: una persona ajena al proyecto puede
   seguir los capítulos 4, 5 y 6 (arrancar, acceder, usar el panel) solo
   con la biblia, y todo término técnico usado aparece en el glosario.
5. El capítulo de IA (RF-9) está resumido y no revela detalles internos
   innecesarios del harness.
6. Todas las dudas abiertas de esta sección están resueltas con el usuario
   antes de pasar a la fase de plan.
7. La constitución se cumple: el documento está en español, es un solo
   archivo y nada se publica sin aprobación del usuario.
8. Se verifica RF-3 punto 5, RF-6 y la nota de trazabilidad de «Fuentes
   autorizadas»: el capítulo 5 enseña el método para obtener la IP local,
   la IP de Tailscale y la URL pública (`ipconfig`, `tailscale status`) y
   da los valores reales concretos `192.168.1.18`, `100.98.221.17` y
   `https://pc.tail5d1127.ts.net` solo como ejemplo marcado de «valores
   de hoy», sin secretos y comprobables en `notas-instalacion.md`,
   `guia-integraciones.md` y `MEMORY.md`.
9. Se verifica RF-10: la línea 1 de `README.md` y la línea 1 de
   `LEEME-PRIMERO.txt` contienen cada una el enlace `BIBLIA.md` y la
   expresión «documento completo» (o equivalente en español sencillo), y
   el diff de cada archivo tiene **una sola línea añadida** (la nueva
   línea 1), sin líneas borradas ni modificadas a partir de la línea 2.

## Dudas abiertas

Ninguna: resueltas con el usuario el 29-12-2026.