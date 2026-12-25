
$ErrorActionPreference = "Continue"

$repo = $PSScriptRoot
$branch = "main"

Set-Location $repo

# Comprobar repositorio
git rev-parse --is-inside-work-tree | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Esta carpeta no es un repositorio Git."
    exit
}

Write-Host "==================================" -ForegroundColor Cyan
Write-Host " SECTOR 9 - AUTO SYNC" -ForegroundColor Green
Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Vigilando: $repo"
Write-Host "Repositorio: BrunoDev-var/sector-9"
Write-Host "Intervalo: 5 segundos"
Write-Host "Presiona CTRL+C para detener."
Write-Host ""

while ($true) {
    Start-Sleep -Seconds 5

    $changes = git status --porcelain

    if ($changes) {
        Write-Host "Cambios detectados..." -ForegroundColor Yellow

        # Esperar a que terminen de guardarse los archivos
        Start-Sleep -Seconds 2

        git add -A
        git diff --cached --quiet

        if ($LASTEXITCODE -ne 0) {
            git commit -m "Auto update Sector 9"

            if ($LASTEXITCODE -eq 0) {
                git push origin $branch

                if ($LASTEXITCODE -eq 0) {
                    Write-Host "WEB ACTUALIZADA EN GITHUB" -ForegroundColor Green
                }
                else {
                    Write-Host "Error al subir. Revisa tu conexion o GitHub." -ForegroundColor Red
                }
            }
        }
    }
}
