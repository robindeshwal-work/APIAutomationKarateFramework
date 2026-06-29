Feature: Json Feature testing
  Scenario: Basic Js0on reader parser
    * def jsonObject =
    """
    [
      {
        "name" : "Tom",
        "city" : "Mumbai",
        "age" : 25
      },
      {
      "name" : "Ajay",
      "city" : "LA",
      "age" : 45
      }
    ]
    """

  * print jsonObject
  * print jsonObject[0].name
  * print jsonObject[1].name + "  " + jsonObject[1].city + "  " + jsonObject[1].age

  Scenario: Parse complex Json
    * def jsonObject1 =
      """
      {"menu": {
        "id": "file",
        "value": "File",
        "popup": {
          "menuitem": [
            {"value": "New", "onclick": "CreateNewDoc()"},
            {"value": "Open", "onclick": "OpenDoc()"},
            {"value": "Close", "onclick": "CloseDoc()"}
          ]
        }
      }}
      """

    * print jsonObject1
    * print jsonObject1.menu
    * print jsonObject1.menu.id
    * print jsonObject1.menu.popup
    * print jsonObject1.menu.popup.menuitem[0].value
    * print jsonObject1.menu.popup.menuitem[0].onclick