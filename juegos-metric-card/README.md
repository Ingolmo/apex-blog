# Metric Card en la ficha de juego

Ejemplo de APEX Unboxed para la serie «¿A qué jugamos?». Añade tres métricas y
un informe de historial plegable a **Ficha de juego** (página 21). La consulta usa
las 28 fichas y 32 partidas sintéticas de la serie. Cuenta solo las partidas
completadas y conserva las incompletas en el informe de detalle.

## Instalar en una copia de Cards

1. Usa Oracle APEX 26.1 y Universal Theme 42 con **Metric Card** disponible. Para
   empezar desde cero, sigue la ruta A de [Selección múltiple](../seleccion-multiple-interactive-report/)
   y aplica el [incremento de Cards](../cards-object-storage-juegos/) a la misma app.
   El incremento usa las páginas 20, 21 y 23 de Cards. Para este recorrido de
   lectura con el dataset de ejemplo basta con los archivos de portada locales.
   La subida de imágenes y las páginas NL2IR tienen su propia configuración.
2. Guarda un export de respaldo de la página 21. El [export de componentes](page-21.sql)
   reemplaza esa página sobre la base pública de Cards y conserva su ficha y editor.
   Si personalizaste la página 21, añade las regiones manualmente con los snippets
   y la configuración de abajo.
3. En SQLcl, conecta al esquema de parsing de la copia. Ajusta el workspace, el
   esquema y el ID de la app donde ya instalaste Cards. Ejecuta el bloque y el
   export en la misma conexión. El script obtiene el desplazamiento de IDs de la
   región `game_details` instalada por Cards.

```sql
begin
    apex_application_install.set_workspace('TU_WORKSPACE');
    apex_application_install.set_schema('TU_ESQUEMA');
    apex_application_install.set_application_id(123);
end;
/
@page-21.sql
```

## Montaje en Page Designer

- Añade una región **Metric Card** después de **Datos del juego**. Usa
  `game_statistics` como **HTML DOM ID** y [metric-source.sql](metric-source.sql)
  como fuente SQL. Selecciona **Multiple (Report)** y **Auto (Wrapping)**. Mapea
  **Title**, **Metric** y **Meta** a `&METRIC_TITLE.`, `&METRIC_TEXT.` y `&METRIC_META.`.
- Activa **Display Avatar**. Usa **Icon** con `&METRIC_ICON.`, posición **Inline**,
  alineación **Start**, forma **Rounded**, tamaño **Small** y estilo **Subtle**.
  Deja **Row Selection** apagado.
- Activa **Display Badge**. Mapea **Value** a `BADGE_VALUE` y **State** a
  `BADGE_STATE`. Usa la etiqueta «Diferencia respecto a la duración de referencia»,
  **Display Label** desactivado, y las opciones **Rounded**, **Small** y **Subtle**.
- Añade [metric-card.css](metric-card.css) al CSS inline de la página y conserva
  el CSS de Cards. Las reglas estiran las tarjetas al ancho de su fila y ocultan
  el contenedor de los badges vacíos.
- Añade un **Classic Report** después de Metric Card, con [history-source.sql](history-source.sql),
  plantilla **Collapsible**, inicialmente plegado, **Stretch Report** y
  separadores horizontales. Oculta `SESSION_ID` y `TITLE`. Aplica `YYYY-MM-DD`
  a `PLAYED_ON`. Pega las consultas en Page Designer sin el punto y coma final.

## Comprobar el resultado

Abre **Mi colección** desde Inicio, abre cada juego con su tarjeta y cierra la
ficha antes de abrir la siguiente.

| Juego | Métricas | Badge |
| --- | --- | --- |
| Carcassonne | 2 · 45,0 min · 2026-06-06 | +10 min · warning |
| The Mind | 1 · 18,0 min · 2026-06-27 | -2 min · info |
| Pandemic | 0 · Sin historial · Sin historial | Oculto |

Con Carcassonne, estrecha el diálogo y revisa que las tres tarjetas ocupan todo
el ancho de sus filas. En Chrome con APEX 26.1.0, el diálogo mostró 3 tarjetas
en una fila a 900 y 768 px, 2 + 1 a 600 px y 1 por fila a 390 px, sin
desplazamiento horizontal. El badge positivo aparece en el árbol de
accesibilidad como `status` con el nombre «Diferencia respecto a la duración de
referencia +10 min». The Mind expone el mismo nombre con `-2 min`; Pandemic no
expone ningún badge.

Abre **Historial de partidas** con Enter. Las dos partidas de Carcassonne aparecen
en orden de fecha, con la de 48 minutos primero. Al abrir la siguiente ficha, el
informe vuelve a estar plegado. El de Pandemic muestra el mensaje de historial
vacío.
