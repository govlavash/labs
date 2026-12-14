@echo off 
set /p min=Enter number:
set max=%min%

:again
set /p n=Enter number (- to stop):

if «%n%»=="-" goto end 

if %n% LSS %min% set min=%n% 
if %n% GTR %max% set max=%n% 

goto again

:end 
echo Minimum: %min% 
echo Maximum: %max% 
pause