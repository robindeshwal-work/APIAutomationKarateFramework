Feature: Basic API Validation
  Scenario: Validate Status check for API
    Given url 'https://rahulshettyacademy.com/'
    When method get
    Then status 200