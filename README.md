# CI Jenkins Multi-Build Demo

This repository contains a demonstration setup for building a Java application using **Maven**, **Apache Ant**, and **Gradle** as specified in `DevOps Lab-3.pdf`.

---

## 📁 Project Structure

```
ci-jenkins-multi-build-demo
│
├── src
│   ├── main/java/com/vit/demo/App.java
│   └── test/java/com/vit/demo/AppTest.java
│
├── pom.xml          # Apache Maven build configuration
├── build.xml        # Apache Ant build script
├── build.gradle     # Gradle build script
├── settings.gradle  # Gradle settings configuration
├── verify-tools.bat # Windows environment tool check script
└── README.md        # Project documentation
```

---

## 🛠️ Build Commands (As per DevOps Lab-3.pdf)

### 1. Maven Build
- **Build Command**: `mvn -B clean verify`
- **Output JAR**: `target/ci-jenkins-demo-1.0.0.jar`
- **Run JAR**: `java -cp target\ci-jenkins-demo-1.0.0.jar com.vit.demo.App`

### 2. Ant Build
- **Build Command**: `ant build`
- **Output JAR**: `ant-build/dist/ci-jenkins-demo-1.0.0.jar`
- **Run JAR**: `java -jar ant-build\dist\ci-jenkins-demo-1.0.0.jar`

### 3. Gradle Build
- **Build Command**: `gradle clean build`
- **Output JAR**: `build/libs/ci-jenkins-demo-1.0.0.jar`
- **Run JAR**: `java -cp build\libs\ci-jenkins-demo-1.0.0.jar com.vit.demo.App`

---

## ⚡ Tool Verification Script

Run `verify-tools.bat` in Command Prompt to check all required tools (`java`, `javac`, `git`, `mvn`, `ant`, `gradle`).
