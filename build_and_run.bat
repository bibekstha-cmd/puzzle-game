@echo off
echo Building WordQuest...
if not exist out mkdir out
dir /s /B src\*.java > sources.txt
javac -d out -cp "lib/sqlite-jdbc.jar" @sources.txt
del sources.txt
if %errorlevel% neq 0 (
    echo Build failed!
    pause
    exit /b %errorlevel%
)
echo Build successful! Starting game...
java -cp "out;lib/sqlite-jdbc.jar" com.wordquest.Main
pause
