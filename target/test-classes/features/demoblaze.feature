Feature: Prueba Devsu API Demoblaze

  Background:
    * url 'https://api.demoblaze.com'

  @id:CasodePrueba1
  Scenario Outline: Crear nuevo Usuario
    Given path '/signup'
    And request { username: '<username>', password: '<password>' }
    When method post
    Then status 200
    And def result = (response != null && response != '')
    And assert result

    Examples:
      | username               | password        |
      | katherin medina        | SecurePass123   |
      | katerin vargas         | SecurePass456   |

  @id:CasodePrueba2
  Scenario Outline: Creación de usuario existente
    Given path '/signup'
    And request { username: '<username>', password: '<password>' }
    When method post
    Then status 200
    And match response contains { errorMessage: 'This user already exist.' }

    Examples:
      | username              | password        |
      | katherin medina       | SecurePass123   |

  @id:CasodePrueba3
  Scenario Outline: Usuario y Contraseña Correctos
    Given path '/login'
    And request { username: '<username>', password: '<password>' }
    When method post
    Then status 200
    And def result = (response != null && response != '')
    And assert result

    Examples:
      | username              | password        |
      | katerin vargas        | SecurePass456   |

  @id:CasodePrueba4
  Scenario Outline: Usuario y contraseña incorrecto
    Given path '/login'
    And request { username: '<username>', password: '<password>' }
    When method post
    Then status 200
    And match response contains { errorMessage: 'Wrong password.' }

    Examples:
      | username              | password        |
      | katerin vargas        | WrongPassword   |