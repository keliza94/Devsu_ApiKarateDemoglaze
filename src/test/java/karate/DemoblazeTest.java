package karate;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.DisplayName;

/**
 * Main Test Runner for Demoblaze API Test Suite
 * 
 * This class serves as the entry point for executing all Karate feature tests.
 * It uses the Karate Framework with JUnit 5 integration to run BDD-style
 * automated tests against the Demoblaze REST API.
 * 
 * Execution:
 * - Run all tests: mvn test
 * - Run specific test: mvn test -Dkarate.options="--tags @id:CasodePrueba1"
 * 
 * Test Reports:
 * - Location: target/karate-reports/
 * - Main Report: karate-summary.html
 * 
 * @author Devsu QA Team
 * @version 1.0.0
 */
@DisplayName("Demoblaze API Test Suite")
public class DemoblazeTest {

    /**
     * Executes all Karate feature files with BDD scenarios
     * 
     * Excludes scenarios tagged with @ignore to allow for test filtering.
     * Reports are automatically generated in target/karate-reports/
     * 
     * @return Karate test runner instance
     */
    @Karate.Test
    @DisplayName("Run all Demoblaze API tests")
    public Karate runAll() {
        return Karate.run("classpath:features").tags("~@ignore");
    }
}
