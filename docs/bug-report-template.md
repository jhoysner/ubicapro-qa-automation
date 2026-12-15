## [BUG] Título corto y descriptivo (ej. Permite guardar propiedad con precio negativo)

- **Entorno:** Local / Staging (URL)
- **Navegador / OS:** Chrome 131 / Windows 11
- **Severidad:** Crítica / Alta / Media / Baja
- **Prioridad:** P1 (Inmediata) / P2 (Próximo sprint) / P3 (Backlog)
- **Usuario / Tenant de prueba:** admin@agencia-alfa.test

### Precondiciones
1. Usuario autenticado como administrador de `Agencia Alfa`.

### Pasos para reproducir
1. Ir al menú **Propiedades > Nueva Propiedad**.
2. Completar los campos obligatorios.
3. En el campo **Precio**, ingresar `-5000`.
4. Hacer clic en **Guardar**.

### Resultado actual
El sistema guarda la propiedad con precio `-5000` y la muestra así en el catálogo público.

### Resultado esperado
El formulario debe bloquear el guardado y mostrar el mensaje: *"El precio debe ser mayor a 0"*. El backend debe rechazar el payload con HTTP `422`.

### Evidencia
- Captura de pantalla / Trace de Playwright / Log de respuesta de red (Network tab).