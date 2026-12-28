# Notas de instalación — Home Assistant en Docker (T2 del plan 007)

Estas notas explican, paso a paso y en lenguaje sencillo, cómo se ha instalado
Home Assistant en este PC (Windows) con Docker, cómo arrancarlo y pararlo, y qué
ocurre si se va la luz.

## ¿Qué se ha instalado?

- **Home Assistant** corre dentro de un contenedor Docker llamado `homeassistant`,
  con la imagen oficial `homeassistant/home-assistant:stable`.
- Escucha en el puerto **8123** del PC. Se abre en `http://localhost:8123`.
- Sus datos (configuración, usuarios, integraciones…) se guardan en la carpeta
  `ha_config`, junto a `docker-compose.yml`, para que no se pierdan al reiniciar.
- Zona horaria: Europa/Madrid (`TZ=Europe/Madrid`).
- Archivo que lo define: `docker-compose.yml` (en la raíz del proyecto).

## 1. Arrancar Docker Desktop (tú lo haces, a distancia)

Docker Desktop **no se autoarranca al encender Windows** (así lo pediste para poder
controlarlo a distancia). Para arrancarlo tú mismo:

1. Conéctate a este PC a distancia o si estás delante, ve al menú Inicio.
2. Busca **Docker Desktop** y ábrelo (doble clic).
3. Espera a que el icono de la ballena de la bandeja del sistema (abajo a la derecha)
   deje de moverse y se quede fijo.
4. Docker Desktop ya está en marcha: en ese momento el contenedor de Home Assistant
   **se levanta solo** (ver apartado 4). No hace falta hacer nada más.

## 2. Parar Docker Desktop

1. Haz clic con el botón derecho en el icono de la ballena (bandeja del sistema).
2. Elige **Quit Docker Desktop**.
3. Al parar Docker Desktop se para también el contenedor de Home Assistant.

## 3. Arrancar y parar el contenedor de Home Assistant

Los comandos se escriben en PowerShell (menú Inicio → escribe «PowerShell»).
Primero ve a la carpeta del proyecto:

```powershell
cd D:\proyectos\HomeAssistant
```

- Arrancar el contenedor (si Docker Desktop ya está en marcha):

```powershell
docker compose up -d
```

- Parar el contenedor (se apaga Home Assistant, pero Docker Desktop sigue abierto):

```powershell
docker compose down
```

- Ver si está funcionando (debe aparecer `Up` y el nombre `homeassistant`):

```powershell
docker ps
```

También puedes hacerlo desde Docker Desktop sin comandos:

1. Abre Docker Desktop.
2. En el menú de la izquierda elige **Containers**.
3. Busca el contenedor `homeassistant` y pulsa ▶ (Iniciar) o â–  (Parar).

## 4. El contenedor se levanta solo dentro de Docker

El contenedor tiene `restart: unless-stopped`. Esto significa:

- Cuando Docker Desktop está en marcha, el contenedor de Home Assistant **se levanta
  solo**, sin que tengas que hacer nada. Si Home Assistant se cae solo (error, reinicio
  del PC con Docker abierto…), Docker lo vuelve a levantar automáticamente.
- **Docker Desktop NO se autoarranca con Windows**: mientras no lo inicies,
  Home Assistant no está disponible.

## 5. Comprobar que Home Assistant responde

1. Abre un navegador y ve a:

```
http://localhost:8123
```

2. Debe aparecer la pantalla de Home Assistant (primera configuración). Si no carga,
   espera unos minutos tras arrancar Docker Desktop (Home Assistant tarda un poco en
   arrancar la primera vez) y vuelve a intentarlo.
3. También puedes comprobarlo con PowerShell:

```powershell
Invoke-WebRequest -Uri "http://localhost:8123" -UseBasicParsing -TimeoutSec 15
```

Si responde `200 OK`, Home Assistant está listo.

## 6. Qué ocurre tras un corte de luz

