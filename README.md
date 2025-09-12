# JVM Multi-language Interop Project (No Build Tool)

## Purpose
This project demonstrates how to compile, build, and run a JVM project that combines Java, Scala, and Kotlin code **without using any build tool** (like Maven, Gradle, or SBT). The goal was to understand the manual process of JVM interop and the challenges of managing dependencies and compilation across multiple languages.

## Project Structure
```
/Makefile                # Build, run, test, and clean commands
/lib/                    # External JARs (JUnit)
/bin/                    # Compiled class files
/src/
  /java/                 # Java source files
  /kotlin/               # Kotlin source files
  /scala/                # Scala source files
/test/
  /java/                 # Java tests
  /kotlin/               # Kotlin tests
  /scala/                # Scala tests
```

## Source Files
- `src/java/SubtractUtil.java`: Java utility for subtraction
- `src/kotlin/AddUtil.kt`: Kotlin utility for addition
- `src/scala/MultiplyUtil.scala`: Scala utility for multiplication
- `src/Main.java`: Main entry point, calls all three utilities

## Tests
- `test/java/SubtractUtilTest.java`: JUnit test for Java utility
- `test/kotlin/AddUtilTest.kt`: JUnit test for Kotlin utility
- `test/scala/MultiplyUtilTest.scala`: JUnit test for Scala utility

## Building and Running
All build steps are managed via the `Makefile`:

- `make build` — Compiles all source files (Kotlin, Java, Scala) into `/bin`
- `make run` — Runs the main program
- `make run_test` — Compiles and runs all tests using the standalone JUnit platform
- `make clean` — Cleans the `/bin` directory


## Key Learnings
- **Strict Compilation Order & Language-specific Compilers:**
  - You must compile files in a specific order, because not all compilers can handle all source files. For example, Kotlin files must be compiled with `kotlinc`, Java files with `javac`, and Scala files with `scalac`. Each step may depend on the output of the previous one (e.g., Java code referencing Kotlin classes, or vice versa), so the Makefile enforces a strict order.
- **Manual Dependency Management is Hard:**
  - We initially tried to use ScalaTest and Kotlin test libraries, but could not find standalone JARs for them. Managing all transitive dependencies manually is impractical.
  - Build tools (like Maven/Gradle/SBT) are essential not just for compiling code, but for automatically downloading and managing all dependencies (including transitive ones) for any library you want to use.
- **Interop is Possible:**
  - With careful classpath management, Java, Scala, and Kotlin code can call each other seamlessly on the JVM.
- **JUnit Platform:**
  - We used the standalone JUnit Platform Console JAR to run all tests, as it was the only test runner available as a single JAR for all three languages.

## How to Run
1. Install Java, Kotlin, and Scala compilers (`javac`, `kotlinc`, `scalac`)
2. Run `make build` to compile everything
3. Run `make run` to execute the main program
4. Run `make run_test` to execute all tests

## Conclusion
This project highlights the complexity of JVM interop and the value of modern build tools for dependency management and multi-language support. For anything beyond toy projects, using a build tool is highly recommended.
