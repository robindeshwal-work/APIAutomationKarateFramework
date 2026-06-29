package javaClasses;
public class ReusableJavaClass {

    public static String getData()
    {
        return "this is the message that we retrieved using Java class from Karate feature file";
    }

    public static int sum(int a, int b)
    {
        return (a+b);
    }
}
