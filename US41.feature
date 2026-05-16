Feature: US41 Visualizar sección Hero de la Landing Page
  Como visitante
  quiero ver una sección principal con el mensaje de valor de Edifika
  para entender rápidamente de qué trata el producto.

  Scenario: Carga correcta de la sección Hero
    Given el <visitante> accede a la landing page de Edifika.
    And la página termina de cargar completamente.
    When visualiza la sección Hero.
    Then el sistema muestra el título principal, subtítulo descriptivo, botones "Solicitar demo gratis" y "Ver funciones" y el mockup del producto.
    Examples:
      | visitante       |
      | Carlos López    |

  Scenario: Responsividad en dispositivo móvil
    Given el <visitante> accede a la landing page desde un <dispositivo>.
    And la sección Hero carga completamente.
    When el sistema renderiza el contenido.
    Then el contenido se adapta correctamente sin desbordamiento ni elementos superpuestos.
    Examples:
      | visitante       | dispositivo     |
      | María García    | iPhone 14       |

  Scenario: Navegación por CTA hacia funcionalidades
    Given el <visitante> se encuentra en la sección Hero.
    And visualiza los botones de acción disponibles.
    When hace clic en el botón "Ver funciones".
    Then la página realiza scroll suave hacia la sección de <seccion_destino>.
    Examples:
      | visitante       | seccion_destino   |
      | Carlos López    | funcionalidades   |