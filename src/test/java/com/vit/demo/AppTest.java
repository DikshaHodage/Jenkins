package com.vit.demo;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class AppTest {

    @Test
    public void testAdd() {
        int result = App.add(2, 3);
        int expected = 5;
        if (result == expected) {
            System.out.println("TEST PASSED: App.add(2, 3) returned " + result + ".");
        }
        assertEquals(expected, result);
    }
}
