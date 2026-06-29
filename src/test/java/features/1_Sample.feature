Feature: This is test feature
  Scenario: Test basic things
    * print 'Hello World'
    * print 'How are you'

  Scenario: declare and print variables
    * def balance = 200
    * def fee = 20
    * def tax = 10
#    * print 'total amount: ' + balance+fee+tax  # if we write without braces, it considers as string concatenation and print 2002010
    * print 'total amount: ' + (balance+fee+tax)