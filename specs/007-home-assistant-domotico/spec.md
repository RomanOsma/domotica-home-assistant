# Spec 007 — Home Assistant domótico

Estado: aprobada

## Contexto y objetivo

El usuario (principiante) acaba de copiar la plantilla Base en D:\proyectos\HomeAssistant y quiere crear un entorno Home Assistant que permita manejar sistemas domóticos desde el móvil, PC o tablet, tanto con conexión a Internet como en modo local. El objetivo es proporcionar una interfaz unificada y accesible para controlar dispositivos y automatizaciones del hogar, sin exigir conocimientos técnicos profundos. Esta es la primera spec propia del proyecto, independiente de las specs heredadas de la plantilla (000-006).

## Usuarios

- **Persona principiante en Windows**: nivel básico en uso de ordenadores, sin experiencia previa con Home Assistant ni configuración domótica. Es la usuaria principal y necesita una configuración guiada, sin pasos opcionales que puedan generar dudas al primer arranque.
- **Dispositivos de acceso**: PC con navegador Windows, móvil Android, tablet Huawei. Se requiere que la interfaz sea responsive y funcional en todos ellos.
- **Sistemas domóticos a controlar**: luces + enchufes (Google Home, Smart Life/Tuya en v1; SmartThings pendiente para fase posterior por requerir plan de pago no disponible en España).

## Historias de usuario

- HU-1. Como persona principiante, quiero acceder a una interfaz única desde mi móvil para ver el estado de los dispositivos domóticos de mi casa, para poder comprobar su funcionamiento sin necesidad de encender el ordenador.
- HU-2. Como persona principiante, quiero recibir notificaciones cuando un dispositivo cambie de estado (p. ej. luz encendida), para estar informado sin tener que revisar la interfaz manualmente.
- HU-3. Como persona principiante, quiero poder encender y apagar luces desde mi móvil, para controlar la iluminación sin necesidad de estar en casa ni usar interruptores físicos.
- HU-4. Como persona principiante, quiero configurar rutinas básicas de enchufes programadas (horarios de encendido/apagado), para controlar dispositivos conectados sin necesidad de intervención manual continua.
- HU-5. Como persona principiante, quiero que la primera configuración esté guiada paso a paso, sin que aparezcan avisos técnicos ni rojos que paralicen el arranque.
- HU-6. Como persona principiante, quiero que un único panel muestre y permita controlar los dispositivos de Google Home y Smart Life/Tuya juntos, para no tener que cambiar entre varias aplicaciones.

## Definiciones

- **Home Assistant**: plataforma de código abierto para la domótica local que integra dispositivos y provee una interfaz web y de móvil unificada.
- **Sistema domótico**: conjunto de dispositivos (luces, enchufes) que pueden ser controlados o monitorizados a través de Home Assistant.
- **Modo local**: operación de Home Assistant sin dependencia de servicios externos de terceros, usando solo la red local.
- **Acceso desde Internet**: conexión remota a la instalación de Home Assistant a través de herramientas como Tailscale/VPN, Nabu Casa o Cloudflare Tunnels.
- **Interfaz responsive**: diseño que se adapta correctamente a la vista de móviles, tabletas y escritorio.
- **Panel único**: interfaz única de Home Assistant que muestra y controla dispositivos de varias apps origen (Google Home, Smart Life/Tuya en v1; SmartThings se integrará en el futuro si se conecta) sin que el usuario tenga que cambiar de aplicación.
- **Control local directo**: mando de un dispositivo desde Home Assistant usando solo la red local, sin pasar por la nube del fabricante.
- **Control por nube**: mando de un dispositivo a través de la nube del fabricante (requiere Internet y que la nube del fabricante esté disponible).

## Requisitos funcionales (en EARS, español)

