@echo off
setlocal enabledelayedexpansion

pushd "%~dp0"

set "OUT=fusion_clip.mp4"

if exist "%OUT%" del /f /q "%OUT%"

where ffmpeg >nul 2>&1
if errorlevel 1 (
    echo ffmpeg non trouve.
    pause
    popd
    exit /b 1
)

set "TMPDIR=temp_ffmpeg"
if exist "%TMPDIR%" rd /s /q "%TMPDIR%"
mkdir "%TMPDIR%"

set /a IDX=0
for %%F in (*.mp4) do (
    set "TMPF=%TMPDIR%\video_!IDX!.ts"
    ffmpeg -y -i "%%F" -c copy -bsf:v h264_mp4toannexb -f mpegts "!TMPF!"
    set /a IDX+=1
)

set "LIST=%TMPDIR%\liste.txt"
if exist "%LIST%" del /f /q "%LIST%"
for /L %%i in (0,1,%IDX%-1) do (
    echo file 'video_%%i.ts' >> "%LIST%"
)

ffmpeg -f concat -safe 0 -i "%LIST%" -c copy "%OUT%"

rd /s /q "%TMPDIR%"

echo Fusion terminee : %OUT%
pause
popd
endlocal
exit /b 0

@REM si jamais au dessus il y a un bug de conversion
@REM sur des vidéos pas de même format mais attention plus lent

@REM @echo off
@REM setlocal enabledelayedexpansion

@REM pushd "%~dp0"

@REM set "OUT=fusion_finale.mp4"

@REM if exist "%OUT%" del /f /q "%OUT%"

@REM where ffmpeg >nul 2>&1
@REM if errorlevel 1 (
@REM     echo ffmpeg non trouve.
@REM     pause
@REM     popd
@REM     exit /b 1
@REM )

@REM set "TMPDIR=temp_ffmpeg"
@REM if exist "%TMPDIR%" rd /s /q "%TMPDIR%"
@REM mkdir "%TMPDIR%"

@REM set /a IDX=0
@REM for %%F in (*.mp4) do (
@REM     set "TMPF=%TMPDIR%\video_!IDX!.ts"
@REM     ffmpeg -y -i "%%F" -vf "scale=1920:1080,format=yuv420p" -c:v libx264 -preset veryfast -c:a aac -strict -2 "!TMPF!"
@REM     set /a IDX+=1
@REM )

@REM set "LIST=%TMPDIR%\liste.txt"
@REM if exist "%LIST%" del /f /q "%LIST%"
@REM for /L %%i in (0,1,%IDX%-1) do (
@REM     echo file 'video_%%i.ts' >> "%LIST%"
@REM )

@REM ffmpeg -f concat -safe 0 -i "%LIST%" -c copy "%OUT%"

@REM rd /s /q "%TMPDIR%"

@REM echo Fusion terminee : %OUT%
@REM pause
@REM popd
@REM endlocal
@REM exit /b 0
