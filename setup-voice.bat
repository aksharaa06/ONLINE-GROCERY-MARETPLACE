@echo off
setlocal
cd /d "%~dp0"

if not exist lib mkdir lib
if not exist model mkdir model

echo ================================================
echo Online Grocery Marketplace - Voice Setup
echo ================================================
echo.

if not exist lib\vosk-0.3.45.jar (
  echo Downloading Vosk Java library...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/com/alphacephei/vosk/0.3.45/vosk-0.3.45.jar' -OutFile 'lib\vosk-0.3.45.jar'"
)

if not exist lib\jna-5.7.0.jar (
  echo Downloading JNA...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/net/java/dev/jna/jna/5.7.0/jna-5.7.0.jar' -OutFile 'lib\jna-5.7.0.jar'"
)

if not exist model\vosk-model-small-en-us-0.15 (
  if not exist vosk-model-small-en-us-0.15.zip (
    echo Downloading 40 MB English speech model...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://alphacephei.com/vosk/models/vosk-model-small-en-us-0.15.zip' -OutFile 'vosk-model-small-en-us-0.15.zip'"
  )
  echo Extracting speech model...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Force 'vosk-model-small-en-us-0.15.zip' '.'"
  move vosk-model-small-en-us-0.15 model >nul
)

echo.
echo Voice setup complete.
pause
