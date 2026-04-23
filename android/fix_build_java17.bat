@echo off
echo Checking for Java 17...
set "JAVA_HOME=C:\Program Files\Java\jdk-17"
if exist "%JAVA_HOME%\bin\java.exe" (
    echo Found Java 17 at: %JAVA_HOME%
    set "PATH=%JAVA_HOME%\bin;%PATH%"
    java -version
    .\gradlew.bat clean --stacktrace
) else (
    echo Java 17 not found at standard location.
    echo Please install Java 17 or update JAVA_HOME in this script.
    echo Current JAVA_HOME: %JAVA_HOME%
)
echo Gradle clean completed.
