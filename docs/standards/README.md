# Estándares y convenciones

## 1. Idioma

- Documentación y coordinación: castellano.
- Código, nombres de variables e identificadores técnicos: preferentemente inglés.
- Los términos técnicos podrán conservar su denominación internacional.

## 2. Codificación y archivos

- UTF-8.
- Finales de línea LF.
- Archivos de texto con salto de línea final.
- No incorporar archivos temporales ni secretos.

## 3. Unidades

Utilizar el Sistema Internacional (SI) en documentación, datos y cálculos.

Las excepciones exigidas por herramientas o formatos deberán documentarse.

## 4. Identificadores

Los identificadores deberán ser únicos, estables y descriptivos.

Prefijos conceptuales:
- FC-: identificadores generales de FURY CITY.
- FC-ASSET-: recursos.
- FC-DATA-: conjuntos de datos.
- FC-TEST-: pruebas.

Ejemplo: FC-ASSET-BUILDING-0001.

## 5. Formatos de intercambio propuestos

- GeoJSON: datos geográficos compatibles.
- JSON: datos estructurados.
- YAML: configuración legible.
- glTF/GLB: intercambio de modelos 3D.
- PNG/TIFF: imágenes y texturas según necesidad.
- WAV/OGG: audio según etapa de producción.
- Markdown: documentación.

Los formatos definitivos dependerán de los requisitos de cada herramienta y del motor elegido.

## 6. Recursos

Conservar archivos fuente editables cuando sea posible.

Separar originales de exportaciones. Registrar autoría, procedencia, versión y licencia de cada recurso externo o incorporado.

## 7. Código

- Funciones y clases con responsabilidades claras.
- Evitar duplicación innecesaria.
- Documentar interfaces públicas.
- Añadir pruebas cuando corresponda.
- No introducir dependencias sin justificar su necesidad.

## 8. Git

- main: rama estable.
- feature/: nuevas funcionalidades.
- fix/: correcciones.
- docs/: documentación.
- assets/: recursos.

Los cambios importantes se integrarán mediante revisión antes de incorporarse a main.
