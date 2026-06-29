Feature: Validate Get API with Query Parameters
  Scenario: Validate response with Multiple Query parameters
    * def queryParam = {gender:'female',status:'inactive'}
    Given url baseUrl + '/public/v2/users'
    And params queryParam
    When method GET
    Then status 200
    * def jsonResponse = response
    * print jsonResponse.length
    * def userCount = jsonResponse.length
    * match userCount == 10
    * print jsonResponse[0].name
    * print response

