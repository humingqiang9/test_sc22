import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest2263620236 {

    @Test
    public void testAdd() {
        Calculator calc = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calc.add(2, 3));
        
        // Test with zero
        assertEquals(3, calc.add(3, 0));
        assertEquals(3, calc.add(0, 3));
        
        // Test negative numbers
        assertEquals(-1, calc.add(2, -3));
        assertEquals(-5, calc.add(-2, -3));
        
        // Test large numbers
        assertEquals(0, calc.add(Integer.MAX_VALUE, Integer.MIN_VALUE + 1));
    }
}
