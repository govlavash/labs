@echo off set /p n-num:
if «%n%»==«-« exit /b set min=%n% set max=%n%
: 1oop
set /p n=num:
if «%n%»==«-« goto end if %n% LSS %min% set min=%n% if %n% GTR %max% set max-%n% goto loop
: end echo min=%min% echo max=%max% pause