- **Si se va la luz y el PC se apaga:** Home Assistant no estará disponible hasta que el
  PC vuelva a encenderse **y tú inicies Docker Desktop a distancia**. No se promete
  disponibilidad antes de eso.
- **Si el PC se reinicia solo al volver la corriente:** Docker Desktop sigue sin
  autoarrancar; igualmente hay que iniciarlo manualmente a distancia.
- **Dato informativo (no lo cambies sin consultar):** muchos PCs tienen en la BIOS/UEFI
  una opción «encender al volver la corriente» («Power On AC Power Loss» o similar) que
  hace que el PC se encienda solo cuando vuelve la luz. Si la activas, el PC arranca,
  pero Docker Desktop no; habría que iniciarlo a distancia igualmente. No activamos
  autocargues de Docker Desktop.
- Home Assistant en local solo necesita la red de casa y Docker Desktop en marcha
  (RF-7); los dispositivos que solo funcionan por la nube del fabricante seguirán
  dependiendo de Internet.

## 7. Comprobar acceso en red local / sin Internet

Home Assistant escucha en el puerto 8123 de todas las direcciones de red del PC.
Además de `http://localhost:8123`, se puede abrir desde otro dispositivo de la misma
Wi-Fi (móvil, tablet) usando la IP local del PC:

1. En el PC, abre PowerShell y escribe `ipconfig`. Busca la línea
   «Dirección IPv4» del adaptador de Ethernet (en este PC es `192.168.1.18`).
2. Desde el móvil o la tablet, conectado a la misma Wi-Fi, abre en el navegador:
   `http://192.168.1.18:8123`.
3. Si aparece el panel de Home Assistant, el acceso en red local funciona sin
   depender de Internet (siempre que Docker Desktop esté en marcha).

Configuración actual: no hay Nabu Casa; Google Home (Opción A) y Smart Life/Tuya están
integrados, y SmartThings queda pendiente para una fase posterior (v1 = Google Home +
Smart Life/Tuya).

**Para una prueba real sin Internet:** no cortes la conexión a Internet si estás
controlando este PC a distancia. Hazla cuando tengas acceso físico o remoto
asegurado, o pide ayuda para desconectar el router temporalmente. Lo importante es
que el panel de Home Assistant se abra usando la IP local (`192.168.1.18:8123`) y que
los dispositivos con control local directo respondan.

## 8. Acceso remoto con Tailscale (desde fuera de casa)

Tailscale está instalado y crea una red privada entre tus dispositivos. Cuando el
túnel está activo, el PC tiene una **IP de Tailscale** interna (por ejemplo
`100.x.x.x`). Esa IP es solo de la red privada de Tailscale y **no se expone a Internet
público**.

Para abrir Home Assistant desde fuera de casa:

1. Asegúrate de que Tailscale está instalado y con sesión iniciada en el dispositivo
   que usas (móvil Android, tablet Huawei u otro PC).
2. En este PC, abre PowerShell y ejecuta:
   ```powershell
   "C:\Program Files\Tailscale\tailscale.exe" status
   ```
   Anota la IP que aparece (ejemplo `100.98.221.17`).
3. Desde el navegador del otro dispositivo, escribe:
   `http://<IP-de-Tailscale-de-este-PC>:8123`
   (por ejemplo `http://100.98.221.17:8123`).
4. Si aparece el panel de Home Assistant, el acceso remoto funciona igual que en red
   local (RF-4).

Para parar o desconectar el túnel Tailscale en este PC:

- Desde PowerShell:
  ```powershell
  "C:\Program Files\Tailscale\tailscale.exe" down
  ```
- O desde el icono de Tailscale en la bandeja del sistema: elige «Desactivar» o «Salir».

Recuerda: el acceso remoto solo funciona mientras Docker Desktop y el contenedor de
Home Assistant estén en marcha. **Tailscale sigue siendo el acceso remoto privado
por defecto (RF-4); el túnel Funnel de la sección 9 es adicional y solo necesario
para Google Home.**

