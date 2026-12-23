@echo off
setlocal
cd /d "%~dp0"
echo ====================================================
echo [PT Coach v3] Capacitor Android APK Builder
echo ====================================================
where node >nul 2>&1 || (echo [ERROR] Node.js 20+ required. & pause & exit /b 1)
call npm install
if errorlevel 1 (echo [ERROR] npm install failed. & pause & exit /b 1)
if not exist "android" (call npx cap add android)
call npx cap sync android
if exist "android\gradlew.bat" (
  pushd android
  call gradlew.bat assembleDebug
  set "RC=%ERRORLEVEL%"
  popd
  if "%RC%"=="0" (
    echo [DONE] APK: android\app\build\outputs\apk\debug\app-debug.apk
  ) else (
    echo [WARN] Gradle build failed. Check ANDROID_HOME / Java 17.
  )
) else (
  echo [INFO] Open with Android Studio: npx cap open android
)
pause
