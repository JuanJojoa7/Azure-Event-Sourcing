# Script para probar la función con eventos bancarios
$url = "http://localhost:7071/api/TestEvent"

# Evento de cuenta creada
$accountCreated = @{
    eventType = "Banking.AccountCreated"
    accountId = "ACC001"
    customerId = "CUST001"
    accountType = "Savings"
    initialBalance = 1000.00
    timestamp = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
} | ConvertTo-Json

# Evento de depósito
$deposit = @{
    eventType = "Banking.MoneyDeposited"
    accountId = "ACC001"
    amount = 500.00
    description = "Salary deposit"
    timestamp = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
} | ConvertTo-Json

# Evento de retiro
$withdrawal = @{
    eventType = "Banking.MoneyWithdrawn"
    accountId = "ACC001"
    amount = 200.00
    description = "ATM withdrawal"
    timestamp = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
} | ConvertTo-Json

Write-Host "=== Probando eventos bancarios ===" -ForegroundColor Green

Write-Host "`n1. Probando creación de cuenta..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri $url -Method POST -Body $accountCreated -ContentType "application/json"
    Write-Host "✅ Respuesta: $response" -ForegroundColor Green
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n2. Probando depósito..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri $url -Method POST -Body $deposit -ContentType "application/json"
    Write-Host "✅ Respuesta: $response" -ForegroundColor Green
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n3. Probando retiro..." -ForegroundColor Cyan
try {
    $response = Invoke-RestMethod -Uri $url -Method POST -Body $withdrawal -ContentType "application/json"
    Write-Host "✅ Respuesta: $response" -ForegroundColor Green
} catch {
    Write-Host "❌ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`nRevisa los logs en el terminal donde ejecutaste 'func host start' para ver los detalles." -ForegroundColor Yellow
