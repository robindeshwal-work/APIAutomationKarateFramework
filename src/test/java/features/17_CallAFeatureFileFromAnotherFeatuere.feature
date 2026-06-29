Feature: Call a feature file from Another feature file
  Scenario: Print count of UserCount from Other feature file response
#    * def otherFileResponse = call read('classpath:features/6_GetAPIWithQueryParams.feature')
    * def otherFileRSAResponse = call read('classpath:features/14_PostAPIAddPlaceRSA.feature')
#    * print 'userCount available in the response of other feature file is ' + otherFileResponse.userCount
    * print 'place_id available in the response of other feature file is ' + otherFileRSAResponse.place_id
    * print 'data type of place_id is ' + typeof otherFileRSAResponse.place_id
    * print 'data type of status is ' + typeof otherFileRSAResponse.resp.status
    * print 'value of status is ' + otherFileRSAResponse.resp.status
    * match otherFileRSAResponse.place_id == '#string'
    * match otherFileRSAResponse.place_id != '#number'



