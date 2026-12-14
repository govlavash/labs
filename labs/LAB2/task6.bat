@echo off 
set /p dir=dir:
dir /ad /b /s "%dir%" | find /c /v "" 
pause