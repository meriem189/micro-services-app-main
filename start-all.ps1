# Script de démarrage des microservices
# Ordre de démarrage: Config -> Discovery -> Gateway -> Services

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Démarrage des Microservices" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Config Service (port 9998)
Write-Host "[1/6] Démarrage du Config Service (port 9998)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\config-service'; mvn spring-boot:run" -WindowStyle Normal
Start-Sleep -Seconds 15

# 2. Discovery Service (port 8761)
Write-Host "[2/6] Démarrage du Discovery Service (port 8761)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\discovery-service'; mvn spring-boot:run" -WindowStyle Normal
Start-Sleep -Seconds 20

# 3. Gateway Service (port 8088)
Write-Host "[3/6] Démarrage du Gateway Service (port 8088)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\gatewey-service'; mvn spring-boot:run" -WindowStyle Normal
Start-Sleep -Seconds 15

# 4. Customer Service (port 8081)
Write-Host "[4/6] Démarrage du Customer Service (port 8081)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\customer-service'; mvn spring-boot:run" -WindowStyle Normal
Start-Sleep -Seconds 5

# 5. Inventory Service (port 8082)
Write-Host "[5/6] Démarrage de l'Inventory Service (port 8082)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\inventory-service'; mvn spring-boot:run" -WindowStyle Normal
Start-Sleep -Seconds 5

# 6. Billing Service (port 8083)
Write-Host "[6/6] Démarrage du Billing Service (port 8083)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\billing-service'; mvn spring-boot:run" -WindowStyle Normal

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Tous les services sont en cours de démarrage!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "URLs importantes:" -ForegroundColor Cyan
Write-Host "  - Eureka Dashboard: http://localhost:8761" -ForegroundColor White
Write-Host "  - Gateway: http://localhost:8088" -ForegroundColor White
Write-Host "  - Config Service: http://localhost:9998" -ForegroundColor White
Write-Host ""
Write-Host "Attendez 1-2 minutes pour que tous les services s'enregistrent dans Eureka" -ForegroundColor Yellow
Write-Host ""
Write-Host "Appuyez sur une touche pour démarrer le frontend Angular..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

# 7. Frontend Angular (port 4200)
Write-Host ""
Write-Host "Démarrage du Frontend Angular (port 4200)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\frontend'; npm start" -WindowStyle Normal

Write-Host ""
Write-Host "Frontend Angular: http://localhost:4200" -ForegroundColor Green
Write-Host ""
Write-Host "Appuyez sur une touche pour fermer cette fenêtre..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
