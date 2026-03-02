# Wireframes Low‑Fidelity

Este documento recoge los bocetos de muy baja fidelidad (esquemas) para ambas plataformas.

## 1. Dashboard de Empleados (B2B - Desktop)

- **Rejilla de 12 columnas** con gutters generosos para facilitar alineación de tablas y widgets.
- **Sidebar** a la izquierda con navegación vertical: Clientes, Reportes, Operaciones, Configuración.
  - Elementos de la sidebar son cajas grises con texto y icono placeholder.
- **Encabezado** superior: logo, título, control de usuario y búsqueda global (input con lupa).
- **Área principal** dividida en bloques:
  * Tabla de transacciones (representada como rectángulos apilados con nombres de columnas). 
  * Gráfico de volumen (sólo un rectángulo con ejes y línea).
  * Widget de alertas (lista de líneas con prefijo `-` para cada alerta).

> ```
> +----------------------------------------------------------+
> | GlobalFin Dashboard        [🔍] [@usuario] [⚙️]         |
> +--------+---------------------------------+-------------+
> |        | [ Tabla de transacciones ]      |  [Alertas]   |
> | NAV    | [ filas ]                      |  - Fraude    |
> |        |                                 |  - Rendim.   |
> +--------+---------------------------------+-------------+
> |        | [ Gráfico: Volumen ]                         |
> +--------+-----------------------------------------------+
> ```

- **Atajos de teclado** representados como un rectángulo flotante con lista de `Ctrl + …` y `Shift + …`.

Las notas en esta fase son breves y apuntan solamente a estructura y flujo: no hay colores, tipografía o iconografía definidos.

## 2. App Móvil de Clientes (B2C - iOS/Android)

- **Pantalla principal** con área de saldo en la parte superior y lista de tarjetas representadas como rectángulos horizontales.
- **FAB** central en la parte inferior, dibujado como círculo con signo `+`.
- **Navigation bar** con cuatro iconos crudamente dibujados (home, card, send, more).
- **Historial** mostrado como lista simple de filas con fecha y descripción.

> ```
> +-----------------------------+
> |  [Logo]   Saldo: $1,234.56  |
> +-----------------------------+
> | Tarjeta 1   Tarjeta 2  (...)|
> |                                  |
> | [Historial de movimientos]       |
> |  - 01 Mar  Pago Uber  -$12.00    |
> +----------------------------------+
> |   🏠   💳   🔁   ⋯  (FAB +)       |
> +----------------------------------+
> ```

- **Gestos** independientes: flechas hacia izquierda/derecha para indicar swipe entre tarjetas y hacia arriba para mostrar menú del FAB.
- La accesibilidad se considera de forma genérica: botones grandes, texto legible.

> 📌 **Propósito del low‑fi:** validar el modelo mental y la jerarquía de componentes con stakeholders y usuarios finales, sin entrar en detalles visuales.