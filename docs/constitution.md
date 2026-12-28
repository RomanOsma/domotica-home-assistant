# Constitución — Domótica con Home Assistant

Principios de trabajo de este proyecto. Toda spec, plan y tarea debe cumplirlos.

1. **Simplicidad primero**: la solución más sencilla que funcione. Sin dependencias ni complejidad extra salvo que una spec activa la pida expresamente.
2. **La spec manda**: nada se implementa si no está en la spec activa. Si falta una decisión, se para y se pregunta.
3. **Configuración verificada**: los cambios en el YAML de Home Assistant (automations, scenes, scripts, dashboards) se validan siempre con `docker exec homeassistant hass --script check_config -c /config`, no solo con un chequeo sintáctico: un YAML válido puede dejar una automatización deshabilitada.
4. **Tests como puerta**: la lógica se prueba antes de avanzar. Prohibido continuar con tests en rojo o con la config de HA sin validar.
5. **Los datos del usuario son sagrados**: nada de lo guardado se rompe al actualizar; compatibilidad hacia atrás siempre. Las fechas, en hora local, nunca en UTC.
6. **Idioma**: código en inglés; interfaz y documentación en español.
7. **Seguridad antes que publicación**: ninguna clave en el repo ni en el chat; nada se publica sin la aprobación explícita del usuario.
