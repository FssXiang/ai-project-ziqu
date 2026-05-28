@REM Maven Wrapper startup batch script

@setlocal

set "MAVEN_PROJECTBASEDIR=%~dp0"
set "wrapperJarPath=%MAVEN_PROJECTBASEDIR%.mvn\wrapper\maven-wrapper.jar"

if not defined JAVA_HOME (
    for /f "tokens=*" %%i in ('where java 2^>nul') do set JAVA_CMD=%%i
) else (
    set "JAVA_CMD=%JAVA_HOME%\bin\java.exe"
)

if not defined JAVA_CMD set JAVA_CMD=java

"%JAVA_CMD%" -jar "%wrapperJarPath%" %*
