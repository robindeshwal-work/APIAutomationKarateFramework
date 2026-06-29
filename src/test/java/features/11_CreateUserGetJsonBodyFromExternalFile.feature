Feature: Read Json request body from External Json file and create user
  Background:
    * url 'https://gorest.co.in'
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
    * print randomString
    * def requestPayload = read('classpath:payloads/createUsers.json')
    * set requestPayload.email = randomString+'@gmail.com'
    * print requestPayload

  Scenario: Create new user with random email taking request payload from external json file
    Given header Authorization = 'Bearer ' + tokenID
    And path 'public/v2/users'
    And request requestPayload
    When method POST
    Then status 201
    #    In below line, $ means it is starting from root. We can use either of these, $.id or response.id
    And match $.id == '#present'
    And match $.name == '#present'
    And match response.gender == 'male'
    And match response.email == requestPayload.email