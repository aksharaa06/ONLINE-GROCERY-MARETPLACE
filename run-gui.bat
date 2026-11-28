@echo off
cd /d "%~dp0"
javac src\grocery\*.java -d .
if errorlevel 1 (
    echo Compilation failed.
    pause
    exit /b 1
)
java -cp . grocery.MainGUI
pause