## 9. Tailscale Funnel para Google Home (URL HTTPS pública)

Tailscale Funnel es un túnel **adicional** al acceso privado por defecto de Tailscale (RF-4) y solo lo necesitas para que Google Home alcance las 3 URLs de Account Linking. La URL pública es `https://pc.tail5d1127.ts.net` y está protegida por la contraseña de Home Assistant.

1. **Estado actual:** El túnel Funnel ya está activo en segundo plano tras haber ejecutado `tailscale funnel --bg http://localhost:8123`. La URL pública es `https://pc.tail5d1127.ts.net`. Con la bandera `--bg` el túnel permanece activo aunque se cierre la ventana de PowerShell, mientras Tailscale funcione. Si aún no lo has hecho, ábrelo así para no depender de dejar una consola abierta.

2. **Primera vez (si aparece «Funnel is not enabled on your tailnet»).** Abre en el navegador el enlace que muestra el comando, inicia sesión en Tailscale, aprueba Funnel y repite el comando.

3. **Las 3 URLs exactas ya guardadas en Google.**
   - Authorization URL: `https://pc.tail5d1127.ts.net/auth/authorize`
   - Token URL: `https://pc.tail5d1127.ts.net/auth/token`
   - Cloud fulfillment URL: `https://pc.tail5d1127.ts.net/api/google_assistant`

4. **Cómo desactivarlo.** Ejecuta `tailscale funnel --https=443 off`. Recuerda: no compartas el JSON de la cuenta de servicio ni el `client_secret` de Google con nadie. Si cierras Funnel, Google Home dejará de controlar dispositivos.

5. **Nota sobre `external_url` y el bloque `http:`** En `configuration.yaml` está configurado `homeassistant.external_url: https://pc.tail5d1127.ts.net` para que Home Assistant sepa cuál es la URL pública. Sin embargo, por sí sola **no elimina** el error 400; hay que configurar el proxy inverso descrito en la nota 6. En esta versión de HA el bloque `http:` en YAML está migrado y se ignora, por eso el ajuste se hace desde la UI (**Configuración > Sistema > Red > Servidor HTTP > Proxy inverso** → *Confiar en X-Forwarded-For* + añadir `172.18.0.1/32` a *Proxies de confianza*).

6. **Proxy inverso (para que el 400 deje de aparecer por Funnel).**  
   Esta versión de HA ignora el bloque `http:` en `configuration.yaml`; la configuración se gestiona desde la UI:  
   - Abre Home Assistant → **Ajustes → Sistema → Red > Servidor HTTP → Proxy inverso** (no en la pantalla principal de Red).  
   - Activa **Confiar en X-Forwarded-For** (*Trust X-Forwarded-For*).  
   - Añade en **Proxies de confianza** (*Trusted proxies*): `172.18.0.1/32`.  
   - Pulsa **Guardar** (Home Assistant se reiniciará para aplicar los cambios).  
   Esto permite que HA acepte las peticiones que llegan a través de Tailscale Funnel y evita el error `400 Bad Request` en `https://pc.tail5d1127.ts.net/`. Con esos ajustes, el error 400 desapareció y las 4 URLs devuelven `200 OK`. Un aviso «Login attempt failed» desde un móvil suele ser sesión caducada (volver a iniciar sesión), no un fallo del proxy.
## 10. Scripts .bat para arrancar y parar todo (manual, sin autocargue)

En este proyecto hay dos scripts `.bat` en la raíz, para usar en Windows sin que el PC los inicie solo:

- `iniciar-todo.bat`: prepara el arranque manual de todo.
- `parar-todo.bat`: prepara el paro manual de todo.

### Cuándo usarlos

- **iniciar-todo.bat**: cuando quieras arrancar Docker Desktop (si no está abierto), levantar el contenedor de Home Assistant, conectar Tailscale (solo si hace falta) y comprobar que el panel responde en `http://localhost:8123`. Se usa con **doble clic** desde cualquier carpeta.
- **parar-todo.bat**: cuando quieras detener el contenedor, cerrar Docker Desktop de forma amable y desconectar Tailscale (solo el túnel de este PC). También con **doble clic**.

