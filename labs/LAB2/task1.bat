@echo off
chcp 65001 >nul
SETLOCAL ENABLEDELAYEDEXPANSION

IF "%~2"=="" (
    ECHO Ошибка! Нужно указать 2 параметра.
    ECHO Пример: task1.bat C:\Windows .exe
    PAUSE
    EXIT
)

SET "FOLDER=%~1"
SET "EXT=%~2"

IF NOT EXIST "%FOLDER%" (
    ECHO Ошибка! Папка "%FOLDER%" не найдена.
    PAUSE
    EXIT
)

SET /A MAX_SIZE=0
SET "MAX_FILE="

ECHO Ищем самый большой файл с расширением %EXT% в папке %FOLDER%...
ECHO Подождите, это может занять время...

FOR /R "%FOLDER%" %%F IN (*%EXT%) DO (
    SET /A SIZE=%%~zF
    IF !SIZE! GTR !MAX_SIZE! (
        SET /A MAX_SIZE=!SIZE!
        SET "MAX_FILE=%%F"
    )
)

IF "!MAX_FILE!"=="" (
    ECHO Файлы не найдены.
) ELSE (
    ECHO.
    ECHO =========================================
    ECHO НАЙДЕН САМЫЙ БОЛЬШОЙ ФАЙЛ:
    ECHO Путь: !MAX_FILE!
    ECHO Размер: !MAX_SIZE! байт
    ECHO =========================================
)
PAUSE