@echo off
echo Setting up Java environment for Android build...
set "JAVA_HOME=C:\Users\hp\StudioProjects\prompt_expert\oracleJdk-25"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Java Home: %JAVA_HOME%
java -version

echo.
echo Killing any existing Gradle daemons...
.\gradlew.bat --stop

echo.
echo Cleaning Gradle cache...
if exist "%USERPROFILE%\.gradle\caches" rmdir /s /q "%USERPROFILE%\.gradle\caches"

echo.
echo Running Gradle clean...
.\gradlew.bat clean

echo.
echo Build process completed.
