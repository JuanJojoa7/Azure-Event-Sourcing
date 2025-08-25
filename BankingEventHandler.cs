using Azure.Messaging.EventGrid;
using Microsoft.Azure.Functions.Worker;
using Microsoft.Azure.Functions.Worker.Http;
using Microsoft.Extensions.Logging;
using System.Net;
using System.Text.Json;

namespace Banking.Functions // usa el namespace que pusiste
{
    public class UpdateAccountView
    {
        private readonly ILogger<UpdateAccountView> _logger;

        public UpdateAccountView(ILogger<UpdateAccountView> logger) => _logger = logger;

        [Function("UpdateAccountView")]
        public void Run([EventGridTrigger] EventGridEvent ev)
        {
            _logger.LogInformation("Evento recibido: {type} | Subject: {subj}", ev.EventType, ev.Subject);

            // (Opcional) ver el payload
            try
            {
                using var doc = JsonDocument.Parse(ev.Data.ToString());
                _logger.LogInformation("Payload: {payload}", doc.RootElement.ToString());
            }
            catch
            {
                _logger.LogInformation("Payload(raw): {raw}", ev.Data.ToString());
            }

            // Aquí iría tu proyección real (SQL/Cosmos). Por ahora es demo:
            _logger.LogInformation("✅ Vista actualizada (simulado)");
        }

        // Función HTTP simple para probar
        [Function("TestEvent")]
        public async Task<HttpResponseData> TestEvent([HttpTrigger(AuthorizationLevel.Anonymous, "post", "get")] HttpRequestData req)
        {
            _logger.LogInformation("🧪 Función de prueba iniciada - Método: {method}", req.Method);

            var response = req.CreateResponse(HttpStatusCode.OK);
            response.Headers.Add("Content-Type", "text/plain; charset=utf-8");

            if (req.Method == "GET")
            {
                await response.WriteStringAsync("✅ Función funcionando correctamente!");
                _logger.LogInformation("✅ Prueba GET exitosa");
            }
            else if (req.Method == "POST")
            {
                try
                {
                    string requestBody = await req.ReadAsStringAsync();
                    _logger.LogInformation("📨 Evento recibido: {body}", requestBody);
                    
                    await response.WriteStringAsync("✅ Evento procesado correctamente!");
                    _logger.LogInformation("✅ Evento procesado exitosamente");
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "❌ Error procesando evento");
                    response = req.CreateResponse(HttpStatusCode.BadRequest);
                    await response.WriteStringAsync($"❌ Error: {ex.Message}");
                }
            }

            return response;
        }
    }
}
