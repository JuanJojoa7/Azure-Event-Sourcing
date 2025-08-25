# Script para probar Azure Function desplegada
param(
    [Parameter(Mandatory=$true)]
    [string]$FunctionAppName,
    
    [string]$FunctionKey = "" # Opcional si tienes clave de función
)

$baseUrl = "https://$FunctionAppName.azurewebsites.net"

# URLs de las funciones
$testEventUrl = "$baseUrl/api/TestEvent"
if ($FunctionKey) {
    $testEventUrl += "?code=$FunctionKey"
}

Write-Host "=== Probando Azure Function Desplegada ===" -ForegroundColor Green
Write-Host "Function App: $FunctionAppName" -ForegroundColor Cyan
Write-Host "URL Base: $baseUrl" -ForegroundColor Cyan

# Prueba GET simple
Write-Host "`n1. Probando GET simple..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri $testEventUrl -Method GET
    Write-Host "✅ GET exitoso: $response" -ForegroundColor Green
} catch {
    Write-Host "❌ Error GET: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.Exception.Response.StatusCode) {
        Write-Host "Status Code: $($_.Exception.Response.StatusCode)" -ForegroundColor Red
    }
}

# Prueba POST con evento bancario
Write-Host "`n2. Probando POST con evento bancario..." -ForegroundColor Yellow
$bankingEvent = @{
    eventType = "Banking.AccountCreated"
    accountId = "ACC12345" 
    customerId = "CUST67890"
    accountType = "Savings"
    initialBalance = 1500.00
    timestamp = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss.fffZ")
    description = "Nueva cuenta creada desde prueba HTTP"
} | ConvertTo-Json

try {
    $headers = @{
        'Content-Type' = 'application/json'
    }
    
    $response = Invoke-RestMethod -Uri $testEventUrl -Method POST -Body $bankingEvent -Headers $headers
    Write-Host "✅ POST exitoso: $response" -ForegroundColor Green
} catch {
    Write-Host "❌ Error POST: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.Exception.Response.StatusCode) {
        Write-Host "Status Code: $($_.Exception.Response.StatusCode)" -ForegroundColor Red
    }
}

Write-Host "`n=== Información Adicional ===" -ForegroundColor Magenta
Write-Host "• Para ver logs en Azure: Portal Azure > Function App > Monitor > Logs"
Write-Host "• Para Event Grid: necesitarás configurar un Event Grid Topic y suscripción"
Write-Host "• URL completa de prueba: $testEventUrl"
