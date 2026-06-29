Feature: Call Java Class from Feature file
  @LuckyUdemyAPI
  Scenario: Call methods from Java class from a feature file
#    With the below line, it creates an object of 'ReusableJavaClass" java class
    * def reusable = Java.type('javaClasses.ReusableJavaClass')
    * def sumValue = reusable.sum(5,7)
    * def dataRetrieved = reusable.getData()
    * print 'sum of 2 numbers is ' + sumValue
    * print 'String retrieved from Java Class is: ' + dataRetrieved

