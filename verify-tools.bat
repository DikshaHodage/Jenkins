@echo off
echo ===================================================
echo     Checking Build Tools Installation Status
echo ===================================================
echo.

echo [1/6] Checking Java Installation...
where java >nul 2>&1
if errorlevel 1 goto no_java
echo [OK] Java is installed:
java -version 2>&1
goto check_javac

:no_java
echo [FAIL] Java is NOT found in PATH.

:check_javac
echo.
echo [2/6] Checking Java Compiler Installation...
where javac >nul 2>&1
if errorlevel 1 goto no_javac
echo [OK] Javac is installed:
javac -version 2>&1
goto check_git

:no_javac
echo [FAIL] Javac is NOT found in PATH.

:check_git
echo.
echo [3/6] Checking Git Installation...
where git >nul 2>&1
if errorlevel 1 goto no_git
echo [OK] Git is installed:
git --version
goto check_mvn

:no_git
echo [FAIL] Git is NOT found in PATH.

:check_mvn
echo.
echo [4/6] Checking Apache Maven Installation...
where mvn >nul 2>&1
if errorlevel 1 goto no_mvn
echo [OK] Maven is installed:
mvn -version
goto check_ant

:no_mvn
echo [FAIL] Maven (mvn) is NOT found in PATH.

:check_ant
echo.
echo [5/6] Checking Apache Ant Installation...
where ant >nul 2>&1
if errorlevel 1 goto no_ant
echo [OK] Ant is installed:
ant -version
goto check_gradle

:no_ant
echo [FAIL] Ant (ant) is NOT found in PATH.

:check_gradle
echo.
echo [6/6] Checking Gradle Installation...
where gradle >nul 2>&1
if errorlevel 1 goto no_gradle
echo [OK] Gradle is installed:
gradle -version
goto end

:no_gradle
echo [FAIL] Gradle (gradle) is NOT found in PATH.

:end
echo.
echo ===================================================
echo                 Verification Complete
echo ===================================================
