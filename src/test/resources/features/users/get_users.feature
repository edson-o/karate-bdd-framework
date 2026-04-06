Feature: Get users

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'

  Scenario: Get all users
    Given path 'users'
    When method GET
    Then status 200
    And match response[0].id == 1