### Qué hace cada uno

**iniciar-todo.bat** (paso a paso):

1. Comprueba si Docker Desktop está en ejecución. Si no, lo arranca usando la ruta `C:\Program Files\Docker\Docker\Docker Desktop.exe`. Si no arranca en unos 90 segundos, avisa y termina sin hacer más.
2. Ejecuta `docker compose up -d` en la raíz del proyecto (solo el proyecto `homeassistant`, sin `--force-recreate` ni `-v`).
3. Comprueba si Tailscale ya está conectado (`tailscale status --self`). Si no, ejecuta `tailscale up`. No reconfigura nada si ya funciona (no cambia claves ni parámetros).
4. Comprueba si el Funnel está activo (`tailscale funnel status`). Si no, intenta `tailscale funnel --bg http://localhost:8123`. Si falla por permisos, el script avisa de que hay que ejecutar el archivo como Administrador; no auto-eleva.
5. Comprueba que `http://localhost:8123` responde `200 OK` y muestra un resumen. También muestra la URL pública `https://pc.tail5d1127.ts.net` si el Funnel está activo.

**parar-todo.bat** (paso a paso):

1. Desactiva el Funnel HTTPS en el puerto 443 (`tailscale funnel --https=443 off`). Si no estaba activo, muestra un aviso amable y continúa.
2. Ejecuta `docker compose down` (sin `-v` para conservar los datos en `ha_config` y volúmenes).
3. Cierra **solo** Docker Desktop si está abierto, con `taskkill /IM "Docker Desktop.exe"` (sin `/F`, cierre amable). No mata ningún otro proceso.
4. Ejecuta `tailscale down` para desconectar el túnel de este PC (sin cortar Internet del PC).
5. Cierra el proceso de la aplicación Tailscale (`Tailscale.exe`) si está abierto (cierre amable, sin forzar); `tailscale down` ya desconecta el túnel.
6. Cierra el servicio `tailscaled.exe` si sigue abierto (cierre forzoso con `taskkill /F`, sin permisos de administrador no es posible para procesos de servicio).
7. Muestra un resumen en español: los contenedores de Home Assistant están detenidos, no se han apagado luces ni enchufes, y para volver a usar el panel basta con ejecutar `iniciar-todo.bat`.

### Rutas reales usadas

- Docker Desktop: `C:\Program Files\Docker\Docker\Docker Desktop.exe`
- Tailscale: `C:\Program Files\Tailscale\tailscale.exe`

### Qué NO hacen

- No se autocargan al encender el PC (Docker Desktop no autoarranca, por decisión del usuario).
- No apagan dispositivos de Home Assistant (los luces y enchufes siguen igual).
- No borran datos: `docker compose down` sin `-v` conserva la configuración en `ha_config` y los volúmenes.
- No cortan el Internet del PC ni matan procesos ajenos.
- Si el Funnel necesita permisos de Administrador, el script no lo auto-eleva; hay que ejecutar el `.bat` como Administrador.

### Comprobación del panel

- Local: `http://localhost:8123`
- Pública (si Funnel activo): `https://pc.tail5d1127.ts.net`
- Para comprobar que responde, abre cualquiera de esos dos URLs en un navegador; debe aparecer la pantalla de Home Assistant.

### Corte de luz (criterio 11)

Docker Desktop no arranca solo con Windows. Si se va la luz o el PC se reinicia, hay que ejecutar `iniciar-todo.bat` para arrancar todo manualmente. El contenedor de Home Assistant se levanta solo una vez Docker Desktop esté en marcha (configuración `restart: unless-stopped`).

Nota de codificación: los scripts `.bat` usan textos en español sin tildes ni `ñ` en los mensajes de pantalla para que se lean correctamente con cualquier página de códigos de `cmd.exe`; el archivo `.md` está guardado en UTF-8 sin BOM.
