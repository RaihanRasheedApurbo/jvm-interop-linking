import org.junit.Test;
import static org.junit.Assert.*;

public class SubtractUtilTest {
    @Test
    public void testSubtract() {
        assertEquals(1, SubtractUtil.subtract(3, 2));
    }
}