- **RF-1**: CUANDO la persona abre la interfaz web o de móvil en su red local, EL SISTEMA debe mostrar un panel único con el estado actual de los dispositivos conectados (luces y enchufes) de Google Home y Smart Life/Tuya, para que no tenga que cambiar entre varias aplicaciones. SmartThings queda fuera del alcance de v1 porque su API de desarrollador requiere un plan de pago (4,99 $/mes) no disponible en España; si en el futuro se conecta, se integrará en el mismo panel único sin excluir sus dispositivos.
- **RF-2**: CUANDO la persona pulsa el botón de encendido o apagado de una luz o un enchufe desde la interfaz, EL SISTEMA debe cambiar el estado de ese dispositivo a "encendida" o "apagada" y actualizar la vista en tiempo real, independientemente de si el dispositivo viene de Google Home o Smart Life/Tuya.
- **RF-3**: CUANDO la persona modifica el estado de un enchufe desde la interfaz, ENTONCES EL SISTEMA debe almacenar el nuevo estado y actualizar la vista en tiempo real.
- **RF-4**: CUANDO la persona está conectada desde Internet (a través de la túnel configurado), ENTONCES EL SISTEMA debe permitirle acceder a los dispositivos locales con las mismas funcionalidades que en red local, siempre que el túnel esté activo y correctamente configurado.
- **RF-5**: MIENTRAS la persona no ha completado la configuración inicial guiada, EL SISTEMA debe mostrar un asistente que le conduzca por los pasos mínimos necesarios (conexión paso a paso de los dispositivos de Google Home y Smart Life/Tuya, iniciando sesión en cada app si hace falta; creación de usuario; selección de modo local o Internet) e incluir como paso obligatorio mostrar un inventario claro de cada dispositivo indicando si se controla en local directo o por la nube del fabricante, y no permitir el acceso a funciones avanzadas hasta que el asistente finalice.
- **RF-6**: CUANDO el usuario añade un dispositivo al panel, EL SISTEMA debe indicar si se controla de forma local directa o a través de la nube del fabricante; SI el dispositivo solo soporta control por nube, EL SISTEMA debe dejarlo en el panel único con un aviso visible de que depende de la nube del fabricante y de Internet para funcionar, sin excluirlo de la interfaz.
- **RF-7**: CUANDO se corta Internet o fallan las aplicaciones del móvil, EL SISTEMA debe seguir accesible en la red local y permitir el control de los dispositivos que soporten control local directo, sin depender de las nubes de Google Home, Smart Life ni SmartThings.
- **RF-8**: CUANDO no hay acceso a Internet en la red local, EL SISTEMA debe ofrecer en el panel único la acción manual "Apagar todo lo local" que apague de una sola vez todos los dispositivos con control local directo (luces y enchufes) usando solo la red local, sin depender de las nubes de Google Home, Smart Life ni SmartThings, e indicando claramente qué dispositivos quedan fuera por ser solo-nube (sin bloquear la interfaz ni mostrar errores técnicos rojos). Si un dispositivo con control local directo no responde al pulsar el botón, el sistema continúa apagando los demás dispositivos y avisa cuáles no respondieron. El sistema NO apaga dispositivos automáticamente al arrancar Home Assistant; el apagado masivo solo ocurre cuando la persona pulsa manualmente "Apagar todo lo local".

## Requisitos no funcionales

- **RNF-1**: La interfaz debe ser completamente funcional en la vista móvil (por defecto, por encima de 320px de ancho) y en la vista de escritorio, sin funcionalidades críticas perdidas en ninguna resolución.
- **RNF-2**: Todos los textos visibles en la interfaz y en la documentación deben estar en español sencillo, sin marcadores de valor reales ni ejemplos que expongan credenciales o tokens.
- **RNF-3**: El sistema debe funcionar en modo local sin necesidad de crear cuentas en servicios externos; el acceso desde Internet es opcional y debe configurarse después de la primera puesta en marcha.
- **RNF-4**: Los datos de configuración y el estado de los dispositivos deben ser persistentes entre recargas de la interfaz y entre sesiones de usuario, sin pérdida de información al reiniciar Home Assistant.
- **RNF-5**: Los commits locales deben ser pequeños por bloques, con mensajes limpios sin trailers, y nada se publica sin la aprobación explícita posterior del usuario (tal como manda la constitución del proyecto).

