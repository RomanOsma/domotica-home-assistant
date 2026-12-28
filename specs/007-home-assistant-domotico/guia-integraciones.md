# Guía de integraciones de Google Home, Smart Life/Tuya y SmartThings

**Objetivo:** Esta guía te explica cómo añadir tus dispositivos de Google Home, Smart Life (Tuya) y SmartThings a Home Assistant mediante configuración guiada paso a paso. **No compartas contraseñas, tokens ni códigos en el chat**; introdúcelos tú mismo en la interfaz de Home Assistant cuando indiqué.

> **Nota importante sobre Google Home:** Home Assistant **no tiene** una integración simple "Añadir integración → Google Home → login" como las demás. La integración oficial es `Google Assistant`, que requiere configuración YAML (con proyecto de Google Cloud y cuenta de servicio) o la suscripción **Home Assistant Link** (de pago, tras prueba gratis de 30 días). Algunos dispositivos Google Home pueden aparecer también a través de sus propias plataformas. **Esto requiere una decisión tuya** (ver apartado "Google Home" abajo). El usuario ha elegido **Opción A: integración `Google Assistant` con proyecto de Google Cloud y cuenta de servicio (YAML)**.

> **Importante:** No se instalan HACS ni addons de terceros sin aprobación explícita del usuario.

---

## Paso 0: Entrar a Home Assistant

1. **En tu red local:** Abre el navegador y ve a `http://localhost:8123` (si estás en el mismo PC donde está instalado Home Assistant).
   - O bien, desde cualquier dispositivo de la misma Wi‑Fi, usa la IP local del PC: `http://192.168.1.x:8123` (para saber tu IP, en PowerShell escribe `ipconfig` y busca "Dirección IPv4").
2. **Desde fuera de casa (con Tailscale activo):** Abre el navegador y ve a `http://100.98.221.17:8123` (o la IP de Tailscale que veas en el PC).
3. Inicia sesión con tus credenciales de usuario principal de HA (el usuario ya lo creó en la UI durante la puesta en marcha).

> **Una vez dentro:** Ve a **Ajustes → Dispositivos y servicios → Añadir integración**. Ahí verás la lista de integraciones disponibles para añadir.

---

## Paso 1: SmartThings (luces y enchufes)

La integración oficial de SmartThings requiere crear un **Personal Access Token (PAT)** en la web de SmartThings. Los pasos exactos que tú debes seguir en la interfaz de Home Assistant:

1. En **Ajustes → Dispositivos y servicios → Añadir integración**, busca **"SmartThings"** y selecciónala.
2. Se te pedirá un **Personal Access Token (PAT)**.
   - Para generarlo, entra en la web de SmartThings: https://account.smartthings.com/tokens (usa tu cuenta de Samsung).
   - Pulsa **"Generate new token"**, pon un nombre como `Home Assistant`.
   - En **Authorized Scopes**, marca **todos los aplicaciones scopes** (todos).
   - Pulsa **Generate** y **copia el token** inmediatamente (SmartThings solo lo muestra una vez; caduca a las 24 h).
3. Pega el token copiado en el campo correspondiente de Home Assistant y guarda.
4. Home Assistant creará su propia app SmartThings en tu cuenta con los permisos necesarios.
5. Espera a que la integración termine de descubrir tus dispositivos. Verás luces y enchufes de SmartThings aparecer en el panel único.

> **Qué esperar:** Cada dispositivo SmartThings indicará si se controla **localmente directo** o **solo por la nube del fabricante**. Si un dispositivo resulta solo-nube, quedará en el panel (no se excluirá); el aviso visible para estos dispositivos se implementará en T8.

---

## Paso 2: Smart Life / Tuya (luces y enchufes)

La integración oficial Tuya (anteriormente "Smart Life") requiere iniciar sesión en la plataforma Tuya IoT. Los pasos:

1. En **Ajustes → Dispositivos y servicios → Añadir integración**, busca **"Tuya"** (o "Smart Life") y selecciónala.
2. Se te pedirá que inicies sesión en tu cuenta Tuya/IoT:
   - Introduce tus **correo y contraseña** de la cuenta Tuya (o de la app "Smart Life" / "Tuya Smart" que uses en tu móvil).
   - Si la integración te pide autorizar permisos, sigue los pasos en pantalla.
