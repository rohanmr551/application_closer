@echo off
echo Closing all user applications

for /f "skip=3 tokens=2" %%i in ('tasklist /FI "SESSIONNAME eq Console"') do (
    taskkill /F /PID %%i >nul 2>&1
)

echo Done.
pause
