# Wireframes High‑Fidelity

Esta fase traduce los wireframes low‑fi a diseños ricos en detalle visual y comportamientos.

## 1. Dashboard de Empleados (B2B - Desktop)

### Estilos y paleta
- Colores:
  - Primario: `#0055A4` (GlobalFin Blue)
  - Secundario: `#FFC107` (Amber)
  - Fondo general: `#F7F9FC`
  - Texto principal: `#212121`
- Tipografía: `Roboto` con variantes 14/16/18/24.
- Espaciado: base 8px, márgenes de 32px, gutters de 24px.

### Componentes detallados
- **Sidebar** con iconos SVG de 24px. Estados:
  - Normal: icono gris `#757575`, label al lado.
  - Hover: fondo `#e0e0e0`.
  - Activo: icono `#0055A4` y subrayado.
- **Tabla de transacciones**:
  - Encabezado fijo, filas alternadas `#ffffff` / `#f3f3f3`.
  - Paginación en la parte inferior, select de número de filas.
  - Columnas: Fecha, Cliente, Monto, Estado.
  - Filtro global encima de la tabla; icono de embudo.
- **Gráfico de volumen**:
  - Usar componente `AreaChart` de ChartsFX con línea color primario.
  - Tooltip al pasar cursor, marcas de puntos.
- **Widget de alertas**:
  - Tarjetas con borde rojo/ambar según severidad.
  - Icono de alerta a la izquierda, texto de mensaje en 14px.

### Interacciones
- **Atajos de teclado**:
  - `Ctrl+N` -> nueva transacción; `Ctrl+F` -> buscar; `Ctrl+Shift+?` -> abrir modal de ayuda.
  - Modal muestra la lista con columnas Shortcut/Descripción.
- **Responsive behaviour** para resolución mínima 1024px; sidebar colapsable.

### Ejemplo de pantalla
Adjuntar mock con datos ficticios (usa un screenshot o un Figma embed para el prototipo más tarde).

## 2. App Móvil de Clientes (B2C - iOS/Android)

### Temas y tipografía
- Tema claro/oscuro con transiciones suaves.
- Tipografía: `Inter` 16/18/24 según necesidades.
- Botones: 16px altura, 24px iconos, bordes 8px.

### Componentes
- **FAB expandible**:
  - Al presionar, animación hacia arriba mostrando 3 opciones: Transferir, Depósito, Pago.
  - Cada opción es un mini botón con icono y texto.
- **Bottom Navigation**:
  - 4 ítems con etiquetas debajo; color primario para seleccionado.
- **Cards de cuentas**:
  - 90% ancho, sombra 4dp, esquina 16px. Swipe horizontal para cambiar.
- **Historial**:
  - Row con fecha a la izquierda, descripción en el centro, monto a la derecha. Swipe right to archive (animación de deslizamiento y confirmación).

### Flujos clave de alta fidelidad
1. **Home > Nueva transacción**: demostración de animación del FAB, formulario con validación, feedback de envío.
2. **Cambio de cuenta por gesto lateral**: transición suave con efecto parallax.
3. **Modo oscuro**: captura de pantalla comparando light/dark con cambios de color en backgrounds y texto.

### Prototypado de microinteracciones
- Utilizar Smart Animate en Figma para mostrar expansión del FAB y swipe entre tarjetas.
- Hacer un prototipo clickable que simule el menú gestual.

> 📝 **Nota**: estos diseños deben convertirse en componentes reutilizables mediante Figma Styles y Variants. Manten siempre un documento de reglas de diseño actualizado.

---

## Validación y entregables
- Presentar ambos prototipos (desktop y mobile) a usuarios mediante pruebas de usabilidad de 5 minutos.
- Ajustar colores/tamaños tras feedback y versionar con etiquetas en el repositorio de diseño.
- Generar carpeta `assets/highfi` con capturas de los componentes listos para desarrollo.
