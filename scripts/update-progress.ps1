$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

$registryPath = "data/schemas/project-progress.json"
$outputPath = "docs/PROJECT-STATUS.md"
$svgPath = "assets/exports/project-progress.svg"
$readmePath = "README.md"

$data = Get-Content $registryPath -Raw | ConvertFrom-Json
$allTasks = @()
$milestoneResults = @()

foreach ($milestone in $data.milestones) {
    $tasks = @($milestone.tasks)
    $completed = @($tasks | Where-Object { $_.status -eq "completed" }).Count
    $total = $tasks.Count
    $percent = if ($total -gt 0) {
        [math]::Round(100 * $completed / $total, 1)
    } else { 0 }

    $milestoneResults += [PSCustomObject]@{
        Id = $milestone.id
        Name = $milestone.name
        Completed = $completed
        Total = $total
        Percent = $percent
    }

    $allTasks += $tasks
}

$totalTasks = $allTasks.Count
$completedTasks = @($allTasks | Where-Object { $_.status -eq "completed" }).Count
$inProgressTasks = @($allTasks | Where-Object { $_.status -eq "in_progress" }).Count
$pendingTasks = @($allTasks | Where-Object { $_.status -eq "pending" }).Count

$globalPercent = if ($totalTasks -gt 0) {
    [math]::Round(100 * $completedTasks / $totalTasks, 1)
} else { 0 }

$updated = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$percentLabel = $globalPercent.ToString("0.0", [Globalization.CultureInfo]::InvariantCulture)
$barWidth = [math]::Round(680 * $globalPercent / 100, 0)

# 2. Generar informe detallado
$reportLines = @(
    "# FURY CITY - Estado del proyecto",
    "",
    "> Avance calculado automáticamente desde el registro de tareas.",
    "",
    "## Progreso global",
    "",
    "**$percentLabel%**",
    "",
    "- Completadas: $completedTasks",
    "- En curso: $inProgressTasks",
    "- Pendientes: $pendingTasks",
    "- Total: $totalTasks",
    "",
    "## Avance por milestone",
    "",
    "| ID | Milestone | Completadas | Total | Avance |",
    "|---|---|---:|---:|---:|"
)

foreach ($item in $milestoneResults) {
    $reportLines += "| $($item.Id) | $($item.Name) | $($item.Completed) | $($item.Total) | $($item.Percent)% |"
}

$reportLines += @(
    "",
    "## Criterio de cálculo",
    "",
    "El porcentaje global es la proporción de tareas completadas sobre el total de tareas registradas. Cada tarea tiene el mismo peso.",
    "",
    "Las tareas en curso no cuentan como completadas.",
    "",
    "El indicador mide el cumplimiento del roadmap registrado, no el porcentaje de código escrito ni la calidad del producto.",
    "",
    "## Última actualización",
    "",
    $updated
)

Set-Content -Path $outputPath -Value ($reportLines -join "`n") -Encoding utf8

# 3. Generar barra gráfica SVG
$svgLines = @(
    '<svg xmlns="http://www.w3.org/2000/svg" width="720" height="66" viewBox="0 0 720 66">',
    '<rect width="720" height="66" rx="10" fill="#111827"/>',
    '<text x="20" y="24" fill="#ffffff" font-family="Arial,sans-serif" font-size="14" font-weight="bold">FURY CITY - ROADMAP PROGRESS</text>',
    "<text x='700' y='24' fill='#ffffff' font-family='Arial,sans-serif' font-size='14' text-anchor='end'>$percentLabel%</text>",
    '<rect x="20" y="38" width="680" height="12" rx="6" fill="#374151"/>',
    "<rect x='20' y='38' width='$barWidth' height='12' rx='6' fill='#168BFF'/>",
    '</svg>'
)

Set-Content -Path $svgPath -Value ($svgLines -join "`n") -Encoding utf8

# 4. Insertar banner y barra en README sin borrar el contenido existente
$headerLines = @(
    '<!-- FURY-CITY:PROJECT-HEADER:START -->',
    '<p align="center">',
    '<img src="assets/exports/Fury%20City_%20Buenos%20Aires%20Sin%20L%C3%ADmites.png" alt="FURY CITY - Buenos Aires Sin Límites" width="100%">',
    '</p>',
    '<p align="center">',
    '<img src="assets/exports/project-progress.svg" alt="FURY CITY roadmap progress" width="100%">',
    '</p>',
    "<p align='center'><b>$completedTasks / $totalTasks tareas completadas</b> | $inProgressTasks en curso | $pendingTasks pendientes</p>",
    "<p align='center'><a href='docs/PROJECT-STATUS.md'>Ver informe completo del progreso</a></p>",
    '<!-- FURY-CITY:PROJECT-HEADER:END -->'
)

$header = $headerLines -join "`n"
$readme = Get-Content $readmePath -Raw
$pattern = '(?s)<!-- FURY-CITY:PROJECT-HEADER:START -->.*?<!-- FURY-CITY:PROJECT-HEADER:END -->'
$match = [regex]::Match($readme, $pattern)

if ($match.Success) {
    $readme = $readme.Substring(0, $match.Index) + $header + $readme.Substring($match.Index + $match.Length)
} else {
    $readme = $header + "`n`n" + $readme
}

Set-Content -Path $readmePath -Value $readme -Encoding utf8

Write-Host "`nFURY CITY - PROGRESO GLOBAL: $percentLabel%" -ForegroundColor Green
Write-Host "Completadas: $completedTasks / $totalTasks"
Write-Host "En curso: $inProgressTasks"
Write-Host "Pendientes: $pendingTasks"
Write-Host "Informe, SVG y README actualizados."
