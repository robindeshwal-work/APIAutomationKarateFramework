Feature: Basic Example of Scenario outline and example
  Scenario Outline: Validate status code of multiple APIs
    Given url '<url>'
    When method get
    Then status 200
    Examples:
      | url                                       |
      | http://216.10.245.166/Library/GetBook.php |
      | http://216.10.245.166/Library/GetBook.php |
      | http://216.10.245.166/Library/GetBook.php |


