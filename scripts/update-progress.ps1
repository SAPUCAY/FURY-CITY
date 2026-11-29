$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

$registryPath = "data/schemas/project-progress.json"
$outputPath = "docs/PROJECT-STATUS.md"

$data = Get-Content $registryPath -Raw | ConvertFrom-Json

$allTasks = @()
$milestoneResults = @()

foreach ($milestone in $data.milestones) {
    $tasks = @($milestone.tasks)
    $completed = @($tasks | Where-Object status -eq "completed").Count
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
$completedTasks = @($allTasks | Where-Object status -eq "completed").Count
$inProgressTasks = @($allTasks | Where-Object status -eq "in_progress").Count
$pendingTasks = @($allTasks | Where-Object status -eq "pending").Count

$globalPercent = if ($totalTasks -gt 0) {
    [math]::Round(100 * $completedTasks / $totalTasks, 1)
} else { 0 }

$updated = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

$report = @"
# FURY CITY — Estado del proyecto

> Avance calculado automáticamente desde el registro de tareas.

## Progreso global

**$globalPercent%**

- Completadas: $completedTasks
- En curso: $inProgressTasks
- Pendientes: $pendingTasks
- Total: $totalTasks

## Avance por milestone

| ID | Milestone | Completadas | Total | Avance |
|---|---|---:|---:|---:|
"@

foreach ($item in $milestoneResults) {
    $report += "`n| $($item.Id) | $($item.Name) | $($item.Completed) | $($item.Total) | $($item.Percent)% |"
}

$report += @"

## Criterio de cálculo

El porcentaje global es la proporción de tareas completadas sobre el total de tareas registradas. Cada tarea tiene el mismo peso.

Las tareas en curso no cuentan como completadas.

El indicador mide el cumplimiento del roadmap registrado, no el porcentaje de código escrito ni la calidad del producto.

## Última actualización

$updated
"@

Set-Content $outputPath $report -Encoding utf8

Write-Host "`nFURY CITY - PROGRESO GLOBAL: $globalPercent%" -ForegroundColor Green
Write-Host "Completadas: $completedTasks / $totalTasks"
Write-Host "En curso: $inProgressTasks"
Write-Host "Pendientes: $pendingTasks"

$milestoneResults | Format-Table -AutoSize

Write-Host "Informe actualizado: $outputPath"
