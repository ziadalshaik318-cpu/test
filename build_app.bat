@echo off
REM Flutter Build Fix - Run this before building
REM This script sets up the environment and builds your Flutter app

setlocal enabledelayedexpansion

REM Set JAVA_HOME for Android build
set "JAVA_HOME=C:\Program Files\Android\Android Studio\jbr"

REM Navigate to project directory
cd /d "d:\New folder (2)\supper_culce"

REM Clean previous builds
echo Cleaning Flutter build...
call flutter clean

REM Clean gradle cache
echo Cleaning Gradle...
cd android
call .\gradlew clean
cd ..

REM Fetch dependencies
echo Fetching dependencies...
call flutter pub get

REM Build APK
echo Building APK...
call flutter build apk --debug

REM If build succeeds, show success message
if !errorlevel! equ 0 (
    echo.
    echo BUILD SUCCESSFUL!
    echo APK location: d:\New folder (2)\supper_culce\build\app\outputs\flutter-apk\app-debug.apk
) else (
    echo.
    echo BUILD FAILED!
    echo Check the error messages above for details.
)

endlocal
pause
