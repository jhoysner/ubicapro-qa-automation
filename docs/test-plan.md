# Test Plan — UbicaPro (CRM Inmobiliario Multi-Tenant)

## 1. Objetivo y Alcance
Validar los flujos críticos de negocio, la integridad de los datos y el aislamiento de seguridad entre agencias (multi-tenant) en el panel administrativo y el catálogo público de UbicaPro.

- **En alcance:** Autenticación y roles, CRUD de propiedades (con imágenes), filtros de búsqueda, aislamiento multi-tenant (UI y API) y visualización/compartición en catálogo público.
- **Fuera de alcance (Fase 1):** Pasarelas de pago externas, envío real de correos SMTP y pruebas de compatibilidad en navegadores móviles nativos.
- **Entorno de pruebas:** Entorno local / Staging con base de datos PostgreSQL aislada y datos semilla (2 agencias de prueba: `Agencia Alfa` y `Agencia Beta`).

## 2. Casos de Prueba (15 Casos Base)

| ID | Módulo | Escenario de Prueba | Tipo | Resultado Esperado |
| :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Auth | Login exitoso con credenciales válidas de administrador de agencia. | Positivo | Redirección al dashboard y sesión activa con contexto de `Agencia Alfa`. |
| **TC-02** | Auth | Intento de login con contraseña incorrecta. | Negativo | HTTP 401/422, mensaje de error genérico (sin revelar si el correo existe) y sin acceso. |
| **TC-03** | Auth | Acceso directo a ruta privada (`/dashboard/propiedades`) sin sesión. | Negativo | Redirección automática a `/login` sin exponer datos. |
| **TC-04** | Propiedades | Crear propiedad completa (título, precio, tipo, operación, ubicación y 2 fotos). | Positivo | Propiedad guardada, visible en el listado y con miniaturas cargadas. |
| **TC-05** | Propiedades | Intentar crear propiedad omitiendo campos obligatorios (título o precio). | Negativo | El formulario bloquea el envío y muestra validaciones claras por campo. |
| **TC-06** | Propiedades | Editar precio y cambiar estado de una propiedad (de "Disponible" a "Vendida"). | Positivo | Cambios persistidos en BD y reflejados al recargar la página. |
| **TC-07** | Propiedades | Subir un archivo inválido (ej. `.exe` o `.pdf` de 20 MB) en la galería de fotos. | Edge Case | El sistema rechaza el archivo con mensaje de formato/tamaño no permitido sin romper la UI. |
| **TC-08** | Filtros | Filtrar propiedades combinando Operación ("Venta") + Tipo ("Casa") + Rango de precio. | Positivo | Solo se listan propiedades que cumplen exactamente los tres criterios. |
| **TC-09** | Filtros | Buscar un término inexistente o un rango de precio mínimo mayor al máximo. | Edge Case | Muestra estado vacío amigable ("Sin resultados") sin errores 500 en consola/red. |
| **TC-10** | Filtros | Limpiar filtros activos tras una búsqueda. | Positivo | Se restablece el listado completo de propiedades de la agencia. |
| **TC-11** | Multi-Tenant | Verificar que el listado de `Agencia Alfa` no muestre inmuebles de `Agencia Beta`. | Positivo | Aislamiento estricto: cero registros cruzados en el listado. |
| **TC-12** | Multi-Tenant | Usuario de `Agencia Alfa` intenta abrir por URL directa la edición de un ID perteneciente a `Agencia Beta`. | Negativo | Respuesta `403 Forbidden` o `404 Not Found` y bloqueo total de datos. |
| **TC-13** | Multi-Tenant | Petición directa a la API (`PUT`/`DELETE`) con token de `Agencia Alfa` apuntando a un inmueble de `Agencia Beta`. | Negativo | El backend rechaza la operación (`403`/`404`) y el registro en BD queda intacto. |
| **TC-14** | Portal Público | Acceder a la ficha pública de una propiedad marcada como "Publicada". | Positivo | Carga información, galería, precio y botón de contacto/compartir correctamente. |
| **TC-15** | Portal Público | Intentar acceder por URL directa a una propiedad marcada como "Borrador" o "Inactiva". | Edge Case | Retorna página `404` y no expone datos ni contacto del propietario. |