3. Después de iniciar sesión, configura la integración y aparecerán tus dispositivos Tuya (visibles para esa cuenta) en el panel único.
4. Verás tus luces y enchufes de Smart Life/Tuya en el panel único.

> **Qué esperar:** Cada dispositivo indicará si su control es **local directo** o **solo por la nube del fabricante**. El control local directo dependerá del dispositivo y de cómo se conecte; se registrará en el inventario (RF‑5). Si un dispositivo resulta solo-nube, quedará en el panel con aviso visible (se implementará en T8) y no se excluirá. Si en el futuro quieres migrar algunos a control local, el inventario que verás abajo te ayudará a identificarlos.

> **Posible problema de re-autenticación:** En algún momento, después de una recarga de integraciones, es posible que Home Assistant te pida volver a aceptar los términos en https://iot.tuya.com. Si pasa, inicia sesión allí, acepta condiciones y reinicia Home Assistant, luego vuelve a configurar la integración.

---

## Paso 3: Google Home — Opción A elegida (integración Google Assistant con Google Cloud)

Has elegido la **Opción A: integración `Google Assistant` con proyecto de Google Cloud y cuenta de servicio (YAML)**. Recuerda: Home Assistant no tiene una opción "Añadir integración → Google Home → login" para todos los dispositivos; esta es la vía oficial con configuración YAML.

**Parte 1: Tú haces los pasos de Google Cloud (por tu cuenta; no pegues claves ni secretos en el chat):**

