# FotoDex

FotoDex es una aplicación web móvil instalable (PWA) para registrar observaciones de animales.

## Abrir e instalar FotoDex

Abre la versión publicada en [FotoDex](https://sergiogimeenez18-coder.github.io/FotoDex/). En el móvil puedes usarla directamente desde el navegador o añadirla a la pantalla de inicio:

- **Android (Chrome):** abre el enlace, pulsa **⋮** y elige **Instalar aplicación** o **Añadir a pantalla de inicio**.
- **iPhone (Safari):** abre el enlace, pulsa **Compartir** y elige **Añadir a pantalla de inicio**.

La primera carga necesita conexión a internet. Después se puede abrir la interfaz básica sin conexión; iniciar sesión, sincronizar capturas, explorar publicaciones de la comunidad e identificar animales necesitan conexión.

## Funciones disponibles en esta versión

- Capturar una foto con la cámara del móvil o seleccionarla desde la galería.
- Usar una navegación inferior accesible por teclado y con espacio reservado para la zona segura de los móviles.
- Usar FotoDex en tema oscuro por defecto o cambiar al tema claro con el botón de sol/luna; la elección queda guardada en el dispositivo.
- Iniciar una captura desde la ficha de cualquier especie pendiente; sus datos se rellenan al elegir la foto.
- Recibir sugerencias de especies al escribir, elegirlas con teclado o pantalla táctil y completar automáticamente sus datos disponibles.
- Al aceptar una identificación con IA, reutilizar el hábitat de una ficha coincidente de tu colección.
- Evitar fechas futuras en capturas nuevas; las fichas antiguas conservan su fecha al editarlas.
- Reducir las imágenes a un máximo inicial de 1920 px y ajustar progresivamente calidad y tamaño hasta mantener cada JPEG por debajo de 1,5 MB; la vista previa indica el peso final frente al límite y las dimensiones.
- Crear, editar, consultar y eliminar fichas con nombre común y científico, grupo, hábitat, país, lugar, fecha y notas.
- Consultar todas las fotos guardadas de una especie desde su ficha y abrir cada observación individual.
- Compartir una fotografía desde su ficha con el menú del móvil, cuando el navegador lo permite; el envío no incluye la ubicación precisa.
- Abrir desde cada notificación la captura que recibió un me gusta o comentario, o el perfil del nuevo seguidor.
- Seguir conversaciones con un contador de caracteres, carga protegida frente a cambios rápidos de captura y borrado de comentarios propios con confirmación.
- Abrir la ficha completa de una especie desde una captura; si has aceptado datos de GBIF, verás también su clase, orden y familia.
- Ampliar las fotos de las fichas a pantalla completa sin recortar su encuadre.
- Ampliar a pantalla completa la vista previa de una foto antes de guardar la captura.
- Guardar las fichas e imágenes en IndexedDB del navegador. La ubicación precisa es opcional y permanece en el dispositivo.
- Consultar una estimación del espacio usado por FotoDex en el navegador y pedir que se conserve frente a limpiezas automáticas, si el navegador lo permite.
- Explorar la colección con búsqueda por nombre común, científico o clasificación, filtros por grupo, estado, hábitat, año, clase, orden, familia, país y fichas pendientes de nombre científico, además de ordenar por fecha o nombre.
- Cargar más publicaciones comunitarias en páginas de 40, sin descargar toda la comunidad de golpe.
- Ver cuántas capturas de la comunidad se han cargado y entender si una búsqueda sin resultados necesita cargar otra página.
- Recorrer las capturas de un perfil por páginas y consultar el total visible respetando su privacidad.
- Explorar una lista principal de 853 nombres del documento aportado: 620 aves, 152 mamíferos, 78 reptiles y 3 de otros grupos, con carga progresiva para mantener ágil la colección en móvil.
- Añadir, editar o quitar especies propias mientras no tengan capturas guardadas; las copias conservan sus descripciones y los datos científicos consultados.
- Consultar en GBIF nombres científicos y clasificación; las coincidencias deben revisarse y solo se guardan al aceptarlas.
- Crear una cuenta e iniciar sesión con correo y contraseña, restablecer una contraseña perdida y guardar nuevas capturas en Supabase.
- Confirmar la cuenta desde el correo, reenviar el enlace de confirmación y recibir mensajes claros ante errores comunes de acceso.
- Elegir si una captura es privada, visible para seguidores o pública; la foto vive en un bucket privado.
- Cambiar la privacidad de una captura sincronizada desde su ficha, sin tener que volver a editarla.
- Seguir a otros usuarios, dar me gusta y comentar capturas compartidas desde el feed o desde su ficha ampliada.
- Consultar desde el perfil las listas de seguidores y de personas seguidas, abrir sus perfiles y seguir o dejar de seguir desde esas listas.
- Filtrar y ordenar las capturas de la comunidad por grupo, hábitat, país, antigüedad, me gusta y comentarios, con contador y botón para limpiar filtros.
- Añadir a tu lista especies que descubras en capturas de la comunidad, sin copiar notas ni ubicaciones.
- Ver notificaciones de nuevos seguidores, me gusta y comentarios en tus capturas.
- Buscar exploradores por nombre visible o nombre de usuario y seguir/dejar de seguir desde los resultados.
- Pedir hasta tres sugerencias de identificación animal a partir de una copia reducida de la foto; la persona elige cuál aplicar y revisa los datos antes de guardar.
- Descargar y restaurar copias JSON de las capturas guardadas en el dispositivo; las ubicaciones precisas se excluyen a menos que se elija incluirlas.
- Migrar voluntariamente las capturas locales antiguas a la cuenta; durante la migración se guardan como privadas.
- Instalar la aplicación y abrir su interfaz básica sin conexión después de cargarla.
- Instalar FotoDex desde el navegador compatible o consultar los pasos para añadirla a la pantalla de inicio en Safari.

## Limitaciones actuales

La lista de animales contiene nombres comunes aportados por el usuario; los nombres científicos y hábitats están pendientes de enriquecerse con fuentes fiables. La búsqueda taxonómica usa GBIF: prioriza coincidencias exactas en español y, si no las encuentra, ofrece hasta cinco nombres comunes parecidos para revisar; nunca aplica una coincidencia por sí sola. La recuperación de contraseña necesita que Supabase pueda enviar correos y que la URL de FotoDex esté permitida en su configuración de redirecciones. La identificación asistida requiere iniciar sesión y configurar `OPENAI_API_KEY` como secreto de la función Edge `identify-animal` en Supabase. La función limita cada cuenta a 25 identificaciones al día para controlar el gasto. La clave nunca va en el navegador ni en el repositorio. La suscripción de ChatGPT no incluye uso de la API; OpenAI factura ese uso por separado. FotoDex solo manda una copia JPEG reducida cuando se pulsa **Identificar animal**; no manda coordenadas GPS. Las sugerencias pueden ser erróneas y deben revisarse. Las copias descargadas incluyen las fotos; el GPS exacto se excluye salvo que se marque la casilla para incluirlo. Al restaurar una copia, las capturas se añaden al dispositivo como privadas y no se sincronizan automáticamente. Las publicaciones con la etiqueta «ejemplo» son contenido ilustrativo, no identificaciones científicas confirmadas.

Las capturas guardadas sin sesión solo existen en ese navegador y pueden perderse al borrar los datos del sitio. La estimación de espacio no es exacta y el navegador puede rechazar la solicitud de conservación; mantén copias de seguridad. La ubicación GPS exacta se guarda en una tabla privada y las políticas de seguridad permiten verla solo al dueño; el país y lugar aproximado siguen los permisos de visibilidad de la captura. En el plan gratuito de Supabase, un proyecto inactivo puede pausarse y hay que reactivarlo desde Supabase para recuperar el inicio de sesión y la sincronización.

El esquema de nube está en `supabase/initial-schema.sql`. El proyecto Supabase FotoDex está activo y sus tablas tienen RLS habilitado. La app usa una clave publicable; nunca se debe añadir una clave `secret` o `service_role` al código del navegador.

Las fotos de perfil se guardan comprimidas en el bucket privado `captures`; la app crea enlaces temporales y la política permite leer solo las imágenes vinculadas a capturas o perfiles. Puedes cambiar tu imagen desde Perfil → icono de cámara. La función de identificación está en `supabase/functions/identify-animal/index.ts` y usa la API Responses de OpenAI con `gpt-5.4-mini`. Para activarla, crea una clave de API de OpenAI y añádela en **Supabase → Edge Functions → Secrets** con el nombre `OPENAI_API_KEY`. No pegues esa clave en GitHub ni en el chat. No se realiza ninguna llamada de identificación mientras no se pulse el botón.

## Preparar el acceso por correo

En Supabase, abre **Authentication → URL Configuration** y configura como **Site URL** y URL de redirección:

`https://sergiogimeenez18-coder.github.io/FotoDex/`

La confirmación por correo depende de esos ajustes y del proveedor de correo configurado en el proyecto.

## Publicar con GitHub Pages

Configura GitHub Pages para desplegar desde la rama principal y la carpeta raíz. La web usa rutas relativas para funcionar bajo la ruta `/FotoDex/` del proyecto.
