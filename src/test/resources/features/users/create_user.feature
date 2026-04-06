Feature: Create user

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Create a new user
    Given path 'users'
    And request
    """
    {
      "name": "Edson Ortiz",
      "username": "edson",
      "email": "edson@test.com"
    }
    """
    When method POST
    Then status 201
    And match response.name == 'Edson Ortiz'
    And match response.username == 'edson'
    And match response.email == 'edson@test.com'