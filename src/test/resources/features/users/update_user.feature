Feature: Update user

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Update user with PUT
    Given path 'users', 1
    And request
    """
    {
      "id": 1,
      "name": "Updated Name",
      "username": "updated_user",
      "email": "updated@test.com"
    }
    """
    When method PUT
    Then status 200
    And match response.name == 'Updated Name'