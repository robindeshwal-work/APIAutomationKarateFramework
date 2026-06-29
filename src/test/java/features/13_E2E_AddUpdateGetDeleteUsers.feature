Feature: End to End flow for Create update Get and Delete users
  Background:
#    * url 'https://gorest.co.in'
    * def bearerToken = 'Bearer ' + tokenID
    * print bearerToken
    * def headers = {"Authorization": '#(bearerToken)'}
    * print headers
    * def pathParams = 'public/v2/users'
    * def name = "Ajay Singh"

    * def random_string =
      """
      function(s){
        var text = "";
        var pattern = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
        for(var i=0; i<s; i++)
        text += pattern.charAt(Math.floor(Math.random() * pattern.length()));
        return text;
      }
      """
    * def randomString = random_string(10)
    * def postRequestPayload =
      """
      {
        "name": '#(name)',
        "gender": "male",
        "status": "active"
      }
      """
    * set postRequestPayload.email = randomString+'@gmail.com'
    * def putRequestPayload =
      """
      {
        "name": "Arjun Rampal",
        "status": "inactive"
      }
      """

    Scenario: Create update Get and Delete users to cover E2E
      Given url baseUrl
      And headers headers
      And path pathParams
      And request postRequestPayload
      And method POST
      Then status 201
#      In below line, $ means it starts from the root of the response
      * def userId = $.id
      * match $.email == postRequestPayload.email
      * match $.name == name

#    Update user using PUT request for the retrieved userId from POST request
      Given url baseUrl
      And headers headers
      And path pathParams
      And path userId
      And request putRequestPayload
      And method PUT
      Then status 200
      * match $.name == 'Arjun Rampal'

#    Retrieve and validate user using GET request for the retrieved userId from POST request
      Given url baseUrl
      And headers headers
      And path pathParams
      And path userId
      And method GET
      Then status 200
      * match $.name == 'Arjun Rampal'
      * match $.email == postRequestPayload.email
      * match $.status == 'inactive'

#    Delete user using Delete request for the retrieved userId from POST request
      Given url baseUrl
      And headers headers
      And path pathParams
      And path userId
      And method DELETE
      Then status 204

#    After deleting try to get the same user using Get request to make sure user has been Deleted
      Given url baseUrl
      And headers headers
      And path pathParams
      And path userId
      And method GET
      Then status 404
      And match response.message == 'Resource not found'




