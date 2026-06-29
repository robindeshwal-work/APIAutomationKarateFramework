Feature: Update users using Put Request

  Background:
    * url 'https://gorest.co.in'
    * def userId = 8454396
    * def name = "Ajay Singh"
    * def requestPayload =
    """
    {
      "name": '#(name)',
      "email": "allasani.peddana11@15ce.com",
      "status": "active"
    }
    """
  Scenario: Update user details with the given data
    Given header Authorization = 'Bearer ' + tokenID
    And path 'public/v2/users'
    And path userId
    And request requestPayload
    When method PUT
    Then status 200
#    In below line, $ means it is starting from root. We can use either of these, $.id or response.id
    And match $.id == userId
    And match $.name == name
    And match response.gender == 'male'


