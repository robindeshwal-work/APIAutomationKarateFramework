package features;
import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate runTests() {
//        return Karate.run("16_CucumberScenarioOutlineExamplesBasics").relativeTo(getClass());
        return Karate.run("classpath:features")
                .tags("@LuckyUdemyAPI");
    }
}