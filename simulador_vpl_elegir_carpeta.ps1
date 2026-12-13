param([string]$Raiz)

# --- Elegir carpeta ---
Add-Type -AssemblyName System.Windows.Forms
$dialogo = New-Object System.Windows.Forms.FolderBrowserDialog
$dialogo.Description = "Elegi la carpeta del proyecto"
$dialogo.SelectedPath = $Raiz

$ventana = New-Object System.Windows.Forms.Form -Property @{ TopMost = $true }
if ($dialogo.ShowDialog($ventana) -ne 'OK') { Write-Host "Cancelado"; exit }

Set-Location -LiteralPath $dialogo.SelectedPath
$relativa = $PWD.Path -replace [regex]::Escape($Raiz), '.'
Write-Host "`n Carpeta elegida: $relativa " -ForegroundColor Black -BackgroundColor Yellow

# --- Verificar archivos ---
$exe = ".\build\Debug\outDebug.exe"
if (-not (Test-Path $exe)) { Write-Host "No existe $exe" -ForegroundColor Red; exit 1 }
if (-not (Test-Path casos.txt)) { Write-Host "No existe casos.txt" -ForegroundColor Red; exit 1 }

# --- Leer casos ---
$casos = @()
$campo = $null
foreach ($l in Get-Content casos.txt -Encoding UTF8) {
    if ($l -match '^\s*case\s*=\s*(.*)$') {
        $c = @{ nombre = $Matches[1]; input = @(); output = @() }
        $casos += $c
        $campo = $null
    } elseif ($l -match '^\s*(input|output)\s*=\s?(.*)$') {
        $campo = $Matches[1]
        if ($Matches[2] -ne '') { $c[$campo] += $Matches[2] }
    } elseif ($campo) {
        $c[$campo] += $l
    }
}

# --- Probar ---
$ok = 0
foreach ($c in $casos) {
    # Quitar espacios al final de cada renglon
    $esperado = (($c.output -join "`n") -replace '(?m)[ \t\r]+$', '').TrimEnd()
    $salida = ((($c.input | & $exe) -join "`n") -replace '(?m)[ \t\r]+$', '').TrimEnd()

    if ($salida -ceq $esperado) {
        $ok++
        Write-Host "$($c.nombre): OK" -ForegroundColor Green
    } else {
        Write-Host "$($c.nombre): FALLO" -ForegroundColor Red

        Write-Host "Entrada:"
        $c.input | ForEach-Object { Write-Host $_ }

        Write-Host ""

        Write-Host "Esperado:"
        $esperado -split "`r?`n" | ForEach-Object { Write-Host $_ }

        Write-Host ""

        Write-Host "Obtenido:"
        $salida -split "`r?`n" | ForEach-Object { Write-Host $_ }

        Write-Host ""
    }
}
# --- Nota ---
$total = $casos.Count
$nota = 0
if ($total -gt 0) {
    $nota = [math]::Round(100 * $ok / $total, [MidpointRounding]::AwayFromZero)
}

$color = if ($nota -eq 100) { "Green" } elseif ($nota -ge 60) { "Yellow" } else { "Red" }

Write-Host "`n$ok de $total correctos"
Write-Host "Nota: $nota / 100" -ForegroundColor $color