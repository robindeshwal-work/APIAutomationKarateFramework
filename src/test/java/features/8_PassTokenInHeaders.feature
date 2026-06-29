Feature: Pass token Request Headers
  Scenario: Use token in Headers
    Given url baseUrl + '/public/v2/users'
    And header Authorization = 'Bearer ' + tokenID
    And path '8453611'
    When method GET
    Then status 200
