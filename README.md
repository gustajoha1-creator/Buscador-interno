# Buscador de archivos

Aplicación web para buscar archivos por nombre y por el texto que contienen. Elige una carpeta o varios archivos: el contenido compatible se extrae automáticamente en tu dispositivo y las imágenes se procesan con OCR.

## Formatos compatibles

- Texto: TXT, MD, CSV, JSON, HTML, código y formatos similares.
- Imágenes: JPG, PNG, WEBP y GIF, mediante OCR.
- PDF: extrae texto seleccionable; si el PDF es una imagen escaneada, aplica OCR a sus páginas automáticamente.
- Office: DOCX, XLS/XLSX y PPTX. Los formatos antiguos DOC y PPT no están soportados.

Los PDF y documentos Office tienen un límite de 20 MB; los archivos de texto, 5 MB. Se pueden detener los escaneos OCR desde la app.

## Uso y privacidad

Abre `index.html` en un navegador moderno o publícalo en un alojamiento estático. Selecciona los archivos y empieza a buscar. La barra de selección múltiple permite quitar elementos de la app; esto no borra los originales del dispositivo. Los documentos se procesan en el navegador y no se suben. La primera carga requiere conexión a internet para descargar las bibliotecas de lectura y OCR desde CDN.
