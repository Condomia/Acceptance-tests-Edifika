Feature: US46 Visualizar sección del equipo
  Como visitante
  quiero conocer al equipo detrás de Edifika
  para generar confianza antes de contratar el servicio.

  Scenario: Tarjetas del equipo visibles
    Given el <visitante> accede a la sección "Equipo" de la landing page.
    And la sección carga correctamente.
    When visualiza el contenido de la sección.
    Then el sistema muestra <cantidad> tarjetas con foto y nombre de cada integrante.
    Examples:
      | visitante       | cantidad |
      | Carlos López    | 5        |

  Scenario: Carga exitosa de imágenes de perfil
    Given el <visitante> navega por la sección del equipo.
    And las imágenes de perfil están disponibles en el servidor.
    When el sistema renderiza las tarjetas.
    Then cada tarjeta muestra la fotografía del <integrante> con su nombre completo visible.
    Examples:
      | visitante       | integrante        |
      | María García    | Antuanete Ortiz   |

  Scenario: Fallback por fallo en carga de imagen
    Given el <visitante> navega por la sección del equipo.
    And la imagen de perfil de <integrante> no puede ser cargada.
    When el navegador no puede renderizar la imagen.
    Then el sistema muestra un avatar con las iniciales de <integrante> como alternativa.
    Examples:
      | visitante       | integrante        |
      | Carlos López    | Renato Zegarra    |