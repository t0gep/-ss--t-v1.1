@echo off

cd /d "%~dp0"
set /p start="start time (hhmmss): "
set /p duration="duration (seconds): "

rem hhmmssを分解
set "hours=%start:~0,2%"
set "minutes=%start:~2,2%"
set "seconds=%start:~4,2%"

echo ----------
echo [INFO] Input file : "%~nx1"
echo [INFO] Start time : %hours%:%minutes%:%seconds%
echo [INFO] Duration   : %duration%
echo ----------

pause

set "output=%~dpn1_%hours%-%minutes%-%seconds%.mp4"

ffmpeg.exe -ss %hours%:%minutes%:%seconds% -i "%~1" -t %duration% -c copy "%output%"

pause