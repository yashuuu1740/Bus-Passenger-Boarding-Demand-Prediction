
@echo off
cd /d "%~dp0"
call "..\..\venv\Scripts\activate.bat"
set MPLBACKEND=Agg
python manage.py runserver
pause
