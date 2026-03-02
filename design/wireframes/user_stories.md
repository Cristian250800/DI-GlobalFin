# User Stories para GlobalFin Bank

Este documento recoge las historias de usuario que guían el diseño de los wireframes (desktop y móvil). Cada historia sigue el formato: *"Como [tipo de usuario], quiero [objetivo] para [beneficio]"*.

## Módulo 1: Dashboard de Empleados (B2B - Desktop)

1. **Como analista financiero**, quiero ver un listado paginado de transacciones para poder revisar operaciones recientes rápidamente.
2. **Como gestor de riesgos**, quiero filtrar las transacciones por cliente y estado para detectar fraudes potenciales.
3. **Como administrador**, quiero acceder a un panel de alertas críticas desde cualquier pantalla para responder rápidamente a incidentes.
4. **Como usuario frecuente**, quiero usar atajos de teclado (`Ctrl+N`, `Ctrl+F`, etc.) para acelerar mis tareas diarias.
5. **Como usuario en jornada prolongada**, necesito una interfaz con alto contraste y tipografía legible para no fatigarse.
6. **Como responsable de reportes**, necesito exportar la tabla de transacciones a CSV usando un botón visible en la parte superior.
7. **Como analista**, quiero ver un gráfico de volumen de transacciones con tooltips para entender tendencias de un vistazo.
8. **Como usuario móvil** (cuando emplee la versión responsive), necesito que la barra lateral se colapse automáticamente para aprovechar el espacio.

## Módulo 2: App Móvil de Clientes (B2C - iOS/Android)

1. **Como cliente promedio**, quiero consultar mi saldo en la pantalla de inicio para saber cuánto dinero tengo disponible.
2. **Como usuario con una sola mano**, deseo navegar con el pulgar usando botones grandes y gestos laterales.
3. **Como cliente primerizo**, necesito un botón visible de "Nueva Transacción" (FAB) para iniciar pagos rápidamente.
4. **Como usuario preocupado por seguridad**, quiero recibir notificaciones de actividad sospechosa y poder archivarlas con un swipe.
5. **Como usuario nocturno**, necesito modo oscuro para no fatigar mi vista.
6. **Como cliente recurrente**, deseo un historial de movimientos claro y ordenable por fecha.
7. **Como usuario que ahorra**, quiero poder cambiar entre mis cuentas deslizando horizontalmente sobre las tarjetas.
8. **Como usuario con limitaciones visuales**, necesito tipografía grande y contraste elevado para leer fácilmente.

## Criterios de aceptación generales

* Todas las interfaces deben cumplir WCAG 2.1 nivel AA.
* El sistema debe ser responsivo (desktop) y adaptar el layout al cambiar de orientación (móvil).
* Las acciones críticas (nueva transacción, alerta) deberán tener un feedback visual inmediato.
* Las historias deben validarse mediante pruebas de usabilidad con al menos 5 participantes.

> Estas user stories servirán como base para priorizar el backlog de producto y guiar el diseño de los wireframes en ambas plataformas.