## Casos límite

- Marcar o modificar un dispositivo que esté offline o desconectado: el sistema debe informar al usuario de que el dispositivo no responde, sin bloquear la interfaz ni provocar errores visibles.
- Intentar acceder desde Internet cuando el túnel no está activo o tiene una configuración incorrecta: el sistema debe mostrar un aviso claro y guiado de cómo configurar el acceso remoto, sin romper la funcionalidad local.
- Usuario que pulse rápidamente múltiples botones en corto espacio de tiempo: el sistema debe manejar los eventos sin duplicados ni comportamientos inesperados, manteniendo la estabilidad de la interfaz.
- Dispositivo que solo funciona con la nube del fabricante y esa nube está caída: el sistema debe avisar al usuario de que el dispositivo no responde por dependencia de la nube externa, sin bloquear el panel ni los demás dispositivos. Además, cuando se presiona el botón 'Apagar todo lo local', los dispositivos solo-nube no se apagan porque requieren Internet; deben permanecer encendidos y mostrar un aviso claro de que no pueden apagarse sin conexión, sin bloquear la interfaz ni mostrar errores técnicos rojos.
- Corte de luz y reinicio de los dispositivos con ausencia de Internet: el sistema debe mostrar el botón 'Apagar todo lo local' en el panel único (disponible en la red local sin Internet) y permitir apagar de una sola vez todos los dispositivos con control local directo usando solo la red local; los dispositivos solo-nube no pueden apagarse sin conexión y deben quedar con un aviso claro de que quedan fuera del apagado, sin bloqueos ni errores técnicos rojos.
- Usuario que quiere saber qué dispositivos controla en local y cuáles por nube: el sistema debe mostrar una lista clara y diferenciada en el panel o en los ajustes.
- Configuración inicial interrumpida a mitad de camino: al reiniciar, el sistema debe re-mostrar el asistente de configuración inicial o recordar el progreso completado (incluido el inventario de dispositivos), sin exigir volver a empezar desde cero.

## Fuera de alcance (para la primera versión)

- Integración con asistentes de voz distintos de Google Home (Alexa, Siri) (quedarán para una futura spec). Google Home sí se integra en v1 mediante la integración oficial `Google Assistant` (Opción A), sin añadir control por voz de Alexa/Siri ni nuevas funcionalidades de asistente de voz.
- Creación de flujos de automatización complejos con condicionales temporizados, escenas maestras o lógica avanzada (se queda en acciones simples de encendido/apagado y estado de enchufes).
- Integraciones complejas no guiadas o flujos de autorización (OAuth) que el usuario principiante no pueda completar sin ayuda; esto no excluye la configuración guiada paso a paso de Google Home (incluido el flujo de Google Cloud/OAuth de la Opción A, con ayuda) y Smart Life.
- La sustitución o adaptación de dispositivos solo-nube a control local queda planeada para una fase posterior fuera del alcance v1; no se requiere comprar hardware ahora, y el inventario local vs. nube (RF-5) sirve para identificar cuáles migrar.
- **Climatización y persianas (quedarán fuera de alcance en v1)**.
- Conexión de SmartThings vía API de desarrollador: queda pospuesta a una fase posterior porque requiere plan de pago (4,99 $/mes, Developer) no disponible en la región del usuario (España); si en el futuro se conecta, se integrará en el panel único sin excluir sus dispositivos.
- Almacenamiento o análisis a largo plazo de historiales de consumo más allá de los datos básicos que Home Assistant registre por defecto.
- Migración de configuraciones domóticas existentes desde otras plataformas o versiones anteriores de Home Assistant.

## Criterios de finalización

