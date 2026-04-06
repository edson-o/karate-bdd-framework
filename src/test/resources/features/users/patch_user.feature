Feature: Patch user

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Patch user email
    Given path 'users', 1
    And request
    """
    {
      "email": "patched@test.com"
    }
    """
    When method PATCH
    Then status 200
    And match response.email == 'patched@test.com'