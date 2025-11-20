#!/bin/bash
# Script para iniciar la aplicación de Álgebra Lineal en macOS/Linux
# Este script configura todo automáticamente

echo ""
echo "========================================"
echo "Calculadora de Algebra Lineal"
echo "========================================"
echo ""

# Verificar si existe el entorno virtual
if [ ! -d "venv" ]; then
    echo "Creando entorno virtual..."
    python3 -m venv venv
    echo ""
fi

# Activar entorno virtual
echo "Activando entorno virtual..."
source venv/bin/activate
echo ""

# Instalar dependencias si no están
echo "Instalando dependencias..."
pip install -r requirements.txt -q
echo ""

# Hacer migraciones
echo "Configurando base de datos..."
python manage.py migrate --noinput
echo ""

# Iniciar servidor
echo ""
echo "========================================"
echo "Servidor iniciando en:"
echo "http://127.0.0.1:8000/"
echo "========================================"
echo ""
echo "Presiona Ctrl+C para detener el servidor"
echo ""

python manage.py runserver

