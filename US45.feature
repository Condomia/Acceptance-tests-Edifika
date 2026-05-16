Feature: US45 Visualizar sección de funcionalidades
  Como visitante
  quiero ver las funcionalidades principales de Edifika
  para evaluar si la plataforma se adapta a mis necesidades.

  Scenario: Visualización de los módulos principales
    Given el <visitante> accede a la sección "Funciones" de la landing page.
    And la sección carga correctamente.
    When visualiza las tarjetas de funcionalidades.
    Then el sistema muestra los módulos <modulo1>, <modulo2> y <modulo3> con su descripción e ícono.
    Examples:
      | visitante       | modulo1                      | modulo2                    | modulo3       |
      | Carlos López    | Gestión de Pagos y Deudas    | Reserva de Áreas Comunes   | Comunicados   |

  Scenario: Listado de características por módulo
    Given el <visitante> visualiza las tarjetas de funcionalidades.
    And selecciona el módulo <modulo>.
    When revisa el contenido de la tarjeta.
    Then el sistema muestra un listado de características con íconos de verificación.
    Examples:
      | visitante       | modulo                       |
      | María García    | Gestión de Pagos y Deudas    |
      | Carlos López    | Reserva de Áreas Comunes     |

  Scenario: Etiqueta de módulo destacado
    Given el <visitante> visualiza las tarjetas de funcionalidades.
    And observa la tarjeta de <modulo_destacado>.
    When el sistema renderiza la tarjeta.
    Then aparece visible la etiqueta "Más popular" sobre la tarjeta.
    Examples:
      | visitante       | modulo_destacado             |
      | Carlos López    | Gestión de Pagos y Deudas    |