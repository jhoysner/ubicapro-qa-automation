# Plantilla Estándar de Reporte de Bug — UbicaPro

> **Uso:** Copiar esta estructura al crear un ticket de tipo `Bug` en Jira o GitHub Issues. A continuación se incluye un ejemplo de referencia basado en un escenario crítico de seguridad Multi-Tenant.

---

## [BUG] Usuario de Agencia Alfa puede leer propiedades de Agencia Beta vía API

- **ID / Ticket:** `UBI-001`
- **Estado:** Abierto
- **Entorno:** Staging (`https://staging.ubicapro.app` — v1.2.0)
- **Navegador / Herramienta:** Playwright API / Postman
- **Severidad:** Crítica
- **Prioridad:** P1 (Inmediata)
- **Usuario / Tenant de prueba:** `admin@agencia-alfa.test` (`tenant_id: 1`)

### Precondiciones
1. Existe la propiedad `ID: 45` creada y perteneciente únicamente a `Agencia Beta` (`tenant_id: 2`).
2. El usuario está autenticado con un token JWT válido de `Agencia Alfa` (`tenant_id: 1`).

### Pasos para reproducir
1. Obtener el `Bearer Token` iniciando sesión con `admin@agencia-alfa.test`.
2. Enviar una petición `GET` al endpoint `/api/v1/properties/45` incluyendo dicho token en el header `Authorization`.
3. Inspeccionar el código de estado HTTP y el cuerpo de la respuesta JSON.

### Resultado actual
El backend responde `HTTP 200 OK` y devuelve el objeto JSON completo con los datos privados de la propiedad y el propietario pertenecientes a `Agencia Beta`.

### Resultado esperado
El backend debe validar el `tenant_id` del token contra el propietario del recurso y rechazar la solicitud con `HTTP 403 Forbidden` (o `404 Not Found`), sin exponer ningún dato.

### Evidencia
- **Request:** `GET /api/v1/properties/45` (Header: `Authorization: Bearer <token_agencia_alfa>`)
- **Response:** `200 OK` (JSON adjunto en el Trace de Playwright / Network tab).