1. Crea un proyecto en el [Google Home Developer Console](https://developers.google.com/assistant/smarthome) (el `project_id` tiene el formato `words-XXXX`).
2. Habilita la API correspondiente (por ejemplo, "Google Assistant API") en ese proyecto.
3. Crea una cuenta de servicio en Google Cloud Console (https://console.cloud.google.com/iam-admin/serviceaccounts) y descarga el archivo JSON con la clave.
4. Coloca el archivo JSON dentro de la carpeta `ha_config/` (esta carpeta ya está ignorada por git). Ponle un nombre claro, por ejemplo `SERVICE_ACCOUNT.json`.

**Parte 2: Aplicar el YAML en Home Assistant (aquí te ayuda el implementer cuando toque; sin guardar secretos en el repo):**

5. En `configuration.yaml`, añade el bloque `google_assistant:` usando `!include` para cargar la cuenta de servicio, sin pegar claves dentro del YAML ni en archivos versionados. Ejemplo:

```yaml
google_assistant:
  project_id: TU_PROJECT_ID
  service_account: !include SERVICE_ACCOUNT.json
  report_state: true
  exposed_domains:
    - light
    - switch
```

6. Reinicia Home Assistant.
7. Completa la vinculación de dispositivos en la app Google Home (por tu cuenta, iniciando sesión en tu cuenta Google).

> **Nota sobre alternativas descartadas:** Se descartaron la Opción B (Home Assistant Link, de pago) y la Opción C (dejar Google Home para después).

> **Una vez que los dispositivos Google Home estén conectados**, aparecerán en el panel único. Por ahora, la distinción local directo vs. solo-nube se comprueba en la práctica y se anota en el inventario (RF‑5); el aviso visible para los solo-nube y la etiqueta en el panel se implementarán en T8 (RF‑6/RF‑8). Los solo-nube no se excluirán.

---

## Paso 4: ¿Cómo distinguir control local directo vs. solo-nube en el panel?

Después de añadir cada integración, en el panel principal de Home Assistant (y en la vista de cada dispositivo):

- **Icono / etiqueta verde o "Local":** Significa que el dispositivo puede controlarse usando solo la red local, sin necesidad de Internet del fabricante. **Por ahora, para saberlo debes comprobarlo en la práctica** (por ejemplo, anotarlo en el inventario de la plantilla RF‑5 y, cuando se implemente T8, probar sin Internet).
- **Icono / etiqueta nube o "Nube":** Significa que el dispositivo requiere Internet y los servidores del fabricante para responder. Si cortas Internet, este dispositivo no responderá. **Por ahora, la distinción local/nube se verifica en la práctica** (ver inventario RF‑5 y cuando se implemente T8).
- **Aviso visible:** Si un dispositivo es solo-nube, el panel mostrará un mensaje clarito, algo como: *"Este dispositivo depende de la nube del fabricante. Requiere Internet para funcionar. No se apagará al pulsar 'Apagar todo lo local'"* (RF‑6). **Este aviso y la distinción local/nube se implementarán en T8 (RF‑6/RF‑8)**, no son un ajuste que el usuario haya hecho ya. **Los dispositivos solo-nube permanecen en el panel y no se excluyen**.

> **Tu objetivo v1:** Solo luces y enchufes. Climatización y persianas quedan fuera de alcance por ahora (ver spec 007, sección "Fuera de alcance").

---

## Plantilla de inventario local vs. nube (RF‑5)

Esta tabla es para que **tú la completes** con los dispositivos que añadas. No se inventan dispositivos aquí; se usa cuando ya los tengas conectados en HA.

| Dispositivo | App de origen | Tipo (luz/enchufe) | Control: local directo o nube | Notas / aviso |
|-------------|---------------|--------------------|--------------------------------|---------------|
| Ejemplo: Salón Luz | Google Home | Luz | Local directo | Controlable sin Internet |
| Ejemplo: Enchufes Cocina | Smart Life/Tuya | Enchufe | Nube | Aviso: depende de Internet de Tuya |
| Tu dispositivo ... | ... | ... | ... | ... |

> **Cómo usarla:** Cuando hayas añadido un dispositivo en cada integración, anota su nombre, de qué app viene (Google Home, Smart Life o SmartThings), si es luz o enchufé, y si se controla en local o por nube. El aviso correspondiente a cada dispositivo se anota aquí; el aviso visible en el panel para los solo-nube se implementará en T8.

> **Recordatorio alcance v1:** Solo llenar para luces y enchufes. Climatización, persianas y dispositivos complejos se dejarán para fases posteriores sin comprar hardware nuevo ahora.

---

## Resumen de decisiones y límites (RF‑1 a RF‑8)

Estado actual: **T5 está en curso, pendiente de que añadas las integraciones (SmartThings, Tuya, Google Home) y confirmes los dispositivos en el panel**.

- **RF‑1:** Panel único muestra dispositivos de las 3 apps juntos. Pendiente de que añadas las integraciones y confirmes los dispositivos en el panel.
- **RF‑2:** Puedes encender/apagar cada luz/enchufe desde la interfaz. Pendiente de que añadas las integraciones y confirmes los dispositivos en el panel.
- **RF‑5:** El asistente inicial te mostrará un inventario de cada dispositivo indicando si es local o nube. Pendiente de que añadas las integraciones y confirmes los dispositivos en el panel.
- **RF‑6:** Cada dispositivo indica su tipo de control (local vs nube) y hay aviso visible para los solo-nube, sin excluirlos. **Pendiente de que añadas las integraciones y confirmes los dispositivos en el panel** (se implementará en T8).
- **RF‑7:** En red local sin Internet, el panel sigue accesible y controlas los dispositivos con local directo.
- **RF‑8:** El botón manual "Apagar todo lo local" está disponible en la red local sin Internet; apaga solo los dispositivos con control local directo; los solo-nube quedan encendidos con aviso. **Se implementa en T8**.

> **Próximo paso:** Sigue los pasos 1‑3 arriba para cada una de tus apps. Cuando hayas añadido dispositivos y los veas en el panel, avísame para que continuemos con la siguiente tarea (T6 o T7 según sea el caso). **No marques T5 como completada hasta que confirmes que los dispositivos aparecen en el panel después de tus inicios de sesión.**

---
*Guía generada el* — **Sigue siempre la constitucion del proyecto: sin secretos en el chat, sin modificar configuration.yaml con secrets, y actualizar MEMORY.md al terminar.**