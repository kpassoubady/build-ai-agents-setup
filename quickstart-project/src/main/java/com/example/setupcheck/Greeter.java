package com.example.setupcheck;

/** Tiny class that gives the setup check something to compile and test. */
public final class Greeter {

    private Greeter() {
    }

    public static String greet(String name) {
        return "Hello, " + name + "!";
    }
}
