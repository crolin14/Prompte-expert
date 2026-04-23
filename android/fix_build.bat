@echo off
set JAVA_HOME=C:\Users\hp\StudioProjects\prompt_expert\oracleJdk-25
set PATH=%JAVA_HOME%\bin;%PATH%
echo Java Home: %JAVA_HOME%
java -version
.\gradlew.bat clean --stacktrace
echo Gradle clean completed.
