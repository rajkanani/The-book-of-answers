@echo off
echo Fixing Gradle timeout issue...
echo.

echo Step 1: Stopping Java processes...
taskkill /F /IM java.exe 2>nul
if %errorlevel% equ 0 (
    echo Java processes stopped.
) else (
    echo No Java processes found.
)
echo.

echo Step 2: Deleting Gradle 8.14 cache...
if exist "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.14-all" (
    rmdir /s /q "%USERPROFILE%\.gradle\wrapper\dists\gradle-8.14-all"
    echo Gradle cache deleted successfully.
) else (
    echo Gradle cache not found (may have been deleted already).
)
echo.

echo Step 3: Running flutter clean...
call flutter clean
echo.

echo Step 4: Getting dependencies...
call flutter pub get
echo.

echo Done! Now try running: flutter run
echo.
pause

