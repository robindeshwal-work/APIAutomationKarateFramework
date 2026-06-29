Feature: Validate response using For loop and If Condition
  Scenario: Validate details of a particular user using for loop and IF condition
    Given url 'https://gorest.co.in/public/v2/users'
    When method GET
    Then status 200
    * def overallOutputForMatchingName = []
    * def outputName = []
    * def outputEmail = []
    * eval
      """
      for (var i = 0; i < response.length; i++)
    {
        if (response[i].name.endsWith('Guneta'))
        {
            overallOutputForMatchingName.push(response[i]);
            outputName.push(response[i].name);
            outputEmail.push(response[i].email);
        }
    }
      """
    * print 'Overall output for Matching names:', overallOutputForMatchingName
    * print 'Matching names: ', outputName
    * print 'Matching email: ', outputEmail