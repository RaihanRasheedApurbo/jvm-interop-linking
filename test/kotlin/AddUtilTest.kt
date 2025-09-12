import org.junit.jupiter.api.Test
import org.junit.jupiter.api.Assertions.assertEquals

class AddUtilTest {
    @Test
    fun testAdd() {
        assertEquals(5, AddUtil.add(2, 3))
    }
}
