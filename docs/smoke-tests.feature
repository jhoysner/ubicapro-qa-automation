Feature: Flujos Críticos de Negocio (Smoke Suite) - UbicaPro
  Como Quality Engineer
  Quiero validar las funciones esenciales del CRM y su aislamiento multi-tenant
  Para garantizar que cada despliegue sea seguro y funcional

  Scenario: Inicio de sesión exitoso como administrador de agencia
    Given que el usuario se encuentra en la página de inicio de sesión
    When ingresa credenciales válidas de "Agencia Alfa" y hace clic en "Ingresar"
    Then el sistema lo redirige al dashboard principal
    And muestra el nombre de "Agencia Alfa" en la barra superior

  Scenario: Creación exitosa de una propiedad con galería de imágenes
    Given que el administrador de "Agencia Alfa" ha iniciado sesión
    When completa el formulario de nueva propiedad con datos válidos y adjunta 2 imágenes JPG
    And guarda el registro
    Then el sistema muestra una confirmación de éxito
    And la nueva propiedad aparece en el listado con su precio e imagen principal

  Scenario: Filtrado combinado de propiedades por operación y rango de precio
    Given que "Agencia Alfa" tiene propiedades en venta y alquiler de distintos precios
    When el usuario aplica los filtros de operación "Venta" y precio entre 30000 y 80000
    Then el listado muestra únicamente propiedades en venta dentro de ese rango
    And no se muestran propiedades en alquiler ni fuera de presupuesto

  Scenario: Bloqueo de acceso cruzado entre agencias (Aislamiento Multi-Tenant)
    Given que existe una propiedad creada por "Agencia Beta" con ID conocido
    And el usuario está autenticado únicamente en "Agencia Alfa"
    When intenta acceder a la vista de edición o enviar una petición de actualización sobre ese ID
    Then el sistema rechaza la solicitud con código 403 o 404
    And los datos de la propiedad de "Agencia Beta" permanecen sin cambios

  Scenario: Visualización pública de una propiedad activa
    Given que existe una propiedad publicada de "Agencia Alfa"
    When un visitante sin sesión abre el enlace público de la propiedad
    Then visualiza el título, precio, galería de fotos y opciones de contacto
    And no tiene acceso a controles de edición ni datos privados del CRM