#!/bin/sh
set -e

python manage.py migrate
python manage.py makemigrations cadastro
python manage.py migrate

exec gunicorn --bind 0.0.0.0:8000 teste.wsgi:application