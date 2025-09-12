KOTLINC=kotlinc
JAVAC=javac
SCALAC=scalac
JAVA=java
JUNIT_JAR=lib/junit-platform-console-standalone.jar
SRC_DIR=src
BIN_DIR=bin

build:
	$(KOTLINC) $(SRC_DIR)/kotlin/AddUtil.kt -d $(BIN_DIR)
	$(JAVAC) -cp $(BIN_DIR) -d $(BIN_DIR) $(SRC_DIR)/java/SubtractUtil.java
	$(SCALAC) -cp $(BIN_DIR) -d $(BIN_DIR) $(SRC_DIR)/scala/MultiplyUtil.scala
	$(JAVAC) -cp $(BIN_DIR) -d $(BIN_DIR) $(SRC_DIR)/Main.java

run:
	$(JAVA) -cp $(BIN_DIR) Main

run_test:
	$(KOTLINC) -cp $(BIN_DIR):$(JUNIT_JAR) -d $(BIN_DIR) test/kotlin/AddUtilTest.kt
	$(JAVAC) -cp $(BIN_DIR):$(JUNIT_JAR) -d $(BIN_DIR) test/java/SubtractUtilTest.java
	$(SCALAC) -cp $(BIN_DIR):$(JUNIT_JAR) -d $(BIN_DIR) test/scala/MultiplyUtilTest.scala
	$(JAVA) -jar $(JUNIT_JAR) --class-path $(BIN_DIR) --scan-class-path

clean:
	rm -rf $(BIN_DIR)/*
