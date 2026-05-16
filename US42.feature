Feature: US42 Navegar entre secciones de la Landing Page
  Como visitante
  quiero usar la barra de navegación para desplazarme entre las secciones
  para hacerlo de forma rápida.

  Scenario: Navegación exitosa desde el navbar
    Given el <visitante> se encuentra en cualquier sección de la landing page.
    And visualiza el navbar con las opciones disponibles.
    When hace clic en la opción <seccion> desde el navbar.
    Then la página realiza scroll automático hasta la sección correspondiente.
    Examples:
      | visitante       | seccion          |
      | Carlos López    | Planes           |
      | María García    | Funciones        |

  Scenario: Sección activa resaltada en el navbar
    Given el <visitante> está navegando por la landing page.
    And hace scroll por las distintas secciones.
    When pasa por la sección <seccion_actual>.
    Then el ítem correspondiente en el navbar se resalta con el color primario.
    Examples:
      | visitante       | seccion_actual    |
      | Carlos López    | Funciones         |

  Scenario: Navbar fijo al hacer scroll
    Given el <visitante> se encuentra en la parte superior de la landing page.
    And comienza a hacer scroll hacia abajo.
    When supera los primeros <pixeles>px de la página.
    Then el navbar permanece visible y fijo en la parte superior de la pantalla.
    Examples:
      | visitante       | pixeles |
      | María García    | 100     |