Feature: Validate Get API with Request Headers
  Scenario: Pass Request headers Option 1
    Given header Accept-Encoding = 'gzip, deflate, br'
    And header User-Agent = 'PostmanRuntime/7.51.1'
    And header Connection = 'keep-alive'
    Given url baseUrl + '/public/v2/users'
    When method GET
    Then status 200
    * print response

  Scenario: Pass Request headers Option 2
    * def request_headers = {'Accept-Encoding':'gzip, deflate, br','User-Agent':'PostmanRuntime/7.51.1','Connection': 'keep-alive'}
    Given url baseUrl + '/public/v2/users'
    And headers request_headers
    When method GET
    Then status 200
    * print response


  Scenario: Pass Request headers Option 3
    * configure headers = {'Accept-Encoding':'gzip, deflate, br','User-Agent':'PostmanRuntime/7.51.1','Connection': 'keep-alive'}
    Given url baseUrl + '/public/v2/users'
    When method GET
    Then status 200
    * print response



