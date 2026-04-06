@echo off
chcp 65001 >nul
set PYTHONIOENCODING=utf-8
set PYTHONUTF8=1
echo.
echo ⚡ CodeBuddy Setup (Windows)
echo ==============================
if not exist venv\Scripts\python.exe (
  python -m venv venv
)
call venv\Scripts\activate.bat
pip install -r requirements.txt
python manage.py makemigrations auth_app projects social admin_app support
python manage.py migrate
python manage.py seed_data
echo.
echo Done! Run: python manage.py runserver
echo Open:      http://127.0.0.1:8000
pause
