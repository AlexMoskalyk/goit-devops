#!/usr/bin/env bash

# Простий скрипт для встановлення Docker, Docker Compose, Python (>=3.9) і Django

set -e

# === Docker ===
if command -v docker >/dev/null 2>&1; then
    echo "Docker вже встановлений: $(docker --version)"
else
    echo "Встановлюю Docker..."
    sudo apt-get update -y
    sudo apt-get install -y docker.io
    echo "Docker встановлено: $(docker --version)"
fi

# === Docker Compose ===
if command -v docker-compose >/dev/null 2>&1; then
    echo "Docker Compose вже встановлений: $(docker-compose --version)"
else
    echo "Встановлюю Docker Compose..."
    sudo apt-get install -y docker-compose
    echo "Docker Compose встановлено: $(docker-compose --version)"
fi

# === Python 3.9+ ===
if command -v python3 >/dev/null 2>&1; then
    PY_VER=$(python3 -V 2>&1 | awk '{print $2}')
    if [[ $(echo "$PY_VER >= 3.9" | bc -l) -eq 1 ]]; then
        echo "Python вже встановлений: $PY_VER"
    else
        echo "Поточна версія Python: $PY_VER. Оновлюю..."
        sudo apt-get install -y python3 python3-pip
    fi
else
    echo "Встановлюю Python і pip..."
    sudo apt-get install -y python3 python3-pip
    echo "Python встановлено: $(python3 -V)"
fi

# === Django ===
if python3 -m pip show django >/dev/null 2>&1; then
    DJANGO_VER=$(python3 -m django --version)
    echo "Django вже встановлений: $DJANGO_VER"
else
    echo "Встановлюю Django..."
    python3 -m pip install --user Django
    echo "Django встановлено: $(python3 -m django --version)"
fi