1. RF-1 y RF-2 se cumplen con tests en verde usando el comando de tests definido en «Comandos útiles» (`node --test` o el runner propio del stack), y la interfaz muestra correctamente el estado de luces y enchufes de Google Home y Smart Life/Tuya en el panel único en local.
2. RF-3 y RF-5 se verifican: la configuración inicial guiada se completa sin avisos técnicos rojos y el usuario puede acceder a las funciones básicas tras finalizarla.
3. RF-4 se comprueba: el acceso desde Internet mediante túnel configurado funciona tal como se describe en la documentación, y el modo local sigue funcionando sin él.
4. RNF-1 a RNF-4 son evaluables: la interfaz se ve correctamente en móvil, los textos están en español sin marcadores de valor, la persistencia de datos funciona y el modo local es operable sin servicios externos.
5. Se verifica que el panel único muestra dispositivos de Google Home y Smart Life/Tuya juntos.
6. Se comprueba que cada dispositivo añadido indica si es control local directo o por nube, y que hay un aviso claro cuando solo hay modo nube.
7. Se comprueba que el panel sigue accesible en local sin Internet y que los dispositivos con control local directo siguen funcionando.
8. Se comprueba que los dispositivos que solo funcionan por la nube del fabricante se mantienen en el panel con un aviso visible y no se excluyen de la interfaz.
9. Se verifica que el asistente de configuración inicial incluye como paso obligatorio el inventario de dispositivos indicando si cada uno se controla en local directo o por la nube (RF-5).
10. Sin casos límite críticos: los casos límite descritos no provocan bloqueos ni estados desconocidos en la interfaz.
11. Configuración de arranque: Docker Desktop NO se configura para arrancar automáticamente al iniciar Windows; la persona inicia Docker Desktop manualmente (puede hacerlo a distancia). Una vez Docker Desktop está en marcha, el contenedor de Home Assistant se levanta automáticamente y el panel queda accesible en la red local aunque no haya Internet (RF-7). No se promete que el panel esté disponible tras un corte de luz hasta que la persona inicie Docker Desktop; se documentará este comportamiento durante la instalación (incluido si el PC se apaga con la luz).
12. Se verifica que el botón "Apagar todo lo local" apaga de una sola vez todos los dispositivos con control local directo sin Internet y que los dispositivos solo-nube permanecen encendidos con un aviso claro de que no pueden apagarse sin conexión.
13. Todas las dudas abiertas están resueltas en el apartado «Dudas abiertas», con cierre con el usuario.

## Dudas abiertas

Todas las dudas abiertas han sido resueltas con las decisiones del usuario:
- Sistemas domóticos: definido como luces + enchufes (Google Home y Smart Life/Tuya en v1; SmartThings pendiente para fase posterior por requerir plan de pago no disponible en España).
- Plataforma: oficial Home Assistant (home-assistant.io) como predeterminada.
- Hardware: PC con Windows encendido casi siempre.
- Acceso desde Internet: Tailscale (VPN privada, sin cuota) como predeterminado; Nabu Casa como alternativa; integración del asistente Google que ya usa el usuario.
- Google Home en v1: Opción A — integración oficial `Google Assistant` con proyecto de Google Cloud y cuenta de servicio (clave JSON en `ha_config/`, ignorada por git) y bloque `google_assistant:` con `!include` en `configuration.yaml`, sin claves en el repo ni en el chat; vinculación en la app Google Home hecha por el usuario. Se descartan Home Assistant Link (de pago) y dejar Google Home para después.
- URL pública HTTPS para Google: dominio público / túnel hacia Home Assistant para Account Linking (Authorization/Token/Cloud fulfillment), adicional a Tailscale y sin sustituirlo como acceso remoto privado por defecto (RF-4); protegido por la autenticación de Home Assistant y sin secretos en el repo.
- Dispositivos de acceso: PC Windows, móvil Android, tablet Huawei (iOS quitado).
- Alcance v1: ver estado + encender/apagar luces y enchufes; climatización y persianas fuera de alcance en v1.
- SmartThings queda pendiente para fase posterior (plan API Developer de 4,99 $/mes no disponible en España); v1 cierra con Google Home (Opción A) + Smart Life/Tuya.

---
*Esta spec está aprobada por el usuario: las decisiones tecnológicas fueron definidas por el usuario y cada RF está escrita para ser verificable sin depender de decisiones aún no tomadas.*
