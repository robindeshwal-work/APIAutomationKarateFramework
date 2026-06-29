Feature: Schema Validation
  Scenario: Validate Schema of a response
    Given url 'https://gorest.co.in/public/v2/users'
    When method GET
    Then status 200
#    And match response[0].id == '#number'
      And match each response ==
    """
    {
    "id": '#number',
    "name": '#string',
    "email": '#string',
    "gender": '#string',
    "status": '#string'
    }
    """
#    Or we can store the value of schema in a variable and match it against it
    And def schemaValidation =
      """
      {
        "id": '#number',
        "name": '#string',
        "email": '#string',
        "gender": '#string',
        "status": '#string'
      }
      """
    And match response ==
    """
    '#[] #(schemaValidation)'
    """