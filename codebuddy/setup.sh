#!/bin/bash
echo ""
echo "⚡ CodeBuddy Setup"
echo "=================="

if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 required. Install from https://python.org"
    exit 1
fi

echo "✓ $(python3 --version)"

[ ! -d "venv" ] && python3 -m venv venv

source venv/bin/activate 2>/dev/null || . venv/Scripts/activate 2>/dev/null

echo "→ Installing requirements..."
pip install -r requirements.txt -q

echo "→ Creating database & running migrations..."
python manage.py makemigrations auth_app projects social admin_app support --no-input -q
python manage.py migrate --no-input -q

echo "→ Seeding users, projects, tasks, messages..."
python manage.py seed_data

echo ""
echo "▶  python manage.py runserver"
echo "   http://127.0.0.1:8000"
