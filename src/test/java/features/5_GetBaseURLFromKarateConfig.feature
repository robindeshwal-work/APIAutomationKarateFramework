Feature: Validate Get API
  Scenario: Validate Get API for GoRest Application
    Given url baseUrl + '/public/v2/users'
    And path '8453611'
    When method GET
    Then status 200
    * print response