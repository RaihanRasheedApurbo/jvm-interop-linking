import org.junit.jupiter.api.Test
import org.junit.jupiter.api.Assertions.assertEquals

class MultiplyUtilTest {
  @Test
  def testMultiply(): Unit = {
    assertEquals(6, MultiplyUtil.multiply(2, 3))
  }
}
