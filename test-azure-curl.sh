#!/bin/bash
# Script para probar Azure Function con curl

# Cambiar estos valores por los tuyos
FUNCTION_APP_NAME="tu-function-app-name"
FUNCTION_KEY=""  # Opcional, solo si tienes función con AuthLevel.Function

BASE_URL="https://${FUNCTION_APP_NAME}.azurewebsites.net"
TEST_URL="${BASE_URL}/api/TestEvent"

if [ -n "$FUNCTION_KEY" ]; then
    TEST_URL="${TEST_URL}?code=${FUNCTION_KEY}"
fi

echo "=== Probando Azure Function Desplegada ==="
echo "Function App: $FUNCTION_APP_NAME"
echo "URL: $TEST_URL"

# Prueba GET
echo -e "\n1. Probando GET..."
curl -X GET "$TEST_URL" -w "\nStatus: %{http_code}\n"

# Prueba POST
echo -e "\n2. Probando POST con evento..."
curl -X POST "$TEST_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "eventType": "Banking.AccountCreated",
    "accountId": "ACC99999",
    "customerId": "CUST11111", 
    "accountType": "Checking",
    "initialBalance": 2000.00,
    "timestamp": "'$(date -u +"%Y-%m-%dT%H:%M:%S.%3NZ")'",
    "description": "Cuenta creada via curl"
  }' \
  -w "\nStatus: %{http_code}\n"

echo -e "\n=== Notas ==="
echo "• Cambia FUNCTION_APP_NAME por el nombre real de tu Function App"
echo "• Si tu función requiere clave, agrégala en FUNCTION_KEY"
echo "• Puedes ver los logs en Azure Portal > Function App > Monitor"
