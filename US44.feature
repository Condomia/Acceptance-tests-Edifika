Feature: US44 Cambiar tema visual (claro/oscuro)
  Como visitante
  quiero alternar entre el modo claro y oscuro de la landing page
  para mejorar mi experiencia visual.

  Scenario: Activar modo claro
    Given el <visitante> se encuentra en la landing page en modo <tema_actual>.
    And visualiza el ícono de cambio de tema.
    When hace clic en el ícono de <icono>.
    Then la interfaz cambia al tema <tema_destino> con todos los colores adaptados correctamente.
    Examples:
      | visitante       | tema_actual | icono | tema_destino |
      | Carlos López    | oscuro      | sol   | claro        |

  Scenario: Persistencia del tema seleccionado
    Given el <visitante> activó el modo <tema_seleccionado> previamente.
    And cierra o minimiza el navegador.
    When recarga la página.
    Then el sistema conserva el tema <tema_seleccionado> como preferencia.
    Examples:
      | visitante       | tema_seleccionado |
      | María García    | claro             |

  Scenario: Tema según preferencia del sistema operativo
    Given el <visitante> accede a la landing page por primera vez.
    And no tiene preferencia de tema guardada localmente.
    When el sistema operativo del visitante tiene configurado modo <tema_so>.
    Then la página adopta automáticamente el tema <tema_so>.
    Examples:
      | visitante       | tema_so |
      | John Smith      | oscuro  |