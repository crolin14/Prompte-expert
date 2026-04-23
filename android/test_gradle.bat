@echo off
set JAVA_HOME=C:\Users\hp\StudioProjects\prompt_expert\oracleJdk-25
set PATH=%JAVA_HOME%\bin;%PATH%
echo Testing gradle...
gradlew.bat --version > gradle_version.txt 2>&1
echo Gradle version test complete.
