
$ErrorActionPreference = "Continue"

Set-Location $PSScriptRoot

Write-Host "SECTOR 9 AUTO SYNC" -ForegroundColor Green
Write-Host "Detectando cambios cada 3 segundos..."
Write-Host "Presiona CTRL+C para detener."

while ($true) {
    Start-Sleep -Seconds 3

    $changes = git status --porcelain

    if ($changes) {
        Write-Host "Cambios detectados. Subiendo..." -ForegroundColor Yellow

        git add -A

        git diff --cached --quiet

        if ($LASTEXITCODE -ne 0) {
            git commit -m "Actualizacion automatica Sector 9"

            if ($LASTEXITCODE -eq 0) {
                git push origin main

                if ($LASTEXITCODE -eq 0) {
                    Write-Host "PUBLICADO CORRECTAMENTE" -ForegroundColor Green
                }
                else {
                    Write-Host "ERROR AL PUBLICAR" -ForegroundColor Red
                }
            }
        }
    }
}
