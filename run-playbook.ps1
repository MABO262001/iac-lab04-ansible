Write-Host "=== Laboratorio Ansible - Contenedor Apache ===" -ForegroundColor Green
Write-Host ""

$existingContainer = docker ps -a --filter "name=apache_local" --format "{{.Names}}"

if ($existingContainer -eq "apache_local") {
    Write-Host "Contenedor 'apache_local' ya existe. Verificando estado..." -ForegroundColor Yellow
    
    $containerStatus = docker ps --filter "name=apache_local" --format "{{.Status}}"
    
    if ($containerStatus) {
        Write-Host "Contenedor ya está corriendo. Nada que hacer (IDEMPOTENCIA)." -ForegroundColor Green
    } else {
        Write-Host "Iniciando contenedor existente..." -ForegroundColor Blue
        docker start apache_local
    }
} else {
    Write-Host "Creando y ejecutando nuevo contenedor Apache..." -ForegroundColor Blue
    docker run -d --name apache_local -p 8095:80 httpd:latest
}

Write-Host ""
Write-Host "=== Estado final ===" -ForegroundColor Green
docker ps --filter "name=apache_local"

Write-Host ""
Write-Host "Apache disponible en: http://localhost:8095" -ForegroundColor Cyan
Write-Host ""
Write-Host "Para detener el servicio, ejecuta: docker stop apache_local" -ForegroundColor Yellow