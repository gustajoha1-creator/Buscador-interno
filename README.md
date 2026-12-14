# Buscador de archivos

Aplicación web para buscar archivos por nombre y por el texto que contienen. Elige una carpeta o varios archivos: el contenido compatible se extrae automáticamente en tu dispositivo y las imágenes se procesan con OCR.

## Formatos compatibles

- Texto: TXT, MD, CSV, JSON, HTML, código y formatos similares.
- Imágenes: JPG, PNG, WEBP y GIF, mediante OCR.
- PDF: extrae texto seleccionable; si el PDF es una imagen escaneada, aplica OCR a sus páginas automáticamente.
- Office: DOCX, XLS/XLSX y PPTX. Los formatos antiguos DOC y PPT no están soportados.

Los PDF y documentos Office tienen un límite de 20 MB; los archivos de texto, 5 MB. En las imágenes, el OCR amplía y mejora el contraste, y vuelve a intentar con una versión binarizada cuando la confianza es baja. Los modelos locales MobileNet y COCO-SSD identifican objetos y su ubicación aproximada para crear una descripción más amplia; la detección se limita a objetos comunes y puede equivocarse. La primera vez se descargan los modelos y las imágenes se analizan dentro del navegador, sin enviarlas al servicio. Los videos se pueden reproducir en la vista previa. Desde cada archivo o desde la selección múltiple puedes elegir el idioma de destino para traducir el texto reconocido con Google Translate. La lista incluye español, inglés, portugués, francés, alemán, italiano, chino, japonés, coreano, árabe, ruso, hindi, ucraniano, neerlandés y turco. Solo se envía el texto después de pulsar **Abrir traducción**, nunca la imagen. El botón **Buscar similares** abre la opción de compartir la imagen con Google Lens cuando el navegador lo permite; si no, abre Lens para que elijas la imagen manualmente. Para compartir el PDF o video original, pulsa **Compartir original** en el archivo, o **WhatsApp → PDF/video original** en una selección. En teléfonos compatibles se abre el menú del sistema para elegir WhatsApp. La web no puede adjuntar archivos directamente al enlace web de WhatsApp, y en algunos navegadores esta opción no está disponible.

## Uso y privacidad

Abre `index.html` en un navegador moderno o publícalo en un alojamiento estático. Selecciona los archivos y empieza a buscar. La barra de selección múltiple permite quitar elementos de la app; esto no borra los originales del dispositivo. Los archivos que eliges para buscar se procesan en el navegador y no se suben. Solo se publican los archivos que selecciones explícitamente con el botón de la galería. La primera carga requiere conexión a internet para descargar las bibliotecas de lectura y OCR desde CDN.

En la página principal puedes instalar el buscador o añadirlo a la pantalla de inicio. En Android, usa **Instalar aplicación** o **Añadir a pantalla de inicio**; en iPhone/iPad, abre la página en Safari, toca **Compartir** y elige **Añadir a pantalla de inicio**. La app conserva en caché la página principal para abrirla sin conexión, pero OCR, traducción y galería requieren internet.

## Biblioteca compartida

La galería acepta documentos subidos desde el botón **Subir archivo a la galería**. Los archivos cargados intencionalmente se almacenan en un bucket público de Supabase y cualquiera con acceso al sitio puede verlos. Los archivos elegidos para la búsqueda local siguen procesándose en el navegador.

En la biblioteca puedes buscar por nombre o descripción, filtrar por tipo y ordenar por fecha, nombre o tamaño. Cada archivo muestra su formato, tamaño y fecha cuando el servicio los proporciona; archivos publicados manualmente sin esos datos indicarán que no están disponibles.

### Configuración inicial de Supabase

1. Crea un proyecto en Supabase y copia su **Project URL** y su clave **anon/public** (no uses la `service_role`).
2. En `supabase-config.js`, pega esos dos valores en `GALLERY_SUPABASE_URL` y `GALLERY_SUPABASE_ANON_KEY`.
3. En **Authentication → Users**, crea el usuario del administrador con su correo confirmado y una contraseña. Desactiva los registros públicos en los ajustes de autenticación.
4. Abre **SQL Editor**, pega el contenido de `supabase-gallery-setup.sql`, cambia `ADMIN_EMAIL@example.com` por el correo del administrador y ejecuta el script. Esto crea el bucket público y limita las subidas y eliminaciones a ese correo; la lectura es pública.
5. Publica los cambios de la aplicación.

Para subir: abre **Biblioteca compartida → Subir archivo a la galería**, inicia sesión con la cuenta autorizada, elige el archivo, escribe el nombre para mostrar y una descripción, y pulsa **Publicar en la galería**. En cada archivo puedes editar su nombre y descripción, o tocar **Mostrar en inicio** para destacarlo en la página de inicio; puedes destacar varios. Los destacados aparecen en un carrusel con avance automático, controles anterior/siguiente y desplazamiento táctil. El nombre original del objeto almacenado no se cambia. La sesión queda guardada en ese dispositivo. Se aceptan PDF, DOCX, XLS/XLSX, PPTX, imágenes, TXT y CSV de hasta 20 MB.

Para habilitar los campos de nombre y descripción, ejecuta `supabase-gallery-metadata.sql` en **SQL Editor**. La lectura de metadatos es pública y el propietario autenticado puede añadir, editar y eliminar los datos. Desde la sesión autorizada, cada archivo subido —nuevo o que ya estuviera en la galería— tiene un botón **Eliminar archivo**; pide confirmación y primero borra permanentemente el archivo del almacenamiento. Si ya ejecutaste una versión anterior del script, vuelve a ejecutarlo para habilitar la eliminación completa de sus metadatos.

El archivo de configuración solo contiene URL y clave pública de Supabase. Nunca pegues una clave `service_role` en la web. Las políticas SQL son las que protegen las subidas; no las elimines.

La lista `shared-files.json` sigue permitiendo conservar archivos destacados publicados manualmente en `public-files/`. Ejemplo:

```json
{
  "featured": ["public-files/manual.pdf"],
  "files": [
    {
      "path": "public-files/manual.pdf",
      "title": "Manual",
      "description": "Guía de referencia"
    }
  ]
}
```

Los elementos de `featured` aparecen en la página principal; todos los elementos de `files` aparecen en la ventana **Biblioteca compartida**. No publiques documentos confidenciales.
