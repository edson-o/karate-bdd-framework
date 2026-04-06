Feature: Delete user

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Delete user
    Given path 'users', 1
    When method DELETE
    Then status 200