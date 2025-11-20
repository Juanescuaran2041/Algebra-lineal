@echo off
REM Script para iniciar la aplicación de Álgebra Lineal en Windows
REM Este script configura todo automáticamente

echo.
echo ========================================
echo Calculadora de Algebra Lineal
echo ========================================
echo.

REM Verificar si existe el entorno virtual
if not exist "venv" (
    echo Creando entorno virtual...
    python -m venv venv
    echo.
)

REM Activar entorno virtual
echo Activando entorno virtual...
call venv\Scripts\activate.bat
echo.

REM Instalar dependencias si no están
echo Instalando dependencias...
pip install -r requirements.txt -q
echo.

REM Hacer migraciones
echo Configurando base de datos...
python manage.py migrate --noinput
echo.

REM Iniciar servidor
echo.
echo ========================================
echo Servidor iniciando en:
echo http://127.0.0.1:8000/
echo ========================================
echo.
echo Presiona Ctrl+C para detener el servidor
echo.

python manage.py runserver

pause
