<!-- FURY-CITY:PROJECT-HEADER:START -->
<p align="center">
<img src="assets/exports/Fury%20City_%20Buenos%20Aires%20Sin%20L%C3%ADmites.png" alt="FURY CITY - Buenos Aires Sin Límites" width="100%">
<img src="assets/exports/argentina-dusk.jpg" alt="FURY CITY - Argentina Dusk" width="100%">
</p>
<p align="center">
<img src="assets/exports/project-progress.svg" alt="FURY CITY roadmap progress" width="100%">
</p>
<p align='center'><b>6 / 40 tareas completadas</b> | 1 en curso | 33 pendientes</p>
<p align='center'><a href='docs/PROJECT-STATUS.md'>Ver informe completo del progreso</a></p>
<!-- FURY-CITY:PROJECT-HEADER:END -->


# FURY CITY - Create initial documentation files

$readme = @'
# FURY CITY

### Una ciudad. Una comunidad. Construida entre todos.

FURY CITY es un proyecto comunitario de desarrollo de videojuegos de mundo abierto inspirado en Buenos Aires y su área metropolitana.

El proyecto busca construir una experiencia urbana original mediante el desarrollo colaborativo de software, sistemas de simulación, entornos tridimensionales y herramientas de creación.

## Visión

Desarrollar un mundo virtual urbano, reconocible, detallado y dinámico, con una arquitectura técnica modular y una comunidad abierta de colaboradores.

## Territorio

El mundo de FURY CITY toma como referencia:

- Ciudad Autónoma de Buenos Aires.
- Zona Norte del Gran Buenos Aires.
- Zona Oeste del Gran Buenos Aires.
- Zona Sur del Gran Buenos Aires.

La geografía real servirá como referencia, con adaptaciones para el diseño del mundo y la jugabilidad.

## Áreas de desarrollo

- Arquitectura de software.
- Geografía y sistemas urbanos.
- Modelado 3D y entornos.
- Vehículos y conducción.
- Tráfico y transporte.
- Inteligencia artificial.
- Simulación urbana.
- Misiones y narrativa.
- Audio y diseño ambiental.
- Herramientas de desarrollo.

## Tecnología

El motor de videojuegos todavía no ha sido seleccionado.

La arquitectura inicial buscará mantener los datos, herramientas y sistemas independientes del motor siempre que sea posible.

## Comunidad

El proyecto está abierto a programadores, diseñadores, artistas 3D, ingenieros, estudiantes, investigadores y entusiastas.

El idioma principal de documentación y coordinación es el castellano.

## Propiedad intelectual

FURY CITY es una propiedad intelectual original e independiente.

No es un producto oficial ni está afiliado a otras franquicias de videojuegos.

## Estado

Fundación y arquitectura inicial.
'@

$gitignore = @'
# Operating systems
.DS_Store
Thumbs.db
Desktop.ini

# Editors
.vscode/
.idea/

# Temporary files
*.tmp
*.temp
*.bak
*.log

# Build outputs
build/
dist/
bin/
obj/

# Cache
.cache/
__pycache__/
.pytest_cache/

# Environment files
.env
.env.*
!.env.example

# Large local working files
*.blend1
*.blend2
'@

$gitattributes = @'
# Normalize text files
* text=auto

# Explicit line endings
*.md text eol=lf
*.json text eol=lf
*.yaml text eol=lf
*.yml text eol=lf
*.py text eol=lf
*.cpp text eol=lf
*.h text eol=lf
*.cs text eol=lf
*.xml text eol=lf

# Binary assets
*.png binary
*.jpg binary
*.jpeg binary
*.tif binary
*.tiff binary
*.glb binary
*.fbx binary
*.wav binary
*.ogg binary
'@

$editorconfig = @'
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
indent_style = space
indent_size = 4

[*.md]
trim_trailing_whitespace = false
'@

Set-Content -Path "README.md" -Value $readme -Encoding utf8
Set-Content -Path ".gitignore" -Value $gitignore -Encoding utf8
Set-Content -Path ".gitattributes" -Value $gitattributes -Encoding utf8
Set-Content -Path ".editorconfig" -Value $editorconfig -Encoding utf8

Write-Host "Initial files created successfully!" -ForegroundColor Green

# Open the project in VS Code
code .


