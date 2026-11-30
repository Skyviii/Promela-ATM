@echo off
set F=%1
if "%F%"=="" set F=main.pml

del pan.c pan.h pan.b pan.t pan.m pan.exe 2>nul

spin -a %F%
if errorlevel 1 exit /b 1

powershell -Command "(gc pan.h) -replace '(#define G_long\s+)8','${1}4' -replace '(#define WS\s+)8','${1}4' | Set-Content pan.h"
findstr /n /C:"define G_long" /C:"define WS" pan.h

gcc -O2 -DSAFETY -DCOLLAPSE -Wno-pointer-to-int-cast -o pan pan.c
if errorlevel 1 exit /b 1

for %%L in (funds_ok cash_ok) do (
    echo ===== %%L =====
    pan -N %%L | findstr /C:"errors:" /C:"assertion violated" /C:"search depth" /C:"ltl formula" /C:"Search not completed"
)