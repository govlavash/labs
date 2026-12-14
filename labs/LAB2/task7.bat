@echo off
set /p a=Введите число:
set /p b=Введите число:

echo Первое число: %a%
echo Второе число: %b%

set /a c=%a%*%b%

echo Результат суммы: %c%

pause