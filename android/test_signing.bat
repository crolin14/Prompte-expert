@echo off
set JAVA_HOME=C:\Users\hp\StudioProjects\prompt_expert\oracleJdk-25
set PATH=%JAVA_HOME%\bin;%PATH%
echo Running signing report...
gradlew.bat signingReport > signing_report.txt 2>&1
echo Done. Check signing_report.txt for results.
