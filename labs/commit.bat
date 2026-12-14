@echo off
chcp 65001 > nul
setlocal
cd /d "%~dp0"

echo === Автоматический Git Commit ===
echo.

git rev-parse --is-inside-work-tree > nul 2>&1
if errorlevel 1 goto norepo

set "author="
set "email="
set "message="
set /p "author=Введите имя автора коммита: "
set /p "email=Введите email автора коммита: "
set /p "message=Введите сообщение коммита: "

if not defined author goto empty
if not defined email goto empty
if not defined message goto empty

git config user.name "%author%"
git config user.email "%email%"

git add .
if errorlevel 1 goto fail

git diff --cached --quiet
if errorlevel 1 goto commit
echo Новых изменений нет, отправляю прошлые коммиты.
goto push

:commit
git commit -m "%message%"
if errorlevel 1 goto fail

:push
git push -u origin HEAD
if errorlevel 1 goto fail

echo.
echo Готово: изменения отправлены на GitHub.
goto end

:norepo
echo Ошибка: эта папка не является Git-репозиторием.
goto end

:empty
echo Ошибка: имя, email и сообщение не должны быть пустыми.
goto end

:fail
echo.
echo Ошибка: прочитайте сообщение Git выше.

:end
echo.
pause
