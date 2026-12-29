# 🏠 Biblia de Domótica con Home Assistant

Documento único y completo de este proyecto. Aquí está todo lo que tiene,
lo que puede hacer hoy, cómo se usa y lo que todavía no hace, explicado en
español sencillo para una persona principiante.

Puedes leerlo entero sin Internet y sin abrir ningún otro archivo. Los
términos técnicos se explican en el capítulo 11 (Glosario). Este documento
describe **lo real** del proyecto: los datos de estado y las decisiones
siguen siempre a `MEMORY.md`, y se actualizan cuando cambian.

## Índice

1. [Qué es y para qué sirve](#cap-1)
2. [Qué puede hacer hoy](#cap-2)
3. [Qué NO hace por ahora](#cap-3)
4. [Arrancar y parar](#cap-4)
5. [Acceder al panel](#cap-5)
6. [El asistente de inicio guiado](#cap-6)
7. [La configuración de casa](#cap-7)
8. [Modo local y sin Internet](#cap-8)
9. [Seguridad y secretos](#cap-9)
10. [Mantenimiento y problemas comunes](#cap-10)
11. [Glosario](#cap-11)
12. [Cómo se trabaja con IA](#cap-12)

---

<a id="cap-1"></a>
## 1. Qué es y para qué sirve

**Home Assistant** es un programa de código abierto para la domótica del
hogar: reúne las luces y los enchufes de distintas aplicaciones en una sola
página web, llamada **panel** (o *dashboard*), desde la que se ve el estado
de cada dispositivo y se le manda encender o apagar.

En este proyecto, Home Assistant funciona en un **PC con Windows** dentro de
un **contenedor Docker** (una «cajita» aislada donde corre el programa sin
tocar el resto del ordenador). El archivo `docker-compose.yml` define esa
cajita: usa la imagen oficial `homeassistant/home-assistant:stable`, escucha
en el **puerto 8123**, pone la hora de **Europa/Madrid** y guarda todos los
datos en la carpeta `ha_config/`, junto al proyecto, para que no se pierdan
al reiniciar.

### Para quién es

- Para una **persona principiante en Windows**, sin conocimientos previos de
  Home Assistant ni de Docker: por eso todo está en español sencillo y se
  arranca y se para con dos archivos `.bat` (doble clic).
- Para usarla desde el **PC**, un **móvil Android** o una **tablet Huawei**,
  con una interfaz que se adapta a pantallas grandes y pequeñas.
- Para volver al proyecto pasados meses y recuperar todo sin buscar entre
  muchos archivos: para eso existe esta biblia.

### Qué reúne y para qué sirve

Sirve para tener **un solo panel** en lugar de cambiar entre aplicaciones:

- **Google Home**, integrado con la Opción A elegida por el usuario: la
  integración oficial `Google Assistant` con un proyecto de Google Cloud y
  una cuenta de servicio, sin cuota mensual.
- **Smart Life / Tuya**, integrado con su cuenta correspondiente.

**SmartThings todavía no está conectado**: su integración pide un plan de
pago no disponible en España y queda para una fase posterior.

El alcance de esta primera versión (v1) son **luces y enchufes**: ver si
están encendidos o apagados y cambiar su estado. La climatización y las
persianas no entran en v1.

> Fuentes de este capítulo: `README.md`, `specs/007-home-assistant-domotico/spec.md`
> (contexto, definiciones y RF-1), `docs/constitution.md`, `MEMORY.md`,
> `docker-compose.yml`.

---

<a id="cap-2"></a>
## 2. Qué puede hacer hoy

Estado real registrado en `MEMORY.md`: **spec 007 aprobada (con RF-8)**,
tareas **T1–T5, T7 y T8 completadas y verificadas**, y **T6 EN PAUSA**.
Esto es lo que funciona hoy:

### 1. Un panel único para Google Home y Smart Life/Tuya

- Muestra juntos los dispositivos de Google Home (Opción A) y Smart
  Life/Tuya, sin cambiar de aplicación.
- Hay **5 dispositivos activos: 3 luces y 2 enchufes**. Los 5 aparecen en el
  panel con el aviso visible **«☁️ Nube»**.
- Se puede ver el estado y encender o apagar cada dispositivo desde el PC,
  el móvil o la tablet.
- **Hoy los 5 dispositivos son todos de nube**: no hay ninguno con control
  local directo (no se usa `localtuya` ni MQTT). El mando pasa siempre por
  la nube del fabricante y necesita Internet.

### 2. Asistente de inicio guiado (T7)

- Panel «Inicio guiado» con pasos sencillos, elección de modo local o
  Internet y un **inventario obligatorio** que indica para cada dispositivo
  si se controla en local directo o por la nube del fabricante.
- Incluye un aviso claro de que **hoy no hay dispositivos con control local
  directo**.
- El interruptor `input_boolean.asistente_completado` («He completado el
  asistente») oculta o muestra las tarjetas avanzadas del panel.

### 3. Botón manual «Apagar todo lo local» (T8)

- Existe el botón `input_button.apagar_todo_lo_local` en los paneles
  «Inicio guiado» y «Panel principal», pensado para apagar de una vez los
  dispositivos con control local directo sin Internet.
- **Hoy, al pulsarlo, avisa de que no hay dispositivos con control local
  directo y no apaga ningún dispositivo.** No toca los dispositivos de
  nube.
- **No hay apagado automático al arrancar Home Assistant**: el apagado
  masivo solo ocurre si una persona pulsa el botón manualmente.

### 4. Acceso desde fuera de casa

- **Tailscale** (VPN privada, sin cuota) es el acceso remoto por defecto.
- **Tailscale Funnel** ofrece además una URL HTTPS pública (puerto 443 →
  `localhost:8123`), activa en segundo plano con `--bg`. El detalle de cómo
  abrir el panel desde cada dispositivo está en el capítulo 5.
- **Ejemplo de hoy** (valores que pueden cambiar; se explica cómo
  recalcularlos en el capítulo 5): la URL pública es
  `https://pc.tail5d1127.ts.net`. Trazabilidad: `MEMORY.md`,
  `iniciar-todo.bat` y `specs/007-home-assistant-domotico/notas-instalacion.md`.
- Tras ajustar el proxy inverso en la interfaz de Home Assistant, las
  4 URLs de acceso devuelven `200 OK`.

### 5. Arranque y parada manuales

- Los scripts `iniciar-todo.bat` y `parar-todo.bat` están verificados y
  funcionando: hacen un ciclo completo de arranque y parada sin dejar
  procesos residuales. El paso a paso está en el capítulo 4.

### Lo que está pendiente o en pausa

- **T6 EN PAUSA**: las rutinas programadas de encendido y apagado de
  enchufes (horarios) **no están disponibles hoy**. No es un tema fuera de
  alcance, sino una tarea detenida a la espera de decidir el horario de los
  2 enchufes reales (Ordenador y Estufa 2/brasero; no conviene programar el
  apagado del enchufe del PC si se controla a distancia).
- Queda pendiente la **validación final de RF-1 a RF-8** y, si en el futuro
  se añaden dispositivos con control local directo, coordinar la prueba
  real sin Internet de RF-8.
- La adaptación o sustitución de dispositivos solo-nube a control local
  queda planeada para una fase posterior; el inventario del asistente
  sirve para saber cuáles migrar.

> Fuentes de este capítulo: `MEMORY.md` (manda sobre el estado actual),
> `specs/007-home-assistant-domotico/spec.md` (RF-1, RF-2, RF-4, RF-5, RF-8),
> `README.md`, `iniciar-todo.bat`.

---

<a id="cap-3"></a>
## 3. Qué NO hace por ahora

Para no esperar cosas que hoy no existen, se separan dos casos muy
distintos: lo que **no está en la primera versión (v1)** y lo que sí estaba
previsto pero está **EN PAUSA**.

### A. Fuera de alcance de la v1 (spec 007)

- **SmartThings no está conectado.** Requiere un plan de pago de la API de
  desarrollador no disponible en España. Si en una fase futura se conecta,
  se elegirá solo la casa del usuario y se excluirá la de su madre.
- **Climatización y persianas**: quedan fuera de v1. Hoy solo se maneja el
  estado de luces y enchufes.
- **Alexa y Siri**: no se integran. El asistente de voz de v1 es Google
  Home mediante la integración oficial `Google Assistant` (Opción A).
- **Automatizaciones complejas**: no hay flujos con condicionales
  temporizados, escenas maestras ni lógica avanzada; solo acciones simples
  de encendido, apagado y estado de enchufes.
- **Historiales de consumo a largo plazo**: no se guardan ni analizan más
  allá de lo básico que Home Assistant registra por defecto.
- **Migración desde otras plataformas** o versiones antiguas de Home
  Assistant.
- **Sustituir o adaptar los dispositivos solo-nube a control local**: queda
  para una fase posterior y no hace falta comprar hardware ahora.
- **Apagado automático al arrancar Home Assistant: NO existe**, por decisión
  documentada del usuario. Así se evita que, tras un corte de luz nocturno,
  se apaguen todas las luces al volver el sistema. El apagado masivo solo
  se hace a mano.

### B. EN PAUSA (no es «fuera de alcance»)

- **T6 — Rutinas programadas de encendido y apagado de enchufes**: están
  **EN PAUSA y no se pueden usar hoy**. Hay que decidir antes el horario de
  los 2 enchufes reales (Ordenador y Estufa 2/brasero) y no programar el
  apagado del enchufe del PC si se controla a distancia. La entidad
  `switch.salon_estufa_3_enchufe` es huérfana (borrada en el sistema) y se
  ignora por decisión del usuario: no es un enchufe físico activo.

### C. Límites reales de hoy que conviene saber

- **Los 5 dispositivos activos son solo-nube**: necesitan Internet y que la
  nube del fabricante funcione. Si se corta Internet, el panel sigue
  abriéndose en la red local, pero estos dispositivos no responderán.
- **Hoy no hay control local directo operativo**: ni luces ni enchufes se
  pueden manejar por la red local sin pasar por la nube del fabricante.
- **El botón «Apagar todo lo local» existe, pero hoy avisa y no apaga
  ningún dispositivo**, precisamente porque no hay dispositivos con control
  local directo. No promete apagar los dispositivos «☁️ Nube».
- Tras un corte de luz o un reinicio de Windows, **Docker Desktop no
  arranca solo**: hay que iniciarlo manualmente a distancia antes de que el
  panel vuelva a estar disponible (ver capítulo 4).

> Fuentes de este capítulo: `specs/007-home-assistant-domotico/spec.md`
> (sección «Fuera de alcance», RF-6, RF-7, RF-8 y criterio 11),
> `MEMORY.md` (estado actual, decisiones y próximos pasos).

---

<a id="cap-4"></a>
## 4. Arrancar y parar

Todo se hace **a mano** con dos archivos que están en la raíz del proyecto:
`iniciar-todo.bat` y `parar-todo.bat`. Se usan con **doble clic** desde
cualquier carpeta de Windows. Si no tienes permisos de Administrador, el
propio script los pide automáticamente al abrirse.

### Requisitos previos

1. **Docker Desktop** instalado en
   `C:\Program Files\Docker\Docker\Docker Desktop.exe`.
2. **Tailscale** instalado en
   `C:\Program Files\Tailscale\tailscale.exe` y con sesión iniciada en el
   PC y en el móvil o tablet desde los que quieras acceder fuera de casa.
3. **Permisos de Administrador** al ejecutar los `.bat` (los dos scripts
   se elevan solos si hace falta). Para activar Tailscale Funnel la
   primera vez también hace falta PowerShell como Administrador y aprobar
   Funnel en la web de la consola de Tailscale.

### Qué es `docker-compose.yml`

Es el archivo que **define el contenedor** de Home Assistant que los dos
scripts levantan y paran:

- Nombre del contenedor: `homeassistant`.
- Imagen: `homeassistant/home-assistant:stable`.
- `restart: unless-stopped`: **una vez Docker Desktop está en marcha**, el
  contenedor se levanta solo y vuelve a levantarse si se cae.
- Hora: `Europe/Madrid`.
- Datos: la carpeta `./ha_config` del proyecto se enlaza con `/config`
  dentro del contenedor, para conservar la configuración y el historial.
- Puerto: `8123` del PC → `8123` del contenedor.

### `iniciar-todo.bat` paso a paso

1. Pide permisos de Administrador si no los tiene.
2. Mira si **Docker Desktop** ya está corriendo. Si no, lo arranca y espera
   hasta **90 segundos** a que `docker info` responda; si no arranca, avisa
   y termina.
3. Ejecuta `docker compose up -d` para levantar el contenedor
   `homeassistant` (sin recrearlo de golpe ni borrar volúmenes).
4. Comprueba el servicio de **Tailscale**: lo inicia si no está activo,
   conecta la sesión si hace falta (`tailscale up --unattended`) y espera
   hasta 20 segundos a que esté listo. Si ya funciona, no cambia nada.
5. Comprueba si **Tailscale Funnel** está activo (`tailscale funnel status`).
   Si no lo está, lo activa en segundo plano en el puerto 443 con
   `tailscale funnel --bg 8123`; si ya está activo, no lo reconfigura.
6. Espera unos segundos y comprueba que `http://localhost:8123` responde
   `200 OK`. Muestra un resumen y la URL pública. **Ejemplo de hoy**
   (puede cambiar; impreso por el propio script y registrado en
   `MEMORY.md` y `notas-instalacion.md`): `https://pc.tail5d1127.ts.net`.
   Si el panel no responde, avisa para que esperes un poco más.

### `parar-todo.bat` paso a paso

1. Pide permisos de Administrador si no los tiene.
2. Desactiva **Tailscale Funnel** con `tailscale funnel --https=443 off`.
   Si no estaba activo, muestra un aviso amable y sigue.
3. Ejecuta `docker compose down` **sin `-v`**: para el contenedor pero
   **conserva los datos** guardados en `ha_config/` y los volúmenes.
4. Si Docker Desktop está abierto, lo cierra con
   `taskkill /F /IM "Docker Desktop.exe"` y
   `taskkill /F /IM "com.docker.backend.exe"`. Cerrar solo
   `Docker Desktop.exe` no basta: el icono de la bandeja se quedaría por
   el proceso `com.docker.backend.exe`.
5. Desconecta la sesión con `tailscale down`, cierra `Tailscale.exe` con
   `taskkill /F /IM` si está abierto, detiene el servicio con
   `net stop Tailscale` y mata `tailscaled.exe` con `taskkill /F /IM`
   (puede seguir vivo aunque el servicio esté parado).
6. Muestra el resumen: los contenedores están detenidos, **no se han
   apagado luces ni enchufes**, y para volver a usar el panel basta con
   ejecutar `iniciar-todo.bat`.

> Nota sobre las fuentes: las notas antiguas de instalación describían un
> cierre «amable» de Docker Desktop, pero el `parar-todo.bat` actual y
> `MEMORY.md` documentan el cierre forzoso con `taskkill /F`. Se sigue el
> comportamiento real del script y `MEMORY.md`.

### Qué NO hacen estos scripts

- **No se autocargan con Windows.** Docker Desktop **no se autoarranca**
  por decisión del usuario (para poder controlar el PC a distancia). Si
  Windows se reinicia o hay un corte de luz, el panel no vuelve solo:
  inicia Docker Desktop a distancia y ejecuta `iniciar-todo.bat` (o abre
  Docker Desktop y el contenedor se levanta solo gracias a
  `restart: unless-stopped`). No se promete disponibilidad antes de eso.
- **No apagan dispositivos domóticos**: las luces y los enchufes de casa
  quedan tal como estaban.
- **No borran datos**: `docker compose down` sin `-v` conserva
  `ha_config/`.
- **No cortan el Internet del PC** ni matan procesos ajenos.
- **No cambian claves ni parámetros** de Tailscale si ya está conectado.

### Si prefieres hacerlo a mano (PowerShell)

Abre PowerShell en la carpeta del proyecto
(`cd D:\proyectos\HomeAssistant`) y usa:

- `docker compose up -d` → levantar Home Assistant (si Docker Desktop ya
  está en marcha).
- `docker compose down` → parar el contenedor sin borrar datos.
- `docker ps` → ver si aparece `Up` y el contenedor `homeassistant`.

También puedes abrir Docker Desktop y, en **Containers**, pulsar ▶ o ■
sobre `homeassistant`. Para arrancar o parar Docker Desktop a mano: menú
Inicio → **Docker Desktop**, o clic derecho en el icono de la ballena en
la bandeja → **Quit Docker Desktop**.

> Fuentes de este capítulo: `iniciar-todo.bat`, `parar-todo.bat`,
> `docker-compose.yml`, `MEMORY.md`,
> `specs/007-home-assistant-domotico/notas-instalacion.md`,
> `README.md`, `LEEME-PRIMERO.txt`,
> `specs/007-home-assistant-domotico/spec.md` (criterio 11).

---

<a id="cap-5"></a>
## 5. Acceder al panel

El panel de Home Assistant es una página web. Se abre en el navegador
con una dirección distinta según desde dónde te conectes. En todos los
casos hay que **entrar con el usuario principal y la clave de acceso de
Home Assistant** que creaste al ponerlo en marcha (no se escriben aquí y
no se comparten con nadie).

Antes de intentarlo, comprueba que el PC está encendido, Docker Desktop
en marcha y el contenedor `homeassistant` arriba (ver capítulo 4).

### 1. Desde el propio PC

Abre el navegador y escribe:

```
http://localhost:8123
```

`localhost` significa «este mismo ordenador» y `8123` es el **puerto**
(la puerta de entrada) donde escucha Home Assistant. No hace falta
Internet ni conocer ninguna dirección IP.

### 2. Desde otro dispositivo de la misma Wi-Fi (móvil Android, tablet Huawei u otro PC)

Home Assistant escucha en todas las direcciones de red del PC, así que
basta con usar la **IP local** (la dirección del PC dentro de tu casa):

1. En el PC, abre PowerShell y escribe `ipconfig`.
2. Busca la línea **«Dirección IPv4»** del adaptador de Ethernet (o del
   adaptador Wi-Fi si el PC está conectado por Wi-Fi) y anota el número.
3. En el móvil o la tablet, conéctate a **la misma Wi-Fi** y abre en el
   navegador `http://<IP-local-del-PC>:8123`.

**Ejemplo de hoy** (valor real tomado de las fuentes del proyecto; puede
cambiar si el router asigna otra IP, así que vuelve a mirar `ipconfig`):
la IP local del PC es `192.168.1.18`, por lo que la dirección es
`http://192.168.1.18:8123`. Trazabilidad:
`specs/007-home-assistant-domotico/notas-instalacion.md` (apartado 7).

### 3. Desde fuera de casa

Hay **dos formas** de entrar cuando no estás en casa. La principal y
privada por defecto es **Tailscale** (una VPN privada y sin cuota que
conecta solo los dispositivos donde has iniciado sesión). **Tailscale
Funnel** es un túnel adicional con URL HTTPS pública; está activo en
segundo plano (`--bg`) y sirve para que Google Home alcance Home
Assistant.

**A. Por Tailscale (acceso privado, por defecto)**

1. Instala la app de Tailscale e inicia sesión en el móvil Android, la
   tablet Huawei o el otro PC desde el que quieras entrar.
2. En este PC, abre PowerShell y ejecuta:

   ```powershell
   "C:\Program Files\Tailscale\tailscale.exe" status
   ```

   También sirve `tailscale status`. Anota la **IP de Tailscale** del PC,
   que empieza por `100.`.
3. Desde el otro dispositivo abre `http://<IP-de-Tailscale>:8123`.

**Ejemplo de hoy** (puede cambiar; se obtiene con el comando anterior):
la IP de Tailscale del PC es `100.98.221.17`, por lo que la dirección es
`http://100.98.221.17:8123`. Trazabilidad:
`specs/007-home-assistant-domotico/notas-instalacion.md` (apartado 8) y
`specs/007-home-assistant-domotico/guia-integraciones.md` (paso 0).
Esta IP es solo de la red privada de Tailscale: **no se expone a
Internet público**.

**B. Por Tailscale Funnel (URL HTTPS pública, adicional)**

Abre la URL pública en cualquier navegador con Internet. La muestra
`iniciar-todo.bat` al arrancar y también se puede consultar con
`tailscale funnel status`.

**Ejemplo de hoy** (puede cambiar): `https://pc.tail5d1127.ts.net`.
Trazabilidad: `MEMORY.md`, `iniciar-todo.bat` y
`specs/007-home-assistant-domotico/notas-instalacion.md` (apartado 9).
Está protegida con la clave de acceso de Home Assistant. Para que
funcione sin el error `400 Bad Request`, la interfaz de HA tiene
configurado el proxy inverso (el detalle está en el capítulo 10). Si
cierras Funnel con `tailscale funnel --https=443 off`, Google Home deja
de controlar dispositivos.

> **Resumen de «valores de hoy»** (ejemplo marcado, no fijos): IP local
> `192.168.1.18` → `http://192.168.1.18:8123`; IP de Tailscale
> `100.98.221.17` → `http://100.98.221.17:8123`; URL pública
> `https://pc.tail5d1127.ts.net`. Se obtienen con `ipconfig`,
> `tailscale status` y `iniciar-todo.bat` / `tailscale funnel status`.
> Ninguno de estos tres valores es un secreto; el acceso está protegido
> por tu usuario y clave de Home Assistant y por la red privada de
> Tailscale.

### Entrar con tu usuario y clave, y si la sesión caduca

Al abrir el panel por primera vez (y cada vez que caduca la sesión),
Home Assistant pide el **usuario principal y su clave de acceso**,
creados en la interfaz durante la puesta en marcha. Introdúcelos tú
misma en la pantalla de entrada; no los guardes en este documento ni los
escribas en el chat.

Si desde el móvil aparece el aviso **«Login attempt failed»**, casi
siempre es una **sesión caducada**: vuelve a entrar con tu usuario y
clave. No suele ser un fallo del proxy inverso.

Recuerda: el acceso desde fuera de casa solo funciona mientras el PC
esté encendido, Docker Desktop y el contenedor `homeassistant` estén en
marcha y Tailscale esté conectado (en el PC y en el dispositivo remoto).

> Fuentes de este capítulo:
> `specs/007-home-assistant-domotico/notas-instalacion.md` (apartados 5,
> 7, 8 y 9), `specs/007-home-assistant-domotico/guia-integraciones.md`
> (paso 0), `MEMORY.md` (estado actual y decisiones), `iniciar-todo.bat`,
> `specs/007-home-assistant-domotico/spec.md` (RF-4, RNF-1, usuarios y
> dispositivos de acceso).

---

<a id="cap-6"></a>
## 6. El asistente de inicio guiado

La puesta en marcha no se hace de golpe: hay un **asistente de inicio
guiado** en el panel «Inicio guiado» (T7, completada y verificada). Su
objetivo es que una persona principiante avance paso a paso, sin avisos
técnicos rojos y sin entrar en las funciones avanzadas antes de terminar
(RF-5 de la spec 007).

### Pasos del asistente

1. **Crear el usuario principal**: se hace en la interfaz de Home
   Assistant durante la puesta en marcha. Con ese usuario y su clave se
   abre el panel después desde el PC, el móvil o la tablet (capítulo 5).
   No se escriben en este documento.
2. **Conectar las integraciones paso a paso**, entrando en cada app si
   hace falta: Google Home (Opción A: integración `Google Assistant` con
   proyecto de Google Cloud y cuenta de servicio) y Smart Life / Tuya
   (con la cuenta Tuya/IoT). Si una integración pide autorizar permisos,
   se aceptan en pantalla. El detalle de cada integración está en el
   capítulo 7.
3. **Elegir el modo de uso**: **local** (solo la red de casa, sin
   depender de Internet) o **Internet** (con acceso remoto por Tailscale
   y, si hace falta para Google Home, Funnel).
4. **Revisar el inventario obligatorio local vs. nube**: el panel muestra
   cada dispositivo conectado e indica si se manda en **control local
   directo** (por la red de casa, sin pasar por la nube del fabricante) o
   **por la nube del fabricante** (necesita Internet). Este paso es
   obligatorio para completar el asistente.

### El inventario de hoy

Hoy hay **5 dispositivos activos: 3 luces y 2 enchufes**, y **los 5
aparecen marcados con el aviso visible «☁️ Nube»**:

| Tipo | Cantidad | Cómo se controla hoy |
|---|---|---|
| Luces | 3 | «☁️ Nube» (necesitan Internet) |
| Enchufes | 2 | «☁️ Nube» (necesitan Internet) |

Los 2 enchufes reales son el del **Ordenador** y el de la **Estufa 2 /
brasero** (ver capítulo 7). Junto al
inventario, el asistente muestra un **aviso claro de que hoy no hay
ningún dispositivo con control local directo** (no se usa `localtuya` ni
MQTT). Los dispositivos solo-nube **no se excluyen** del panel: se
quedan a la vista con su aviso para que sepas que dependen de Internet.

### Al completar el asistente

En el panel «Inicio guiado» hay un interruptor llamado
**«He completado el asistente»**
(`input_boolean.asistente_completado`):

- **Apagado (asistente sin completar)**: el panel se queda en los pasos
  básicos y **no muestra las tarjetas avanzadas**, para no agobiar a
  quien empieza.
- **Encendido**: marca que ya terminaste y **muestra las tarjetas avanzadas**.
  Puedes cambiarlo cuando quieras desde el propio panel.

En el panel «Inicio guiado» y en el «Panel principal» también está el
botón manual «Apagar todo lo local», explicado en el capítulo 8.

> Fuentes de este capítulo: `MEMORY.md` (estado actual: T7, inventario e
> interruptor), `specs/007-home-assistant-domotico/spec.md` (RF-5, RF-6,
> HU-5), `specs/007-home-assistant-domotico/tasks.md` (T7),
> `specs/007-home-assistant-domotico/guia-integraciones.md` (pasos 0, 2 y
> 3), `docs/constitution.md` (principio 6, textos en español sencillo).

---

<a id="cap-7"></a>
## 7. La configuración de casa

Toda la configuración y los datos de Home Assistant viven en la carpeta
`ha_config/`, dentro del proyecto (`D:\proyectos\HomeAssistant`). El
archivo `docker-compose.yml`, en la raíz, enlaza esa carpeta con `/config`
dentro del contenedor `homeassistant`: por eso, al parar o reiniciar
Docker, **no se pierde nada** (ver capítulo 4).

**Regla importante:** en `ha_config/` hay archivos con claves. Aquí solo
se listan sus **nombres y su función**; nunca se abre ni se pega su
contenido en este documento ni en el chat (ver capítulo 9).

### Qué hay en `ha_config/`

| Nombre | Qué es |
|---|---|
| `configuration.yaml` | Configuración principal: ajustes generales, URL externa, integraciones (incluido `google_assistant:`, que carga la cuenta de servicio con `!include`) y la lista de paneles (`lovelace.dashboards`). |
| `automations.yaml` | Automatizaciones: acciones que se lanzan solas o al pulsar un botón. Aquí vive la automatización manual del botón «Apagar todo lo local». |
| `scenes.yaml` | Escenas (grupos de acciones predefinidas). En v1 no se usan escenas maestras. |
| `scripts.yaml` | Scripts (secuencias de acciones que se lanzan a mano). |
| `dashboards/` | Carpeta de paneles en YAML; en ella está el panel «Inicio guiado» (`inicio-guiado.yaml`), registrado en `configuration.yaml`. |
| `secrets.yaml` | Archivo de claves de Home Assistant. Existe y está ignorado por git: **nunca se lee ni se comparte su contenido**. |
| `SERVICE_ACCOUNT.json` | Credencial de la cuenta de servicio de Google Cloud que usa la integración `Google Assistant` (Opción A). Existe y está ignorado por git: **nunca se lee ni se comparte su contenido**. |
| `home-assistant_v2.db` | Base de datos donde Home Assistant guarda estados e historial. |
| `home-assistant.log`, `home-assistant.log.1` | Registros de actividad, útiles para buscar la causa de un fallo. |
| `.storage/`, `.cache/`, `.cloud/` | Datos internos (usuarios, integraciones, caché, nube). No se editan a mano. |
| `blueprints/`, `tts/`, `www/` | Carpetas propias de Home Assistant para plantillas, voz y archivos web. |
| `.HA_VERSION`, `.ha_run.lock` | Archivos internos con la versión instalada y marca de ejecución. No se editan. |

### `docker-compose.yml` (en la raíz del proyecto)

Es la definición del contenedor que arrancan y paran los dos `.bat`
(capítulo 4):

- Contenedor `homeassistant`, con la imagen oficial
  `homeassistant/home-assistant:stable`.
- Puerto `8123` del PC → `8123` del contenedor.
- Hora de `Europe/Madrid`.
- Carpeta `./ha_config` → `/config` para conservar los datos.
- `restart: unless-stopped`: el contenedor se levanta solo **una vez
  Docker Desktop está en marcha** (Docker Desktop no se autoarranca).

### Integraciones activas

- **Google Home (Opción A)**: integración oficial `Google Assistant` con
  un proyecto de Google Cloud y una cuenta de servicio (archivo
  `SERVICE_ACCOUNT.json` en `ha_config/`, cargado con `!include` desde
  `configuration.yaml`, sin claves dentro del YAML). Es sin cuota mensual;
  se descartaron Home Assistant Link (de pago) y dejar Google Home para
  después. Para que Google Home alcance las URLs de Account Linking está
  activo **Tailscale Funnel** (`https://pc.tail5d1127.ts.net`, ejemplo de
  hoy; ver capítulo 5). La vinculación en la app Google Home la hizo el
  usuario.
- **Smart Life / Tuya**: integración con la cuenta Tuya/IoT, que aporta
  dispositivos al panel único.
- **No se usa Nabu Casa**. **SmartThings no está conectado**: su API
  pide un plan de pago no disponible en España y queda para una fase
  posterior.

### Los 5 dispositivos activos

Según `MEMORY.md`, hoy hay **5 dispositivos activos: 3 luces y 2
enchufes**, todos con el aviso visible **«☁️ Nube»**:

- **3 luces**, todas «☁️ Nube».
- **2 enchufes reales**, ambos «☁️ Nube»:
  - **Ordenador** (enchufe del ordenador).
  - **Estufa 2 / brasero** (enchufe de la estufa 2 / brasero).

**Entidad ignorada:** `switch.salon_estufa_3_enchufe` es huérfana (aparece
como entidad y dispositivo borrados en el sistema): **no es un enchufe
físico activo** y se ignora por decisión del usuario. No la confundas con
los 2 enchufes reales de arriba.

No hay dispositivos con control local directo (no se usa `localtuya` ni
MQTT). Los 5 dispositivos siguen en el panel con su aviso «☁️ Nube», sin
excluirlos. Además del interruptor del asistente
(`input_boolean.asistente_completado`), el panel tiene el botón manual
`input_button.apagar_todo_lo_local` («Apagar todo lo local»), explicado
en el capítulo 8.

### T6, en pausa

Las **rutinas programadas de encendido y apagado de enchufes (T6) están
EN PAUSA** y no se pueden usar hoy. No están «fuera de alcance v1», sino
detenidas a la espera de decidir el horario de los 2 enchufes reales:
conviene **no programar el apagado del enchufe del PC** si controlas el
PC a distancia. La entidad huérfana `switch.salon_estufa_3_enchufe`
queda fuera de esa decisión.

> Fuentes de este capítulo: lista de nombres de `ha_config/`,
> `docker-compose.yml`, `MEMORY.md` (estado actual, decisiones,
> aprendizajes y próximos pasos),
> `specs/007-home-assistant-domotico/spec.md`,
> `specs/007-home-assistant-domotico/guia-integraciones.md`,
> `specs/007-home-assistant-domotico/notas-instalacion.md` y
> `specs/007-home-assistant-domotico/tasks.md` (T7).

---

<a id="cap-8"></a>
## 8. Modo local y sin Internet

«Modo local» significa usar Home Assistant **solo con la red de casa**
(Wi-Fi o cable del router), sin que el PC tenga acceso a Internet. El
panel sigue abriéndose mientras el PC esté encendido y Docker Desktop
esté en marcha (capítulo 4); no depende de Tailscale ni de Funnel.

### Qué funciona sin Internet

- **El panel local**: `http://localhost:8123` en el propio PC y
  `http://<IP-local>:8123` desde el móvil Android, la tablet Huawei u
  otro dispositivo conectado a **la misma Wi-Fi**. (Ejemplo de hoy:
  `http://192.168.1.18:8123`; comprueba siempre la IP con `ipconfig`,
  ver capítulo 5.)
- **El botón manual «Apagar todo lo local»**: está en los paneles
  «Inicio guiado» y «Panel principal» y se puede pulsar sin Internet.

### Qué queda fuera sin Internet

**Hoy los 5 dispositivos activos (3 luces y 2 enchufes) son solo-nube**
(«☁️ Nube»): el mando pasa por la nube del fabricante y necesita
Internet. Si se corta Internet o falla la nube del fabricante, estos 5
dispositivos **no responderán** desde el panel, pero **siguen a la
vista** con su aviso «☁️ Nube»: no se excluyen ni aparecen errores
técnicos rojos.

**Hoy no hay ningún dispositivo con control local directo** (no se usa
`localtuya` ni MQTT). Por eso, sin Internet el panel se abre y se puede
consultar, pero **no se puede mandar a ninguno de los 5 dispositivos**.

### Cómo se usa «Apagar todo lo local»

1. Abre el panel local (sin necesidad de Internet).
2. En «Inicio guiado» o en «Panel principal», busca el botón
   **«Apagar todo lo local»**
   (`input_button.apagar_todo_lo_local`).
3. Púlsalo **solo cuando quieras apagar de una vez** los dispositivos
   con control local directo.

**Qué pasa hoy al pulsarlo:** como no hay dispositivos con control local
directo, el botón **avisa de esa situación y no apaga ningún
dispositivo**. Tampoco toca los dispositivos «☁️ Nube», que quedan tal
como estaban. La automatización manual está validada con
`hass --script check_config`.

El botón está pensado para, en una fase futura con dispositivos de
control local directo, apagar solo esos sin depender de las nubes de
Google Home, Smart Life ni SmartThings, avisando de los que no respondan
y sin bloquear la interfaz (RF-8 de la spec 007). **Hoy eso todavía no
ocurre**: no hay dispositivos locales que apagar.

### Nunca hay apagado automático al arrancar

Por decisión documentada del usuario, **Home Assistant no apaga nada al
arrancar**. El apagado masivo solo ocurre si una persona pulsa el botón
manualmente. Así se evita que, tras un corte de luz nocturno, se apaguen
todas las luces al volver el sistema. Tampoco `iniciar-todo.bat` ni
`parar-todo.bat` apagan dispositivos domóticos (capítulo 4).

### Nota para una prueba sin Internet

**No cortes el Internet del PC mientras lo estés controlando a
distancia**: podrías perder el acceso remoto. La prueba real sin
Internet de RF-8 queda pendiente de coordinar para cuando haya
dispositivos con control local directo o se tenga acceso físico o remoto
asegurado.

> Fuentes de este capítulo: `MEMORY.md` (estado actual, decisiones y
> próximos pasos), `specs/007-home-assistant-domotico/spec.md` (RF-7,
> RF-8 y criterios 11 y 12),
> `specs/007-home-assistant-domotico/notas-instalacion.md` (apartados 6 y
> 7), `iniciar-todo.bat`, `parar-todo.bat`.

---

<a id="cap-9"></a>
## 9. Seguridad y secretos

Esta es la parte más importante para no dejar claves sueltas. Un **secreto**
es cualquier contraseña, token o dato de acceso que permite entrar a una
cuenta o a un servicio: si se publica, otra persona podría manejar tu casa o
tus cuentas.

### Dónde viven las claves

Aquí solo se enumeran los **nombres**; nunca se abre ni se pega su contenido
en este documento ni en el chat:

| Archivo | Qué guarda | Estado en git |
|---|---|---|
| `ha_config/secrets.yaml` | Claves usadas por la configuración de Home Assistant. | Ignorado (no sube). |
| `ha_config/SERVICE_ACCOUNT.json` | Credencial JSON de la cuenta de servicio de Google Cloud que usa la integración `Google Assistant` (Opción A), cargada desde `configuration.yaml` con `!include`. | Ignorado (no sube). |
| `.env.local` | Claves del entorno de trabajo del proyecto (por ejemplo, un token de GitHub o claves de API auxiliares). | Ignorado (no sube). |

Además:

- **La clave de acceso de Home Assistant** (del usuario principal) se crea en
  la propia interfaz durante la puesta en marcha y se introduce a mano cada
  vez que caduca la sesión. No se guarda en ningún archivo del repo.
- **Las contraseñas de Google y de Smart Life/Tuya** se introducen en la
  interfaz de Home Assistant al configurar cada integración; tampoco se
  guardan en el repo ni se escriben en el chat.
- **`.env.example`** es una **plantilla sin secretos**: sirve para ver qué
  nombres de claves existen. Para usarla, se copia como `.env.local` y se
  rellena a mano; la plantilla no contiene valores reales. La clave de tu
  asistente de IA no va ahí (ya está configurada una sola vez a nivel global
  en tu carpeta de usuario), y el token de GitHub que lee OpenCode tiene que
  estar en las **variables de entorno del sistema o de la sesión** antes de
  lanzar OpenCode, no solo guardado en `.env.local`.

### La regla de oro

1. **Ninguna clave en el repo, en `BIBLIA.md` ni en el chat.** Ni
   contraseñas, ni tokens, ni claves de API, ni el contenido de
   `secrets.yaml`, `.env.local` o `SERVICE_ACCOUNT.json`, ni el
   `client_secret` de Google.
2. Si pides ayuda, describe el problema **sin pegar el valor** (por ejemplo:
   «la integración da error de autenticación», nunca la clave).
3. Si aparece por error una clave en un archivo que git rastrea, **avisa y
   muévela** a un archivo ignorado antes de hacer un commit.
4. Nada se publica fuera del repo sin la aprobación explícita del usuario
   (principio 7 de `docs/constitution.md`).

### Por qué no suben a git

El archivo `.gitignore` excluye `ha_config/`, `.env.local`, `.env*.local` y
`.env`, de modo que git **ignora** esas rutas y no las incluye en los commits.
Por eso esta biblia puede nombrar los archivos sin exponer nada: las claves y
la configuración real quedan en local, y el repo solo guarda documentación y
scripts.

### La clave de Home Assistant y la protección del acceso remoto

- Entrar al panel, tanto en casa como por Tailscale o por la URL pública de
  Funnel, exige el **usuario principal y su clave de Home Assistant**. Esa
  autenticación protege el acceso remoto; no la desactives ni la sustituyas.
- La IP de Tailscale (`100.98.221.17` en el ejemplo de hoy) pertenece solo a
  la **red privada** de Tailscale y no se expone a Internet público. La URL
  HTTPS pública de Funnel (`https://pc.tail5d1127.ts.net` en el ejemplo de
  hoy) sí se puede abrir desde Internet, pero está protegida por la clave de
  Home Assistant.
- No compartas la URL pública ni la IP de Tailscale con desconocidos: aunque
  por sí solas no sean secretos, son la puerta de entrada a tu casa.
- Si al entrar aparece «Login attempt failed», comprueba usuario y clave
  antes de cambiar ningún ajuste (ver capítulo 10).

> Fuentes de este capítulo: `docs/constitution.md` (principio 7),
> `AGENTS.md`/`CLAUDE.md` (regla de secretos), `.gitignore`, `.env.example`,
> `README.md`, `LEEME-PRIMERO.txt`, `CHANGELOG.md`, `MEMORY.md`,
> `specs/007-home-assistant-domotico/spec.md` (dudas resueltas),
> `specs/007-home-assistant-domotico/notas-instalacion.md` (apartado 9) y
> `specs/007-home-assistant-domotico/guia-integraciones.md` (paso 0).

---

<a id="cap-10"></a>
## 10. Mantenimiento y problemas comunes

### Comprobaciones de rutina

1. **Tras tocar cualquier YAML de Home Assistant** (`configuration.yaml`,
   `automations.yaml`, `scenes.yaml`, `scripts.yaml` o los archivos de
   `dashboards/`), valida siempre la configuración en PowerShell:

   ```powershell
   docker exec homeassistant hass --script check_config -c /config
   ```

   **Por qué no basta con que el YAML «se lea bien»:** un archivo puede ser
   sintácticamente válido y, aun así, dejar una automatización deshabilitada.
   Este comando es la puerta de verificación del proyecto (principio 3 de
   `docs/constitution.md`). Leer esta biblia no cambia ningún YAML de HA, así
   que no hace falta ejecutarlo solo por leer la biblia.
2. **Para mirar el entorno del PC** (solo lee: no instala ni cambia nada):

   ```powershell
   .\scripts\comprobar-entorno.ps1
   ```

   Comprueba Node.js, npm, Git, VS Code y OpenCode, y marca Google Cloud CLI
   como opcional. Si falta algo, indica cómo instalarlo y recomienda abrir
   una terminal **nueva** de PowerShell antes de seguir.
3. **Pruebas del proyecto**: `node --test` es el comando de prueba del proyecto usado en la verificación; las pruebas en PowerShell están en la carpeta
   `tests/` (por ejemplo `tests/T5-proces-005.ps1`, heredada de la plantilla
   base). Nunca modifiques ni borres una prueba para que «salga verde».

### Fallos frecuentes y qué hacer

| Síntoma | Causa habitual | Qué hacer |
|---|---|---|
| Tras reiniciar Windows o un corte de luz, el panel no abre | **Docker Desktop no se autoarranca** por decisión del usuario; el contenedor solo se levanta solo *dentro* de Docker (`restart: unless-stopped`). | Inicia Docker Desktop a distancia (o desde el menú Inicio) y ejecuta `iniciar-todo.bat`. No se promete disponibilidad antes de eso. |
| `iniciar-todo.bat` avisa de que Docker no arranca | Docker Desktop tardó más de 90 segundos o no responde `docker info`. | Comprueba que Docker Desktop esté instalado y en marcha (icono de la ballena en la bandeja del sistema) y vuelve a ejecutar el `.bat` como Administrador. |
| El panel local no responde en `http://localhost:8123` | Home Assistant todavía está arrancando o el contenedor no está `Up`. | Espera unos minutos la primera vez; comprueba con `docker ps` que aparece `homeassistant` y `Up`, y abre `http://localhost:8123` en el navegador (o prueba `Invoke-WebRequest`). Si sigue fallando, mira `ha_config/home-assistant.log`. |
| Has parado todo con `parar-todo.bat` y te preocupa haber apagado luces o borrado datos | Es un paro **manual** y forzoso de Docker Desktop y Tailscale (`taskkill /F`), pero `docker compose down` va **sin `-v`**. | **No se apaga ningún dispositivo domótico y no se borra `ha_config/`.** Para volver, ejecuta `iniciar-todo.bat`. (Las notas antiguas hablaban de cierre «amable»; manda el script actual y `MEMORY.md`.) |
| Después de editar YAML, una automatización no se lanza | Un YAML válido puede dejar una automatización deshabilitada. | Ejecuta `docker exec homeassistant hass --script check_config -c /config` y corrige lo que señale antes de darlo por terminado. |
| Al abrir la URL pública de Funnel aparece `400 Bad Request` | En esta versión de HA el bloque `http:` del YAML está migrado y se ignora: `external_url` por sí solo no elimina el error. | En la IU ve a **Ajustes → Sistema → Red → Servidor HTTP → Proxy inverso**, activa **Confiar en X-Forwarded-For**, añade `172.18.0.1/32` en **Proxies de confianza** y pulsa **Guardar** (HA se reinicia). Con esos ajustes las 4 URLs devuelven `200 OK`. |
| En el móvil aparece «Login attempt failed» | Casi siempre es una **sesión caducada**, no un fallo del proxy inverso. | Vuelve a entrar con tu usuario principal y tu clave de Home Assistant. |
| Google Home dejó de controlar dispositivos | Tailscale Funnel está desactivado (lo apaga `parar-todo.bat`) o falta aprobarlo la primera vez. | Comprueba `tailscale funnel status` y ejecuta `iniciar-todo.bat` (o `tailscale funnel --bg 8123` con permisos de Administrador). La primera vez hay que aprobar Funnel en la consola web de Tailscale. |
| La integración de Smart Life/Tuya pide volver a aceptar términos | Re-autenticación de la cuenta Tuya/IoT tras una recarga. | Inicia sesión en `iot.tuya.com`, acepta las condiciones, reinicia Home Assistant y vuelve a configurar la integración. |
| Al escribir un texto en español en una tarjeta del panel sale `mapping values are not allowed here` | Un texto con dos puntos (`:`) o comillas sin proteger dentro del YAML de Lovelace. | Escribe el texto en un bloque con `content: |`, valida con `check_config` y reinicia HA. |
| Al abrir un archivo `.md` dejan de aparecer los comandos `/sdd-*` en OpenCode | El archivo se guardó en UTF-8 **con BOM** (una marca invisible al principio que rompe el encabezado `---`). | Guarda los `.md` en **UTF-8 sin BOM**. En los `.bat`, dejamos los mensajes sin tildes ni `ñ` para que se lean bien con la página de códigos de `cmd.exe`. |

### Si vas a mantener el proyecto

- Todo cambio en la configuración de HA pasa por el comando `check_config` de
  arriba y por los tests del proyecto antes de darlo por hecho (principios 3
  y 4 de `docs/constitution.md`).
- Cuando cambien el estado o las decisiones, actualiza `MEMORY.md` y esta
  biblia en el mismo ciclo de trabajo (ver capítulo 12).

> Fuentes de este capítulo: `AGENTS.md`/`CLAUDE.md` («Comandos útiles» y
> aprendizajes), `docs/constitution.md` (principios 3 y 4), `MEMORY.md`
> (aprendizajes y errores a evitar), `scripts/comprobar-entorno.ps1`,
> `tests/`, `iniciar-todo.bat`, `parar-todo.bat`,
> `specs/007-home-assistant-domotico/notas-instalacion.md` (apartados 5, 6, 9
> y 10), `specs/007-home-assistant-domotico/guia-integraciones.md` (paso 2 y
> nota de re-autenticación) y `specs/007-home-assistant-domotico/tasks.md`.

---

<a id="cap-11"></a>
## 11. Glosario

Cada término técnico que aparece en esta biblia se explica aquí en una frase,
para que puedas leerla entera sin buscar fuera.

### A–C

- **`--bg`**: opción de `tailscale funnel` que deja el túnel activo en segundo plano aunque se cierre la ventana de PowerShell.
- **`-v` (en `docker compose down`)**: opción que **no** se usa en este proyecto, porque borraría los volúmenes y los datos guardados.
- **`172.18.0.1/32`**: dirección de red que se añade en «Proxies de confianza» del proxy inverso para que Home Assistant acepte las peticiones de Funnel.
- **`200 OK` / `400 Bad Request`**: respuestas de una página web; `200 OK` significa «todo bien» y `400 Bad Request` que el servidor rechazó la petición por cómo llegaba.
- **`443` / `8123`**: números de puerto; `8123` es la puerta local de Home Assistant y `443` la puerta HTTPS pública que usa Funnel.
- **`/config`**: carpeta dentro del contenedor donde Home Assistant lee su configuración, enlazada con `ha_config/` del PC.
- **`/sdd-*`**: comandos de OpenCode para el flujo SDD (spec, clarify, plan, tasks, implement, validate, estado), que requieren archivos `.md` en UTF-8 sin BOM.
- **`.bat`**: archivo de Windows con órdenes que se ejecutan al hacer doble clic (aquí, para arrancar o parar todo).
- **`.env.example`**: plantilla sin secretos que muestra los nombres de las claves del entorno de trabajo.
- **`.env.local`**: archivo local ignorado por git donde se guardan las claves del entorno de trabajo.
- **`.env*.local`**: patrón de `.gitignore` que ignora cualquier archivo local de claves cuyo nombre termine en `.local`.
- **`.gitignore`**: lista de rutas que git ignora y nunca sube al repositorio.
- **`!include`**: instrucción de YAML que carga otro archivo (aquí, la credencial de Google desde `SERVICE_ACCOUNT.json`) sin pegar su contenido en el YAML.
- **Account Linking**: paso en el que Google Home se vincula con Home Assistant mediante las URLs públicas de Funnel.
- **adaptador de Ethernet / Ethernet**: conexión por cable de red del PC, donde se lee la dirección IPv4 con `ipconfig`.
- **Administrador (permisos de)**: autorización alta de Windows que piden los `.bat` y Funnel para arrancar o detener servicios del sistema.
- **agente de IA**: programa que ayuda a redactar specs, documentación o código siguiendo las reglas del proyecto; en OpenCode son `coordinator` (atiende a la persona y delega), `planner` (planifica), `implementer` (hace una tarea, tests primero) y `reviewer` (revisa la entrega).
- **API (Application Programming Interface)**: forma en que dos programas se comunican; la API de desarrollador de SmartThings exige un plan de pago no disponible en España.
- **archivos internos de `ha_config/`**: carpetas y archivos (`.storage/`, `.cache/`, `.cloud/`, `blueprints/`, `tts/`, `www/`, `.HA_VERSION`, `.ha_run.lock`) donde HA guarda usuarios, integraciones, caché, nube, plantillas, voz, archivos web, versión y marca de ejecución, y que no se editan a mano.
- **autenticación / re-autenticación**: comprobación de identidad antes de entrar (con usuario y clave o con un token), y repetición de ese paso cuando un servicio lo vuelve a pedir.
- **automatización**: regla que lanza acciones por sí sola o al pulsar un botón, sin manejar cada dispositivo uno a uno.
- **BOM**: marca invisible (*Byte Order Mark*) al principio de un archivo de texto que, en Windows, puede romper los comandos `/sdd-*` si se guarda con ella.
- **bandeja del sistema**: zona abajo a la derecha de Windows donde aparecen los iconos de Docker Desktop y Tailscale.
- **base de datos (`home-assistant_v2.db`)**: archivo donde Home Assistant guarda estados e historial.
- **BIBLIA.md**: este documento único en la raíz del proyecto, que reúne toda la documentación real y se lee sin Internet ni otros archivos.
- **caché**: datos guardados temporalmente para que el programa trabaje más rápido.
- **`client_secret`**: secreto de una aplicación (por ejemplo, la de Google) que nunca se comparte ni se escribe en el repo.
- **código abierto**: programa cuyo código puede consultarse y usarse libremente, como Home Assistant.
- **`com.docker.backend.exe`**: proceso en segundo plano de Docker Desktop que hay que cerrar también para que no quede el icono en la bandeja del sistema.
- **commit**: paquete de cambios guardado en el historial de git con un mensaje corto.
- **comandos `tailscale ...`**: órdenes de PowerShell para gestionar la red privada (`tailscale status` muestra la IP, `tailscale up --unattended` conecta la sesión sin interacción, `tailscale down` desconecta el túnel, `tailscale funnel status` consulta Funnel, `tailscale funnel --bg 8123` lo activa en segundo plano y `tailscale funnel --https=443 off` lo apaga).
- **`configuration.yaml`**: archivo principal de configuración de Home Assistant, donde se declaran integraciones y paneles.
- **constitución (`docs/constitution.md`)**: documento con los siete principios que mandan sobre todo el proyecto (simplicidad, la spec manda, configuración verificada, tests como puerta, datos del usuario, español y seguridad antes que publicación).
- **`content: |`**: forma de escribir un texto multilínea en YAML para que los dos puntos (`:`) del español no rompan el archivo.
- **contenedor**: «cajita» aislada donde corre un programa sin tocar el resto del ordenador; se crea a partir de una imagen.
- **control local directo**: mando de un dispositivo por la red de casa sin pasar por la nube del fabricante, de modo que puede funcionar sin Internet.
- **control por nube / dispositivo solo-nube**: mando que pasa por los servidores del fabricante y necesita Internet; en el panel se marca con «☁️ Nube».
- **cuenta de servicio**: identidad de un programa (no de una persona) usada para que Home Assistant hable con Google Cloud; su credencial vive en `SERVICE_ACCOUNT.json`.
- **cuenta Tuya/IoT**: cuenta con la que se conecta la integración de Smart Life / Tuya.

### D–G

- **`dashboards/` / `inicio-guiado.yaml` / `panel-principal.yaml`**: carpeta y archivos YAML de los paneles del proyecto; «Inicio guiado» y «Panel principal» contienen el asistente y el botón «Apagar todo lo local».
- **`docker compose up -d` / `docker compose down`**: órdenes para levantar el contenedor en segundo plano o pararlo sin borrar datos (el `down` va sin `-v`).
- **`docker exec homeassistant hass --script check_config -c /config`**: orden que valida toda la configuración YAML de Home Assistant dentro del contenedor.
- **`docker info` / `docker ps`**: órdenes que comprueban si el motor de Docker responde y si el contenedor `homeassistant` está `Up` (en marcha).
- **Docker / Docker Desktop**: Docker ejecuta y gestiona contenedores; Docker Desktop es la aplicación de Windows que lo mantiene en marcha y **no se autoarranca** en este proyecto.
- **documentos de referencia del repo**: `README.md`, `LEEME-PRIMERO.txt`, `CHANGELOG.md`, `AGENTS.md`, `CLAUDE.md`, `docs/constitution.md` y `specs/`, que amplían o registran el historial del proyecto.
- **domótica**: conjunto de dispositivos de casa (aquí, luces y enchufes) que se pueden vigilar y manejar desde un panel.
- **entidad**: cada elemento que Home Assistant conoce (una luz, un enchufe, un botón o un interruptor) y tiene un nombre técnico; los prefijos `switch.` (enchufe o interruptor), `input_boolean.` (interruptor del panel) e `input_button.` (botón del panel) indican su tipo.
- **entidad huérfana**: resto de un dispositivo ya borrado en el sistema, como `switch.salon_estufa_3_enchufe`, que no es un enchufe físico activo y se ignora.
- **entorno del sistema o de la sesión**: datos de configuración que Windows entrega a los programas al abrirlos (por ejemplo, el token que lee OpenCode), separados de los archivos del repo.
- **escena**: grupo de acciones predefinidas que se lanzan a la vez; en v1 no se usan escenas maestras.
- **Estufa 2 / brasero**: nombre legible de uno de los 2 enchufes reales del proyecto, marcado «☁️ Nube».
- **`Europe/Madrid`**: zona horaria de España configurada en `docker-compose.yml`.
- **external_url**: ajuste de `configuration.yaml` que indica la URL pública; por sí solo no elimina el error `400 Bad Request`.
- **Funnel (Tailscale Funnel)**: túnel adicional de Tailscale con URL HTTPS pública (puerto 443 → `localhost:8123`) para que Google Home alcance Home Assistant.
- **git**: sistema que guarda el historial de cambios del proyecto; los archivos ignorados no entran en él.
- **Google Assistant / Google Cloud / Google Home**: la integración oficial `Google Assistant` (Opción A) conecta Home Assistant con Google Home mediante un proyecto de Google Cloud y una cuenta de servicio, sin cuota mensual.
- **google_assistant:**: bloque de `configuration.yaml` que activa esa integración con Google Home.

### H–M

- **`ha_config/`**: carpeta del proyecto donde viven la configuración, los datos y las claves de Home Assistant; está enlazada con `/config` e ignorada por git.
- **`ha_config/home-assistant.log` / `home-assistant.log.1`**: registros de actividad de Home Assistant donde buscar la causa de un fallo.
- **`ha_config/secrets.yaml`**: archivo ignorado por git donde se guardan las claves usadas por la configuración de Home Assistant; nunca se muestra su contenido.
- **Google Cloud CLI (`gcloud`)**: herramienta de línea de comandos de Google Cloud, marcada como opcional por `comprobar-entorno.ps1`.
- **hardware**: los aparatos físicos, como luces, enchufes o el propio PC.
- **harness**: conjunto de reglas, agentes, skills y scripts que acompañan el trabajo con IA en el repo (no hace falta conocerlo para usar la domótica).
- **`homeassistant`**: nombre del contenedor y del servicio definido en `docker-compose.yml`.
- **HTTP / Servidor HTTP**: protocolo con el que el navegador habla con el panel; *Servidor HTTP* es el apartado de la interfaz de HA donde se ajusta el proxy inverso.
- **HTTPS**: versión segura de la web (con candado) que cifra la conexión; la usa la URL pública de Funnel.
- **imagen**: paquete listo para usar del que Docker crea un contenedor; aquí `homeassistant/home-assistant:stable`.
- **`iniciar-todo.bat` / `parar-todo.bat`**: los dos scripts manuales de la raíz que arrancan y paran Docker Desktop, el contenedor y Tailscale, sin apagar dispositivos ni borrar datos.
- **interfaz (IU) / interfaz responsive**: pantallas y botones con los que interactúas en el navegador o la app, diseñados para adaptarse a móvil, tablet y PC.
- **`Invoke-WebRequest`**: comando de PowerShell que pide una dirección web para comprobar si responde (por ejemplo, `200 OK`).
- **`iot.tuya.com`**: web oficial de Tuya IoT donde se aceptan los términos si la integración pide re-autenticación.
- **input_boolean.asistente_completado**: interruptor del panel («He completado el asistente») que muestra u oculta las tarjetas avanzadas.
- **input_button.apagar_todo_lo_local**: botón manual «Apagar todo lo local», disponible en la red local sin Internet.
- **integración**: módulo que conecta Home Assistant con una plataforma externa (Google Assistant, Smart Life / Tuya) para traer sus dispositivos al panel.
- **inventario local vs. nube**: listado obligatorio del asistente que indica para cada dispositivo si se manda en local directo o por la nube del fabricante.
- **IP / dirección IP / IPv4 / IP local / IP de Tailscale**: número que identifica un ordenador en una red; la IP local lo identifica dentro de casa (`ipconfig`) y la IP de Tailscale dentro de la red privada de Tailscale (`tailscale status`).
- **ipconfig**: comando de PowerShell que muestra la dirección IPv4 del PC en la red local.
- **JSON**: formato de texto estructurado en el que Google entrega la credencial de la cuenta de servicio (`SERVICE_ACCOUNT.json`).
- **localtuya / MQTT**: vías habituales para controlar dispositivos en local directo; **hoy no se usan** en este proyecto.
- **`localhost`**: nombre que significa «este mismo ordenador»; `http://localhost:8123` abre el panel en el PC donde corre Home Assistant.
- **Lovelace / `lovelace.dashboards`**: sistema de paneles de Home Assistant y lista de paneles declarada en `configuration.yaml` (aquí, «Inicio guiado» y «Panel principal»), configurada en YAML.
- **«Login attempt failed»**: aviso que suele significar que la **sesión caducó** y hay que volver a entrar con usuario y clave.
- **mapping values are not allowed here**: error de YAML que aparece cuando un texto con dos puntos (`:`) no está protegido; se resuelve con `content: |`.
- **MCP**: conexión que permite a un agente de IA usar herramientas externas (por ejemplo, GitHub o el navegador).
- **MEMORY.md**: memoria entre sesiones con el estado actual, las decisiones y los errores a evitar; manda si dos fuentes discrepan y se actualiza al terminar cada tarea.
- **modo local**: uso de Home Assistant apoyándose solo en la red de casa, sin depender de Internet.

### N–R

- **navegador**: programa del PC, móvil o tablet (Chrome, Edge, etc.) donde se abre la página web del panel.
- **Nabu Casa**: servicio de acceso remoto de pago de Home Assistant; **no se usa** en este proyecto.
- **nube**: servidores de Internet del fabricante (Google, Tuya) por los que pasa el mando de los dispositivos solo-nube.
- **Node.js / `node --test`**: entorno que ejecuta JavaScript en el PC y comando con el que se corren las pruebas del proyecto.
- **npm / Git / VS Code / OpenCode / Claude Code**: herramientas de desarrollo comprobadas por `comprobar-entorno.ps1`; OpenCode lee `AGENTS.md` y Claude Code lee `CLAUDE.md`.
- **Opción A**: decisión del usuario de integrar Google Home con la integración oficial `Google Assistant`, un proyecto de Google Cloud y una cuenta de servicio, sin cuota mensual.
- **Ordenador**: nombre legible de uno de los 2 enchufes reales del proyecto, marcado «☁️ Nube».
- **panel (*dashboard*)**: página web única desde la que se ven y controlan todas las luces y enchufes (en este proyecto, «Inicio guiado» y «Panel principal»).
- **página de códigos**: forma en que `cmd.exe` interpreta caracteres; por eso los mensajes de los `.bat` van sin tildes ni `ñ`.
- **permisos de Administrador**: ver nota «Administrador (permisos de)».
- **plan (`plan.md`)**: documento que decide cómo se hará una spec antes de tocar nada.
- **proxy inverso**: ajuste de la interfaz de Home Assistant que le permite aceptar peticiones llegadas desde fuera por Funnel; se activa con **Confiar en X-Forwarded-For** y `172.18.0.1/32` en **Proxies de confianza**.
- **PowerShell**: consola de Windows donde se escriben los comandos (`ipconfig`, `tailscale status`, `docker ...`).
- **puerto**: «puerta» numerada de un ordenador por la que entra un servicio; Home Assistant escucha en el `8123` y Funnel usa el `443`.
- **RF / RNF**: requisitos funcionales y no funcionales de una spec (por ejemplo, RF-8 es el botón manual sin Internet).
- **`restart: unless-stopped`**: ajuste de `docker-compose.yml` por el que el contenedor se levanta solo y vuelve a arrancar si se cae, **siempre que Docker Desktop esté en marcha**.
- **router**: aparato de casa que reparte la conexión a Internet y asigna las IPs locales.
- **`scenes.yaml` / `scripts.yaml`**: archivos de escenas y scripts de Home Assistant; en v1 no se usan escenas maestras.
- **servicio / proceso de Windows**: programa que corre en segundo plano (como Docker o `tailscaled.exe`) y que los `.bat` arrancan o detienen.
- **SERVICE_ACCOUNT.json**: credencial JSON de la cuenta de servicio de Google Cloud, guardada en `ha_config/` e ignorada por git; nunca se comparte.
- **script**: secuencia de órdenes; puede ser un archivo `.bat` de Windows o un bloque de acciones en `scripts.yaml` de Home Assistant.
- **SDD**: flujo de trabajo del proyecto: spec → plan → tareas → implementación → validación, con parada de aprobación del usuario.
- **secreto / clave / token**: dato confidencial (contraseña, token o credencial) que da acceso a una cuenta o servicio y nunca se escribe en el repo ni en el chat.
- **sesión**: periodo de acceso tras entrar con usuario y clave; al caducar, el panel vuelve a pedirlos.
- **spec**: documento (`specs/NNN-nombre/spec.md`) que define qué se va a hacer y por qué; «la spec manda»: nada se implementa fuera de ella.
- **URL**: dirección de una página en Internet o en la red local, como `http://localhost:8123`.
- **`switch.salon_estufa_3_enchufe`**: entidad huérfana (borrada) que no corresponde a un enchufe físico activo y se ignora por decisión del usuario.

### S–Z

- **Smart Life / Tuya / SmartThings**: plataformas de dispositivos; las dos primeras están integradas en v1, mientras SmartThings queda pendiente por su plan de pago no disponible en España.
- **tarjetas avanzadas**: bloques extra del panel que se muestran u ocultan según el interruptor «He completado el asistente».
- **T6**: tarea **EN PAUSA** de la spec 007 para programar horarios de encendido y apagado de enchufes; hoy no está disponible.
- **Tailscale / VPN / túnel**: VPN privada y sin cuota que conecta solo tus dispositivos con sesión iniciada; es el acceso remoto por defecto y crea un túnel cifrado hasta el PC de casa.
- **`taskkill /F /IM` / `net stop Tailscale` / `tailscaled.exe`**: orden de Windows que cierra a la fuerza un proceso por su nombre, orden que detiene el servicio y proceso en segundo plano de Tailscale, usados por `parar-todo.bat` para no dejar restos.
- **`tests/`**: carpeta de pruebas del proyecto en PowerShell (por ejemplo `tests/T5-proces-005.ps1`).
- **UTF-8 / UTF-8 sin BOM**: codificación de caracteres que permite tildes y `ñ`; «sin BOM» significa sin la marca invisible que rompe los comandos `/sdd-*`.
- **variable de entorno**: dato de configuración que el sistema entrega a un programa al arrancar, en lugar de guardarlo en un archivo del repo.
- **volumen**: carpeta conservada por Docker al parar el contenedor; aquí `./ha_config` se enlaza con `/config`.
- **Wi-Fi / red local**: red inalámbrica de casa a la que se conectan PC, móvil y tablet; la red local no necesita Internet para abrir el panel.
- **X-Forwarded-For**: dato que indica la IP real de quien entra por un proxy inverso; activar **Confiar en X-Forwarded-For** permite que Home Assistant acepte las peticiones de Funnel.
- **YAML**: formato de archivo de texto con sangrías (`configuration.yaml`, `automations.yaml`, paneles) usado para configurar Home Assistant.

> Fuentes de este capítulo: todos los capítulos anteriores de esta biblia y
> las fuentes citadas en cada uno.

---

<a id="cap-12"></a>
## 12. Cómo se trabaja con IA

Esta biblia sirve para **usar** la domótica sin ayuda. Si más adelante quieres
pedir cambios con una inteligencia artificial, este es el resumen del modo de
trabajo del proyecto (los detalles están en `AGENTS.md` / `CLAUDE.md` y en
`docs/constitution.md`, que no se reproducen aquí).

### Reglas que manda el proyecto

- **La spec manda**: antes de cambiar nada se escribe qué se va a hacer y el
  usuario lo aprueba. Si falta una decisión, se para y se pregunta; no se
  improvisa una solución distinta.
- **Un paso a la vez**: se trabaja en una sola tarea, con los tests primero
  (en rojo) y luego el código, hasta dejarlos en verde. La configuración de HA
  se valida con `check_config`.
- **Simplicidad primero y texto en español**: un solo archivo y sin
  dependencias extra; código en inglés, interfaz y documentación en español
  sencillo.
- **Seguridad antes que publicación**: ninguna clave en el repo ni en el chat,
  y nada se publica fuera del repo sin aprobación del usuario.

### Flujo SDD (resumido)

1. **Spec** (`/sdd-spec`): se describe el objetivo, los requisitos y qué queda
   fuera de alcance; el usuario la aprueba.
2. **Clarify** (`/sdd-clarify`): se resuelven las dudas antes de planificar.
3. **Plan** (`/sdd-plan`): se decide cómo se hará y cómo se verificará.
4. **Tasks** (`/sdd-tasks`): se divide en tareas pequeñas y numeradas (T1, T2…).
5. **Implement** (`/sdd-implement`): se ejecuta **una tarea cada vez**, con
   parada para pedir confirmación antes de crear o cambiar archivos («sí,
   hazlo»).
6. **Validate** (`/sdd-validate`): se revisa que todo cumpla la spec y los
   tests estén en verde.
7. **Status** (`/sdd-status`): se consulta el estado del trabajo.

### Los agentes y la memoria

- En OpenCode, el agente **`coordinator`** es con el que habla la persona y
  delega en los subagentes: **`planner`** (prepara spec, plan y tareas),
  **`implementer`** (implementa una sola tarea, tests primero) y
  **`reviewer`** (revisa la entrega). Los subagentes no ven la conversación
  anterior, así que reciben el contexto completo en cada llamada.
- **`MEMORY.md`** es la memoria entre sesiones: se lee al empezar y se
  actualiza al terminar cada tarea con el estado actual, las decisiones
  importantes (con su porqué) y los errores a evitar, sin datos sensibles.
  **Si dos fuentes discrepan, `MEMORY.md` manda.**
- Los commits son cortos, limpios y van solo a nombre del usuario, sin
  líneas de atribución automática.

### Documentos de referencia

`CHANGELOG.md` guarda el historial de versiones; `AGENTS.md` y `CLAUDE.md`
contienen las mismas reglas de trabajo (los leen OpenCode y Claude Code
respectivamente); `docs/constitution.md` recoge los principios que mandan
sobre todo lo demás. No hace falta abrirlos para usar la domótica ni para
entender esta biblia.

### Cómo mantener esta biblia al día

Cuando cambie el estado o las decisiones registradas en `MEMORY.md` (por
ejemplo, si se resuelve T6 o aparecen dispositivos con control local
directo), se actualiza **en el mismo ciclo de trabajo** la parte
correspondiente de `BIBLIA.md`; `MEMORY.md` manda ante cualquier
discrepancia. Así esta biblia sigue siendo un documento único, autocontenido,
en español y fiel a lo real, sin publicarse fuera del repo sin aprobación.

> Fuentes de este capítulo: `AGENTS.md` / `CLAUDE.md`, `docs/constitution.md`,
> `CHANGELOG.md`, `MEMORY.md`, `README.md`, `LEEME-PRIMERO.txt` y
> `specs/008-biblia-documentacion/spec.md` (RNF-2, RNF-3 y RNF-4).
