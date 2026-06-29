Feature: Add place using post API RSA
  Scenario: Add place
    * def queryParams = {"key":"qaclick123"}
    * def requestPayload =
    """
    {
      "location": {
        "lat": -38.383494,
        "lng": 33.427362
      },
      "accuracy": 50,
      "name": "Frontline house Robin 2",
      "phone_number": "(+91) 983 893 3937",
      "address": "29, side layout, cohen 09",
      "types": [
        "shoe park",
        "shop"
      ],
      "website": "http://google.com",
      "language": "French-IN"
    }
    """
    Given url 'https://rahulshettyacademy.com'
    And path 'maps/api/place/add/json'
    And params queryParams
    And request requestPayload
    When method POST
    Then status 200
    And match response.status == "OK"
    And match response.scope == "APP"
    * def place_id = response.place_id
    * print 'place id is: ' + place_id
    * def resp = response


