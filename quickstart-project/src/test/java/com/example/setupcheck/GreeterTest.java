package com.example.setupcheck;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class GreeterTest {

    @Test
    void greetsByName() {
        assertEquals("Hello, Copilot!", Greeter.greet("Copilot"));
    }

    @Test
    void runsOnJava21() {
        assertEquals(21, Runtime.version().feature());
    }
}
