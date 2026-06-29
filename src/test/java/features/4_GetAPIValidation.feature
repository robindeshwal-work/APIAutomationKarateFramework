Feature: Validate Get API
  Scenario: Validate Get API for GoRest Application
  Given url 'https://gorest.co.in/public/v2/users'
    And path '8462427'
    When method GET
    Then status 200
    * print response
#    response is by default available in Karate, API response is stored in it

  Scenario: Validate Get API for Invalid user
    Given url 'https://gorest.co.in/public/v2/users'
    And path '123'
    When method GET
    Then status 404
    * match response.message == "Resource not found"

  Scenario: Validate all details of a user
    Given url 'https://gorest.co.in/public/v2/users'
    And path '8462427'
    When method GET
    * def actualName = response.name
    * def actualGender = response.gender
    * def actualEmail = response.email
    * def actualStatus = response.status
    * match actualName == 'Gajadhar Joshi'
    * match actualGender == 'female'
    * match actualEmail == 'joshi_gajadhar@wisozk-kirlin.test'
    * match actualStatus == 'inactive'




