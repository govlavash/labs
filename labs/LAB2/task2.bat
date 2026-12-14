@echo off
chcp 65001 >nul
SETLOCAL ENABLEDELAYEDEXPANSION

IF "%~1"=="" (
ECHO Ошибка! Укажите папку.
ECHO Пример: task2.bat C:\Windows
PAUSE
EXIT
)

SET "FOLDER=%~1"
SET "TEMP_FILE=%TEMP%\file_sizes.txt"
break > "%TEMP_FILE%"

ECHO Сканируем папку %FOLDER%...
ECHO Подождите, это может занять время...

FOR /R "%FOLDER%" %%F IN (.) DO (
ECHO %%~zF^|%%~tF^|%%F >> "%TEMP_FILE%"
)

ECHO.
ECHO ТРИ САМЫХ БОЛЬШИХ ФАЙЛА:
ECHO =========================================================
SET /A COUNT=0
FOR /F "tokens=1,2,3* delims=|" %%A IN ('type "%TEMP_FILE%" ^| sort /R') DO (
ECHO Размер: %%A байт ^| Дата: %%B ^| Путь: %%C
SET /A COUNT+=1
IF !COUNT! EQU 3 GOTO :END
)
:END
DEL "%TEMP_FILE%"
PAUSE