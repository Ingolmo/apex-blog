# Cards e imágenes privadas en Object Storage

Laboratorio de APEX Unboxed para la serie «¿A qué jugamos?». Incluye el export
incremental de APEX y los scripts para instalarlo sobre la aplicación de la serie.

[Leer el artículo en APEX Unboxed](https://juanl.hashnode.dev/oracle-apex-cards-imagenes-oci-object-storage).

## Qué añade

Mi colección (20), ficha con edición de título/edición y archivo (21), y entrega autenticada
de imágenes (23). La imagen se guarda en OCI; Oracle conserva la referencia, crédito y
descripción. Incluye Navigation Menu y Navegación de inicio de la app del blog.

## Requisitos

- Oracle APEX 26.1 y Universal Theme, sobre la app ¿A qué jugamos? de los artículos previos.
- Base sintética de 28 juegos y 32 sesiones en [el laboratorio NL2IR](../nl2ir-a-que-jugamos). No reinstalar sus datos
  sobre una app que ya utilizas.
- Bucket dedicado Standard, privado; comprobar región principal y cuota gratuita disponible.
- Permisos de salida HTTPS desde Oracle y cadena de confianza válida para OCI. En el entorno
  local se verificó el acceso existente; no se incluyen cambios globales de ACL o wallet.
- Usuario OCI dedicado, grupo y política limitada al bucket.

## Instalación incremental

1. Exporta un respaldo recuperable de tu app y comprueba que las páginas 20, 21 y 23 están
   libres o corresponden a este incremento. El component export reemplaza esas páginas y
   las dos listas de navegación: úsalo solo sobre la misma base del ejemplo. Si has
   personalizado esas listas, incorpora sus nuevas entradas manualmente.
2. Conecta SQLcl al esquema de parsing. Ejecuta `@install.sql`, `@bucket-config.sql` y
   `@game-media-api.sql`. El primer script no reinstala juegos ni sesiones. El de
   configuración crea una tabla nueva; ejecútalo una vez. Comprueba que `NL2IR_GAME_MEDIA_API` (especificación y cuerpo) quede en estado
   `VALID` y revisa `USER_ERRORS` si hay errores.
3. En OCI, Object Storage → Buckets, selecciona el compartimento y crea el bucket con
   Storage Tier **Standard** y Visibility **Private**. En Identity & Security → Domains,
   abre tu dominio, crea el grupo y el usuario técnico y añade ese usuario al grupo. Usa
   tu propio correo; la cuenta técnica del autor no forma parte del ejemplo descargable. Adapta `iam-policy.txt` al nombre de
   dominio/grupo/bucket; revisa que no existan otras políticas que amplíen su acceso.
   No concedas permiso de borrado para las operaciones de este ejemplo.
4. Abre el usuario técnico → API Keys → Add API Key. Genera el par o carga tu clave
   pública. Conserva la privada fuera del repositorio y anota el fingerprint, User OCID y
   Tenancy OCID del Configuration File Preview. La clave pública se registra en OCI; la
   privada se utilizará en la Web Credential de APEX.
5. En Workspace Utilities → Web Credentials crea **OCI Native Authentication**, nombre
   OCI Game Covers, Static ID `oci_game_covers`. Completa OCI User ID, OCI Private Key,
   OCI Tenancy ID y fingerprint. Restringe Valid for URLs a la base exacta del bucket,
   terminada en `/o/`. La clave no se distribuye con el export.
6. Copia `configure.sql.example` a `local-config.sql`, configura app, base del bucket y
   usuario editor APEX; ejecuta ese archivo local. La configuración del editor se comprueba
   en PL/SQL, además de la autorización de interfaz.
7. Importa `application-components.sql` desde Builder/SQLcl en la app del ejemplo. El export
   procede de APEX 26.1; no es una plantilla para importar sobre cualquier app de otra versión.
   Ajusta workspace, schema e ID mediante APEX_APPLICATION_INSTALL si tu destino difiere.
8. Sube los dos archivos de `static/` a Shared Components → Static Application Files.
9. Abre Mi colección desde Inicio. Abre Azul, elige `upload-assets/azul-lab-v1.png`, indica
   el crédito propio y confirma el uso. Guarda y comprueba la imagen.

## Pruebas que debe reproducir el lector

- Sin imagen: placeholder local, título y edición visibles.
- Guardar sin archivo conserva la referencia anterior.
- Primera subida y sustitución con v2: PUT autenticado, GET y comparación de bytes antes
  de actualizar la referencia. Las claves nuevas evitan sobrescribir objetos.
- Retirar imagen: desactiva la referencia; no borra el objeto.
- URL directa de objeto privado: acceso anónimo denegado.
- Usuario distinto del editor: puede consultar la colección compartida, pero no editarla.
- Tipo/tamaño no admitidos o falta de confirmación: rechazo en servidor.
- Objeto ausente: fallback de imagen sin bucles.
- Abrir varios juegos: sin arrastrar el ID anterior.

## Alcance y límites

La colección es sintética y compartida. No hay estanterías privadas ni autorización por
propietario de juego. Para documentos privados por usuario hay que añadir esa comprobación
también en la entrega del archivo. Aquí la página de imagen exige sesión y checksum.

Cabecera de archivo y tamaño son controles limitados; no sustituyen un decodificador o un
análisis antimalware. El editor del laboratorio es un único curador configurado en servidor.
No se implementa resolución optimista de ediciones concurrentes.

Oracle y OCI no comparten una transacción: un objeto subido puede quedar sin referencia si
la operación de base falla después. No hay limpieza ni borrado automáticos. Las imágenes de
`upload-assets` son propias y marcadas como laboratorio, no carátulas oficiales.

El recorrido se ha ejecutado en DEV_BLOG con APEX 26.1: sustitución desde el formulario,
retirada, restauración y rechazo de un archivo con extensión PNG pero cabecera inválida.
El objeto subido coincide byte a byte con la imagen v2 (11.850 bytes). El bucket queda privado.

La ficha usa Reload on Submit = Always y acciones nativas Submit Page. El identificador
oculto pertenece a la región del formulario. Al cerrar se recarga la colección para
regenerar las URLs y sus checksums.
