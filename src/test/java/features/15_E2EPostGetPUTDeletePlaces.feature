Feature: End to End Add Update Get Delete place using Get Post Put Delete
  Background:
  Scenario: Add update get and Delete places flow
    * def allOtherQueryParams = {"key":"qaclick123"}
    * def updateAddress = "70 winter walk, USA robin 5"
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
    And params allOtherQueryParams
    And request requestPayload
    When method POST
    Then status 200
    And match response.status == "OK"
    And match response.scope == "APP"
    * def placeID = response.place_id
    * print 'place id is: ' + placeID

#    Get Place using place id
    * def getQueryParams = {"key":"qaclick123", "place_id":'#(placeID)'}

    Given url 'https://rahulshettyacademy.com'
    And path 'maps/api/place/get/json'
    And params getQueryParams
#    And params place_id = placeID
    When method GET
    Then status 200
    And match response.types == 'shoe park,shop'

#    Update Place
    * def updatePlacePayload =
    """
    {
      "place_id":'#(placeID)',
      "address": '#(updateAddress)',
      "key":"qaclick123"
    }
    """
    Given url 'https://rahulshettyacademy.com'
    And path 'maps/api/place/update/json'
    And params allOtherQueryParams
    And request updatePlacePayload
    When method PUT
    Then status 200
    And match response.msg == 'Address successfully updated'
    And print response.msg

#    Validate updated address using GetPlaceAPI
    Given url 'https://rahulshettyacademy.com'
    And path 'maps/api/place/get/json'
    And params getQueryParams
    #    And params place_id = placeID
    When method GET
    Then status 200
    And match response.address == updateAddress

  #    Delete place using Delete PLace
        * def deletePayload =
    """
    {
      "place_id":'#(placeID)'
    }
    """
    Given url 'https://rahulshettyacademy.com'
    And path 'maps/api/place/delete/json'
    And params allOtherQueryParams
    And request deletePayload
    When method GET
    Then status 200
    And match response.status == "OK"

