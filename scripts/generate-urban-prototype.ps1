# FURY CITY - Urban Prototype Generator
# Generates a deterministic synthetic urban dataset.

$ErrorActionPreference = "Stop"

$intersections = @()
$roads = @()
$buildings = @()
$vehicles = @()
$pedestrians = @()

# 25 intersections in a 5 x 5 grid.
for ($y = 0; $y -lt 5; $y++) {
    for ($x = 0; $x -lt 5; $x++) {
        $id = "FC-INT-{0:D3}" -f ($y * 5 + $x + 1)
        $intersections += @{
            id = $id
            position = @{
                x = $x * 250
                y = $y * 250
                z = 0
            }
        }
    }
}

# 40 road segments: 20 horizontal and 20 vertical.
for ($y = 0; $y -lt 5; $y++) {
    for ($x = 0; $x -lt 4; $x++) {
        $a = "FC-INT-{0:D3}" -f ($y * 5 + $x + 1)
        $b = "FC-INT-{0:D3}" -f ($y * 5 + $x + 2)

        $roads += @{
            id = "FC-ROAD-H-{0:D2}-{1:D2}" -f ($y + 1), ($x + 1)
            start = $a
            end = $b
            width = 12
        }
    }
}

for ($x = 0; $x -lt 5; $x++) {
    for ($y = 0; $y -lt 4; $y++) {
        $a = "FC-INT-{0:D3}" -f ($y * 5 + $x + 1)
        $b = "FC-INT-{0:D3}" -f (($y + 1) * 5 + $x + 1)

        $roads += @{
            id = "FC-ROAD-V-{0:D2}-{1:D2}" -f ($x + 1), ($y + 1)
            start = $a
            end = $b
            width = 12
        }
    }
}

# 64 buildings: four per block.
$buildingIndex = 0

for ($blockY = 0; $blockY -lt 4; $blockY++) {
    for ($blockX = 0; $blockX -lt 4; $blockX++) {
        for ($localY = 0; $localY -lt 2; $localY++) {
            for ($localX = 0; $localX -lt 2; $localX++) {
                $buildingIndex++

                $width = 30
                $depth = 25
                $height = 12 + (($buildingIndex * 7) % 34)

                $buildings += @{
                    id = "FC-BUILDING-{0:D3}" -f $buildingIndex
                    position = @{
                        x = $blockX * 250 + 62.5 + $localX * 125
                        y = $blockY * 250 + 62.5 + $localY * 125
                        z = 0
                    }
                    width = $width
                    depth = $depth
                    height = $height
                }
            }
        }
    }
}

# 50 deterministic vehicle starting positions.
for ($i = 0; $i -lt 50; $i++) {
    $vehicles += @{
        id = "FC-VEHICLE-{0:D3}" -f ($i + 1)
        position = @{
            x = 20 + (($i * 37) % 960)
            y = 20 + (($i * 83) % 960)
            z = 0
        }
        heading = ($i * 37) % 360
    }
}

# 100 deterministic pedestrian starting positions.
for ($i = 0; $i -lt 100; $i++) {
    $pedestrians += @{
        id = "FC-PEDESTRIAN-{0:D3}" -f ($i + 1)
        position = @{
            x = 10 + (($i * 29) % 980)
            y = 10 + (($i * 53) % 980)
            z = 0
        }
    }
}

$dataset = [ordered]@{
    prototype_id = "FC-PROTOTYPE-URBAN-001"
    version = "1.0"
    units = "meters"
    bounds = @{
        width = 1000
        height = 1000
        origin = @{ x = 0; y = 0; z = 0 }
    }
    intersections = $intersections
    roads = $roads
    buildings = $buildings
    vehicles = $vehicles
    pedestrians = $pedestrians
}

$output = Join-Path $PSScriptRoot "..\data\geography\urban-prototype.json"
$output = [System.IO.Path]::GetFullPath($output)

$json = ConvertTo-Json -InputObject $dataset -Depth 10
Set-Content -Path $output -Value $json -Encoding utf8

Write-Host "Dataset generado: $output" -ForegroundColor Green
Write-Host "Intersecciones: $($intersections.Count)"
Write-Host "Calles: $($roads.Count)"
Write-Host "Edificios: $($buildings.Count)"
Write-Host "Vehiculos: $($vehicles.Count)"
Write-Host "Peatones: $($pedestrians.Count)"
