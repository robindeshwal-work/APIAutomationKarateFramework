Feature: Create users using Post Request

  Background:
    * url 'https://gorest.co.in'
    * def requestPayload =
    """
    {
      "name": "Robin Deshwal",
      "gender": "male",
      "email": "robindeshwal12@gmail.com",
      "status": "active"
    }
    """
  Scenario: Create a user with the given data
    Given header Authorization = 'Bearer ' + tokenID
    And path 'public/v2/users'
    And request requestPayload
    When method POST
    Then status 201
#    In below line, $ means it is starting from root. We can use either of these, $.id or response.id
    And match $.id == '#present'
    And match $.name == 'Robin Deshwal'
    And match response.gender == 'male'




