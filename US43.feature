Feature: US43 Cambiar idioma de la Landing Page
  Como visitante internacional
  quiero cambiar el idioma entre español e inglés
  para entender el contenido en mi idioma preferido.

  Scenario: Cambio de idioma a inglés
    Given el <visitante> se encuentra en la landing page en <idioma_actual>.
    And visualiza el selector de idioma en el navbar.
    When hace clic en <idioma_destino> en el selector de idioma.
    Then todo el contenido visible se actualiza al idioma seleccionado sin recargar la página.
    Examples:
      | visitante       | idioma_actual | idioma_destino |
      | John Smith      | Español       | EN             |

  Scenario: Persistencia del idioma seleccionado
    Given el <visitante> seleccionó previamente el idioma <idioma_seleccionado>.
    And navega por la landing page.
    When recarga la página.
    Then el sistema mantiene el contenido en <idioma_seleccionado>.
    Examples:
      | visitante       | idioma_seleccionado |
      | John Smith      | Inglés              |

  Scenario: Idioma por defecto en español
    Given el <visitante> accede a la landing page por primera vez.
    And no ha configurado ninguna preferencia de idioma.
    When la página carga completamente.
    Then el sistema muestra todo el contenido en español por defecto.
    Examples:
      | visitante       |
      | Carlos López    |